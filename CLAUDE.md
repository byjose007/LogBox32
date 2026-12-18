# LogBox

Plataforma de telemetría y diagnóstico vehicular (nombre de trabajo en la especificación: «Caja Negra»).
Especificación completa: docs/ESPECIFICACION.pdf. Estado y decisiones: docs/ESTADO.md.

- Monorepo: firmware/ (PlatformIO, ESP32), app/ (Flutter), contract/ (fuente única), tools/ (codegen, fixtures).
  backend/ (NestJS), web/ (Angular), ai/ (FastAPI) e infra/ llegan en la fase 2.
- Manda el contrato de datos (contract/, especificación §7). No inventar señales ni endpoints:
  si falta algo, se añade primero al contrato y a docs/ESTADO.md.
- Código en inglés, UI en es-EC vía i18n (app/lib/l10n/*.arb). Tipado estricto. Conventional Commits.
- Trabajar fase por fase según §17. No avanzar sin cumplir el criterio de paso.
- Cada cambio con pruebas. Ejecutar `make test` antes de dar algo por terminado.
- `make gen` regenera código desde contract/; nunca editar a mano archivos `*.g.*` ni `generated/`.
- Solo lectura en el vehículo: el firmware solo envía modos OBD 01, 02, 03, 04, 07, 09 y los AT de la lista blanca.
