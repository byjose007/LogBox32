#include "ObdClient.h"

#include <cctype>
#include <cstdio>

namespace lb {

namespace {

std::string upper(const std::string& s) {
    std::string o;
    for (char c : s) {
        if (c != ' ') o.push_back(static_cast<char>(std::toupper(static_cast<unsigned char>(c))));
    }
    return o;
}

bool isHex(const std::string& s) {
    for (char c : s) {
        if (!std::isxdigit(static_cast<unsigned char>(c))) return false;
    }
    return !s.empty();
}

}  // namespace

bool isCommandAllowed(const std::string& cmdRaw) {
    const std::string cmd = upper(cmdRaw);
    static const char* const kAt[] = {"ATZ", "ATI", "ATE0", "ATL0", "ATS0", "ATH0", "ATAT1", "ATDPN", "ATRV"};
    for (const char* a : kAt) {
        if (cmd == a) return true;
    }
    if (cmd.size() == 5 && cmd.rfind("ATSP", 0) == 0 && std::isxdigit(static_cast<unsigned char>(cmd[4]))) return true;
    if (cmd.size() < 2 || cmd.size() > 8 || !isHex(cmd)) return false;
    const std::string mode = cmd.substr(0, 2);
    return mode == "01" || mode == "02" || mode == "03" || mode == "04" || mode == "07" || mode == "09";
}

ObdReply ObdClient::request(const std::string& cmd, uint32_t timeoutMs) {
    ObdReply reply;
    if (!isCommandAllowed(cmd)) {
        reply.result = ElmResult::Error;
        return reply;
    }
    if (!t_.connected()) return reply;
    t_.flushInput();
    t_.write(cmd + "\r");
    const uint32_t start = clock_.nowMs();
    bool prompt = false;
    while (clock_.nowMs() - start < timeoutMs) {
        int c = t_.read();
        if (c < 0) {
            clock_.sleepMs(2);
            continue;
        }
        if (c == '>') {
            prompt = true;
            break;
        }
        reply.raw.push_back(static_cast<char>(c));
    }
    if (!prompt) {
        reply.result = ElmResult::Timeout;
        return reply;
    }
    // Las respuestas a comandos AT ("OK", versión) se consideran correctas si no son error.
    reply.result = classify(reply.raw);
    return reply;
}

bool ObdClient::init(uint8_t protocol) {
    ObdReply z = request("ATZ", 4000);
    if (z.result == ElmResult::Timeout) return false;
    version_.clear();
    for (const auto& l : responseLines(z.raw)) {
        if (l.rfind("ELM", 0) == 0) version_ = l;
    }
    clock_.sleepMs(300);
    for (const char* c : {"ATE0", "ATL0", "ATS0", "ATH0", "ATAT1"}) {
        if (request(c, 1500).result == ElmResult::Timeout) return false;
    }
    requested_ = protocol & 0xF;
    autoStep_ = 0;
    char sp[8];
    std::snprintf(sp, sizeof sp, "ATSP%X", requested_);
    return request(sp, 1500).result != ElmResult::Timeout;
}

bool ObdClient::detect(bool supported[256]) {
    for (int i = 0; i < 256; ++i) supported[i] = false;
    // La primera petición en K-line incluye la inicialización a 5 baudios (hasta ~6 s).
    uint32_t timeout = 9000;
    if (requested_ == 0) {
        static const uint8_t kCandidates[] = {0, 3, 4, 5};  // automático, ISO 9141-2, KWP 5 baudios, KWP rápido
        const uint8_t p = kCandidates[autoStep_ % sizeof kCandidates];
        ++autoStep_;
        char sp[8];
        std::snprintf(sp, sizeof sp, "ATSP%X", p);
        request(sp, 1500);
        if (p == 0) timeout = 20000;  // la búsqueda completa recorre CAN antes de llegar a K-line
    }
    ObdReply r = request("0100", timeout);
    if (r.result != ElmResult::Ok || !parseSupported(r.raw, 0x00, supported)) return false;
    if (supported[0x20]) {
        ObdReply r2 = request("0120", 2000);
        if (r2.result == ElmResult::Ok) parseSupported(r2.raw, 0x20, supported);
    }
    if (supported[0x40]) {
        ObdReply r3 = request("0140", 2000);
        if (r3.result == ElmResult::Ok) parseSupported(r3.raw, 0x40, supported);
    }
    ObdReply dp = request("ATDPN", 1500);
    auto lines = responseLines(dp.raw);
    if (!lines.empty() && !lines.front().empty()) {
        char last = lines.front().back();
        int v = std::isdigit(static_cast<unsigned char>(last)) ? last - '0'
                                                                : std::toupper(static_cast<unsigned char>(last)) - 'A' + 10;
        protocol_ = static_cast<uint8_t>(v);
    }
    if (requested_ == 0 && protocol_ != 0) {
        // Fija el protocolo encontrado: las siguientes reconexiones con la ECU son inmediatas.
        char sp[8];
        std::snprintf(sp, sizeof sp, "ATSP%X", protocol_ & 0xF);
        request(sp, 1500);
        requested_ = protocol_;
    }
    return true;
}

ElmResult ObdClient::readPid(uint8_t pid, std::vector<uint8_t>& data) {
    char cmd[8];
    std::snprintf(cmd, sizeof cmd, "01%02X", pid);
    ObdReply r = request(cmd, 1500);
    if (r.result != ElmResult::Ok) return r.result;
    return parseServiceResponse(r.raw, 0x01, pid, data) ? ElmResult::Ok : ElmResult::Error;
}

std::optional<int32_t> ObdClient::readBattery() {
    ObdReply r = request("ATRV", 1000);
    if (r.result != ElmResult::Ok) return std::nullopt;
    return parseBattery(r.raw);
}

ElmResult ObdClient::readDtcs(uint8_t mode, std::vector<std::string>& codes) {
    char cmd[4];
    std::snprintf(cmd, sizeof cmd, "%02X", mode);
    ObdReply r = request(cmd, 4000);
    codes.clear();
    if (r.result == ElmResult::NoData) return ElmResult::Ok;  // sin códigos
    if (r.result != ElmResult::Ok) return r.result;
    codes = parseDtcs(r.raw, protocol_, mode);
    return ElmResult::Ok;
}

ElmResult ObdClient::clearDtcs() {
    ObdReply r = request("04", 5000);
    if (r.result != ElmResult::Ok) return r.result;
    for (const auto& l : responseLines(r.raw)) {
        if (l.rfind("44", 0) == 0) return ElmResult::Ok;
    }
    return ElmResult::Error;
}

ElmResult ObdClient::readFreeze(uint8_t pid, std::vector<uint8_t>& data) {
    char cmd[10];
    std::snprintf(cmd, sizeof cmd, "02%02X00", pid);
    ObdReply r = request(cmd, 2000);
    if (r.result != ElmResult::Ok) return r.result;
    // Respuesta: 42 PID FRAME datos…
    if (!parseServiceResponse(r.raw, 0x02, pid, data) || data.empty()) return ElmResult::Error;
    data.erase(data.begin());
    return ElmResult::Ok;
}

}  // namespace lb
