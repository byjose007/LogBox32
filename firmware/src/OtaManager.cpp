#include "OtaManager.h"

#include <Preferences.h>
#include <esp_ota_ops.h>
#include <mbedtls/pk.h>
#include <mbedtls/sha256.h>

#include "ota_public_key.h"

namespace lb {

namespace {
constexpr const char* kNs = "lbota";
constexpr uint8_t kMaxTries = 3;
}  // namespace

void OtaManager::bootCheck() {
    Preferences p;
    p.begin(kNs, false);
    if (!p.getBool("pending", false)) {
        p.end();
        return;
    }
    uint8_t tries = p.getUChar("tries", 0) + 1;
    p.putUChar("tries", tries);
    if (tries > kMaxTries) {
        String prev = p.getString("prev_label", "");
        p.putBool("pending", false);
        p.end();
        const esp_partition_t* part =
            esp_partition_find_first(ESP_PARTITION_TYPE_APP, ESP_PARTITION_SUBTYPE_ANY, prev.c_str());
        if (part) {
            Serial.printf("[ota] el firmware nuevo no arrancó bien; volviendo a %s\n", prev.c_str());
            esp_ota_set_boot_partition(part);
            delay(100);
            esp_restart();
        }
        return;
    }
    p.end();
}

bool OtaManager::markHealthy(String& previousVersion) {
    Preferences p;
    p.begin(kNs, false);
    bool pending = p.getBool("pending", false);
    if (pending) {
        previousVersion = p.getString("prev_ver", "");
        p.putBool("pending", false);
        p.putUChar("tries", 0);
    }
    p.end();
    return pending;
}

String OtaManager::begin(uint32_t size, const uint8_t* sha256, const uint8_t* sig, size_t sigLen, const char* version) {
    abort();
    const esp_partition_t* next = esp_ota_get_next_update_partition(nullptr);
    if (!next) return "sin partición OTA";
    if (size == 0 || size > next->size) return "tamaño no válido";
    if (sigLen == 0 || sigLen > sizeof sig_) return "firma no válida";
    esp_ota_handle_t h = 0;
    if (esp_ota_begin(next, size, &h) != ESP_OK) return "esp_ota_begin falló";
    handle_ = h;
    size_ = size;
    received_ = 0;
    memcpy(sha_, sha256, 32);
    memcpy(sig_, sig, sigLen);
    sigLen_ = sigLen;
    auto* ctx = new mbedtls_sha256_context;
    mbedtls_sha256_init(ctx);
    mbedtls_sha256_starts_ret(ctx, 0);
    shaCtx_ = ctx;
    active_ = true;
    failed_ = false;
    Serial.printf("[ota] recibiendo %s (%u bytes)\n", version, static_cast<unsigned>(size));
    return "";
}

void OtaManager::write(const uint8_t* data, size_t len) {
    if (!active_ || failed_) return;
    if (received_ + len > size_ || esp_ota_write(handle_, data, len) != ESP_OK) {
        failed_ = true;
        return;
    }
    mbedtls_sha256_update_ret(static_cast<mbedtls_sha256_context*>(shaCtx_), data, len);
    received_ += len;
}

String OtaManager::end() {
    if (!active_) return "OTA no iniciada";
    auto* ctx = static_cast<mbedtls_sha256_context*>(shaCtx_);
    uint8_t digest[32];
    mbedtls_sha256_finish_ret(ctx, digest);
    String err;
    if (failed_) err = "error de escritura";
    else if (received_ != size_) err = "faltan bytes";
    else if (memcmp(digest, sha_, 32) != 0) err = "SHA-256 no coincide";
    if (err.isEmpty()) {
        mbedtls_pk_context pk;
        mbedtls_pk_init(&pk);
        int r = mbedtls_pk_parse_public_key(&pk, reinterpret_cast<const unsigned char*>(kOtaPublicKeyPem),
                                            strlen(kOtaPublicKeyPem) + 1);
        if (r == 0) r = mbedtls_pk_verify(&pk, MBEDTLS_MD_SHA256, digest, 32, sig_, sigLen_);
        mbedtls_pk_free(&pk);
        if (r != 0) err = "firma no válida";
    }
    if (!err.isEmpty()) {
        abort();
        return err;
    }
    if (esp_ota_end(handle_) != ESP_OK) {
        active_ = false;
        return "imagen no válida";
    }
    const esp_partition_t* next = esp_ota_get_next_update_partition(nullptr);
    const esp_partition_t* running = esp_ota_get_running_partition();
    if (esp_ota_set_boot_partition(next) != ESP_OK) {
        active_ = false;
        return "no se pudo activar";
    }
    Preferences p;
    p.begin(kNs, false);
    p.putBool("pending", true);
    p.putUChar("tries", 0);
    p.putString("prev_label", running->label);
    p.putString("prev_ver", LB_FW_VERSION);
    p.end();
    delete ctx;
    shaCtx_ = nullptr;
    active_ = false;
    Serial.println("[ota] imagen verificada; reiniciando");
    return "";
}

void OtaManager::abort() {
    if (active_) esp_ota_abort(handle_);
    if (shaCtx_) {
        mbedtls_sha256_free(static_cast<mbedtls_sha256_context*>(shaCtx_));
        delete static_cast<mbedtls_sha256_context*>(shaCtx_);
        shaCtx_ = nullptr;
    }
    active_ = false;
}

}  // namespace lb
