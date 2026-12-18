// Decodificadores de respuestas del ELM327 (ATE0 ATL0 ATS0 ATH0).
// Verificados con contract/tests/decoders/*.json.
#pragma once
#include <cstdint>
#include <optional>
#include <string>
#include <vector>

#include "generated/contract.h"

namespace lb {

/// Clasificación de una respuesta del ELM327.
enum class ElmResult : uint8_t { Ok, NoData, Unable, Error, Negative, Timeout };

/// Elimina espacios, eco, avisos de búsqueda ("SEARCHING...", "BUS INIT: ...OK") y el prompt '>'.
/// Devuelve las líneas útiles en mayúsculas.
std::vector<std::string> responseLines(const std::string& raw);

/// Clasifica una respuesta completa.
ElmResult classify(const std::string& raw);

/// Busca la primera línea que empieza por "4<mode-4>"+pid y devuelve los bytes de datos que siguen.
/// Ej.: mode=0x01, pid=0x0C, "410C1AF8" -> {0x1A, 0xF8}.
bool parseServiceResponse(const std::string& raw, uint8_t mode, uint8_t pid, std::vector<uint8_t>& data,
                          uint8_t prefixBytes = 1);

/// Valor raw (unidad del registro / escala) de una señal a partir de los bytes de datos del modo 01.
std::optional<int32_t> decodeSignal(uint16_t signalId, const std::vector<uint8_t>& data);

/// Decodifica la respuesta de ATRV ("12.6V") en centésimas de voltio.
std::optional<int32_t> parseBattery(const std::string& raw);

/// Decodifica un mapa de PIDs soportados (01 00, 01 20, 01 40). Devuelve false si no hay datos.
/// `supported` tiene 256 posiciones indexadas por PID.
bool parseSupported(const std::string& raw, uint8_t base, bool supported[256]);

/// Códigos de avería de una respuesta del modo 03 o 07 (o 0A).
/// protocol: número ATDPN (1-5 = no CAN: tramas de 3 códigos sin contador; 6-9 = CAN con contador).
std::vector<std::string> parseDtcs(const std::string& raw, uint8_t protocol, uint8_t mode);

/// "P0171" a partir de los dos bytes de un código.
std::string dtcToString(uint8_t a, uint8_t b);

/// Bytes de un texto hexadecimal sin espacios. Devuelve false si no es hex válido.
bool hexToBytes(const std::string& hex, std::vector<uint8_t>& out);

}  // namespace lb
