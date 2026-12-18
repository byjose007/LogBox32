# Estado del proyecto LogBox

Última actualización: 2026-12-18 · Rama: `feat/phase0-foundations`

## Fases (§17)

| Fase | Estado | Criterio de paso |
|---|---|---|
| 0 · Cimientos | Hecha | Contrato, generador, vectores compartidos y `make test` en verde |
| 1 · Equipo + app local | Código completo; **falta la prueba en el vehículo** | Prueba de campo de §16.4 (ver `docs/pruebas-campo/protocolo-fase1.md`) |
| 2 · Nube (backend, web, IA) | Sin empezar | — |

## Hecho

### Contrato (`contract/`)
- `signals.yaml` (IDs 1–21 OBD, 100–105 GPS, 200–202 calculadas, 300–302 IMU), `rules.yaml` (R-001…R-021, pesos de salud, puntuación, combustible, viajes), `events.yaml`, `ble.yaml`, `proto/logbox.proto` (paquete `logbox.v1`).
- Vectores compartidos en `contract/tests/` (decodificadores, DTC, reglas, puntuación, consumo). Los usan la referencia en Python, el firmware y la app.
- `make gen` genera `firmware/include/generated/contract.h`, `app/lib/contract/*.g.dart` y los mensajes protobuf de Dart.

### Firmware (`firmware/`)
- Cliente OBD propio sobre el ELM327 por Bluetooth clásico (SPP, PIN), con lista blanca de comandos (solo modos 01, 02, 03, 04, 07, 09 y AT permitidos).
- Planificador de PID por prioridad, almacén de señales, reglas locales (R-001…R-004, R-007, R-017…R-019), detector de viajes, arranques y eventos bruscos.
- Registro en flash (LittleFS) con presupuesto y confirmación (`FETCH_LOG`/`ACK_LOG`).
- Servidor BLE según `ble.yaml`, emparejamiento LE Secure Connections con clave fija de 6 dígitos generada en el primer arranque.
- OTA por BLE con SHA-256 + firma ECDSA P-256 y vuelta atrás automática (3 intentos).
- Entorno `esp32dev-sim` con ELM simulado (7 escenarios) para probar sin coche.
- 15 pruebas nativas (`pio test -e native`).

### App (`app/`, Flutter, iOS + Android)
- Dominio en Dart puro verificado con los vectores compartidos: motor de reglas de la app, R-005/R-006, puntuación de conducción, eventos bruscos, consumo y calibración, salud por sistemas, mantenimiento.
- Base local (drift): vehículos, muestras, eventos, viajes, DTC, alertas, mantenimiento, servicios, combustible, arranques, ajustes.
- Enlace BLE (flutter_blue_plus) con reconexión automática, vínculo cifrado, MTU 247; transporte simulado para pruebas y modo demostración.
- Sesión: panel en vivo, reglas, alertas con notificación local (sin repetir antes de 15 min), viajes con ruta GPS del teléfono, consumo integrado con el factor k, arranques, DTC con foto de congelación, descarga y confirmación del registro.
- Pantallas: bienvenida/permisos, vinculación + perfil del vehículo, Inicio, En vivo, Viajes (mapa), Salud, DTC (lectura/borrado con confirmación), Alertas, Mantenimiento, Combustible y gastos, Ajustes (configuración del equipo, OTA desde `.lbfw`, exportar CSV, olvidar equipo).
- Segundo plano: iOS con `bluetooth-central` + `location`; Android con servicio en primer plano (`connectedDevice|location`).
- Textos en es-EC por i18n (`app/lib/l10n/app_es.arb`). Base propia de 62 códigos de avería en `app/assets/dtc_kb.json`, con respaldo por rangos.
- 66 pruebas (`flutter test`), análisis estricto sin avisos. Compila para Android (APK) e iOS.

### Herramientas
- `tools/codegen` (generador, referencia y vectores; 33 pruebas).
- `tools/fw-sign/fw_sign.py`: firma `firmware.bin` y genera el paquete `.lbfw`. La clave privada vive fuera del repositorio (`LOGBOX_FW_SIGNING_KEY`).

## Pendiente

1. **Prueba de campo en el RAV4** (criterio de paso de la fase 1): localizar el ELM327 (`d` en la consola serie), configurarlo desde la app, viaje completo, 30 min en segundo plano en iPhone y Android, DTC, OTA.
2. Fase 2: backend (NestJS), web (Angular), IA (FastAPI), infraestructura y generación de TypeScript desde el contrato.

## Decisiones

| Decisión | Motivo |
|---|---|
| Nombre «LogBox» (ADR-014) | Elegido por el usuario; «Caja Negra» queda como nombre de trabajo de la especificación. |
| Cliente OBD propio en lugar de ELMduino (ADR-013) | Control total de la lista blanca, de K-line (ISO 9141-2 del RAV4) y pruebas nativas sin hardware. |
| Mensajes añadidos a `logbox.proto`: `DeviceInfo`, `DtcReport`, `FreezeFrame`, `Readiness`, `DeviceConfig` (incl. `sim_scenario`), `OtaBegin`, `LogRecord`, `LogChunk`; `Event.uptime_ms` | La especificación nombra los comandos pero no define sus cargas. |
| AT permitidos además de §6: `ATI`, `ATAT1` | Versión del ELM y temporización adaptativa (necesaria en K-line). Solo lectura. |
| Presupuesto de eventos en flash con prioridad sobre tramas | Si se llena el registro, se pierden tramas antes que eventos. |
| Mapas con el estilo público de OpenFreeMap en la fase 1 | Sin clave ni coste; en la fase 2 se decide el proveedor definitivo. |
| `flutter_blue_plus` 1.x | Licencia BSD; la 2.x exige licencia comercial para algunos usos. |
| Factor k calibrado con el consumo estimado sin factor (k = 1) | Es lo que reproduce los vectores de `contract/tests/fuel`. |
| Alertas puntuales (R-005, R-006, R-008) se guardan ya cerradas | Son avisos de un momento; en la salud cuentan 7 días (R-005/R-006) o mientras haya DTC confirmados (R-008). |
| Codegen de TypeScript aplazado a la fase 2 | No hay consumidores TS hasta el backend y la web. |
| Detección de protocolo: búsqueda automática con 20 s y, si falla, ISO 9141-2 / KWP2000 explícitos; el protocolo encontrado se guarda en NVS. Selector manual en Ajustes | Primera prueba en el RAV4: con 9 s la búsqueda automática (CAN primero) se cortaba antes de llegar a K-line y la app mostraba «Motor apagado» con el motor en marcha. |
| iOS mínimo 16.0 | MapLibre exige al menos 15.5. |
| Android `compileSdk` 37 para la app y todos los plugins; desugaring activado | flutter_local_notifications y permission_handler piden SDK 37; flutter_blue_plus 1.x compila contra 33 y sus dependencias AndroidX ya no lo admiten. |
| El equipo de firma de iOS (`DEVELOPMENT_TEAM`) no se guarda en el repositorio | Es propio de cada desarrollador; se elige en Xcode → Runner → Signing & Capabilities. |
