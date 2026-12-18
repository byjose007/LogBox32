// Registro circular en flash (§7.3): muestras y eventos mientras no hay móvil conectado.
// Usa stdio sobre una carpeta: en el ESP32 es LittleFS montado en /littlefs; en native, una carpeta temporal.
// Las muestras se descartan de las más antiguas al superar el presupuesto; los eventos solo si superan el suyo
// (limite físico de la flash, documentado en docs/ESTADO.md).
#pragma once
#include <cstdint>
#include <functional>
#include <string>
#include <vector>

namespace lb {

enum class LogKind : uint8_t { Frame = 1, Event = 2 };

class LogStore {
public:
    LogStore(std::string dir, size_t frameBudget, size_t eventBudget, size_t segmentBytes = 16 * 1024);

    /// Lee los segmentos existentes. Devuelve false si la carpeta no es accesible.
    bool begin();
    /// Añade un registro al búfer en RAM (las muestras se vuelcan con flush; los eventos al momento).
    bool append(LogKind kind, uint32_t seq, const uint8_t* data, uint16_t len);
    /// Vuelca a flash lo pendiente.
    bool flush();
    size_t pendingBytes() const { return pending_.size(); }

    /// Recorre los registros con seq > fromSeq: primero eventos, después muestras, en orden.
    /// El callback devuelve false para parar. Devuelve el número de registros entregados.
    size_t forEach(uint32_t fromSeq, const std::function<bool(LogKind, uint32_t, const uint8_t*, uint16_t)>& cb) const;

    /// Libera los segmentos cuyos registros tienen todos seq <= ackSeq.
    void ack(uint32_t ackSeq);

    size_t bytesUsed() const;
    size_t segmentCount() const { return segs_.size(); }
    uint32_t maxSeq() const;
    void clear();

private:
    struct Segment {
        LogKind kind;
        uint32_t index;
        uint32_t minSeq;
        uint32_t maxSeq;
        size_t bytes;
    };
    std::string path(const Segment& s) const;
    bool writeRecord(LogKind kind, uint32_t seq, const uint8_t* data, uint16_t len);
    void enforceBudget(LogKind kind);
    Segment* openSegment(LogKind kind, size_t need);

    std::string dir_;
    size_t frameBudget_, eventBudget_, segBytes_;
    uint32_t nextIndex_ = 1;
    std::vector<Segment> segs_;
    std::vector<uint8_t> pending_;  // registros de muestras aún no volcados: [seq u32][len u16][datos]
};

}  // namespace lb
