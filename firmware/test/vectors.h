// Carga los vectores compartidos de contract/tests (las pruebas native se ejecutan desde firmware/).
#pragma once
#include <ArduinoJson.h>

#include <cstdio>
#include <string>

#include "ObdClient.h"

inline JsonDocument loadVectors(const char* rel) {
    std::string path = std::string("../contract/tests/") + rel;
    FILE* f = std::fopen(path.c_str(), "rb");
    JsonDocument doc;
    if (!f) return doc;
    std::string s;
    char buf[4096];
    size_t n;
    while ((n = std::fread(buf, 1, sizeof buf, f)) > 0) s.append(buf, n);
    std::fclose(f);
    deserializeJson(doc, s);
    return doc;
}

class FakeClock : public lb::Clock {
public:
    uint32_t now = 1000;
    uint32_t nowMs() override { return now; }
    void sleepMs(uint32_t ms) override { now += ms; }
};
