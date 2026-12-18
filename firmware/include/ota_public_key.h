// Clave pública ECDSA P-256 para verificar el firmware OTA. La privada vive fuera del repo (~/.logbox).
#pragma once
static const char kOtaPublicKeyPem[] =
    "-----BEGIN PUBLIC KEY-----\n"
    "MFkwEwYHKoZIzj0CAQYIKoZIzj0DAQcDQgAEOjRUk/+KlwKZLCZki8C0jV/9ZrDm\n"
    "DmHE4emBjaWBe04jRGuQnWh8VsJ0ljh8feW17/hrFb4IX10kvUihHpO9ig==\n"
    "-----END PUBLIC KEY-----\n"
;
