# Prueba de campo · Fase 1 (RAV4, K-line)

Objetivo: cumplir el criterio de paso de la fase 1 (§16.4, §17) con el equipo real en el vehículo.
Anota cada resultado en una copia de este archivo con la fecha (`AAAA-MM-DD-rav4.md`).

## 0. Preparación (en casa)

1. Grabar el firmware: `make flash` (ESP32 por USB).
2. Abrir la consola: `make monitor`. Anotar la **clave BLE** (6 dígitos) e **ID del equipo** que se muestran al arrancar.
3. Instalar la app en el iPhone (`cd app && flutter run --release -d <iPhone>`) y en el Android (`flutter run --release -d <android>`).

## 1. Localizar el ELM327

1. Contacto puesto, ELM327 en el conector OBD, ESP32 alimentado dentro del coche.
2. En la consola serie, tecla `d`: lista los equipos Bluetooth clásicos cercanos con nombre y MAC.
3. Si el ELM no se llama `OBDII`, poner su nombre (o mejor su MAC) y PIN en la app: Más → Ajustes → ELM327 → Enviar al equipo.
4. Esperado en la consola: `[obd] ELM327 listo` y `[obd] ECU despierta, protocolo 3` (ISO 9141-2; 4/5 si es KWP2000). La tecla `i` muestra el estado y los valores leídos.

| Comprobación | Resultado |
|---|---|
| ELM encontrado (nombre / MAC) | |
| Protocolo detectado | |
| PID soportados | |

## 2. Vinculación y panel en vivo

1. App → Vincular equipo → «LogBox-xxxxxx» → introducir la clave de 6 dígitos.
2. Motor en marcha: En vivo debe mostrar RPM, velocidad, temperatura, batería, MAF, correcciones de mezcla, sondas O2.
3. Comparar RPM y temperatura con el tablero.

| Comprobación | Resultado |
|---|---|
| Vínculo cifrado sin errores (iPhone / Android) | |
| Frecuencia de RPM y velocidad (≈ 4 Hz con K-line) | |
| Valores coherentes con el tablero | |

## 3. Viaje completo

1. Conducir al menos 15 minutos con paradas, un tramo a 60–80 km/h y un ralentí de más de 3 minutos.
2. Apagar el motor y esperar 60 s: debe cerrarse el viaje.
3. Viajes → detalle: ruta en el mapa, distancia (comparar con el odómetro), consumo, puntuación, eventos bruscos.

| Comprobación | Resultado |
|---|---|
| Inicio y fin del viaje detectados | |
| Distancia vs. odómetro (error < 3 %) | |
| Ruta GPS completa | |
| Eventos de conducción coherentes | |

## 4. Segundo plano (30 min) y registro sin teléfono

1. Con el coche en marcha, bloquear el teléfono 30 minutos (iPhone y Android, por separado).
2. Al desbloquear: el viaje debe seguir registrado, sin huecos en las muestras.
3. Conducir un tramo con el Bluetooth del teléfono apagado; al volver a encenderlo, la app debe descargar el registro (Ajustes → Descargar registro, o automáticamente al reconectar).

| Comprobación | iPhone | Android |
|---|---|---|
| Sigue conectado tras 30 min bloqueado | | |
| Reconexión automática al volver | | |
| Registro descargado sin duplicados | | |

## 5. Diagnóstico

1. Más → Códigos de avería → Leer códigos. Anotar códigos y estado del testigo.
2. Solo si hay códigos y el usuario lo decide: Borrar códigos (motor apagado, contacto puesto).

| Comprobación | Resultado |
|---|---|
| Lectura de DTC (K-line, 3 códigos por trama) | |
| Foto de congelación | |
| Monitores de emisiones | |

## 6. Batería y arranque

1. Dejar el coche apagado más de 30 minutos con el equipo conectado y arrancar.
2. Debe registrarse el arranque con tensión en reposo y tensión mínima al arrancar (Salud → Eléctrico).

## 7. Actualización OTA

1. `cd firmware && pio run -e esp32dev` y `tools/fw-sign/fw_sign.py .pio/build/esp32dev/firmware.bin 1.0.1`.
2. Pasar el `.lbfw` al teléfono y en Ajustes → Actualizar firmware.
3. Esperado: el equipo se reinicia, confirma la versión 1.0.1 y emite `FW_UPDATED`.

## Resultado

- [ ] Criterio de paso de la fase 1 cumplido
- Incidencias:
