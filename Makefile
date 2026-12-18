PY := tools/codegen/.venv/bin/python
PIO := pio
FLUTTER := flutter

.PHONY: setup gen gen-check test test-contract test-firmware test-app lint build-firmware flash flash-sim monitor

setup:
	python3 -m venv tools/codegen/.venv
	$(PY) -m pip install -q -r tools/codegen/requirements.txt
	cd app && $(FLUTTER) pub get

gen:
	$(PY) tools/codegen/gen.py
	PATH="$$PATH:$$HOME/.pub-cache/bin" protoc -Icontract/proto --dart_out=app/lib/contract/proto contract/proto/logbox.proto
	cd app && dart format lib/contract >/dev/null

gen-check: gen
	git diff --exit-code -- firmware/include/generated app/lib/contract backend 2>/dev/null || (echo "El código generado no coincide con contract/. Ejecuta make gen." && exit 1)

test: test-contract test-firmware test-app

test-contract:
	$(PY) -m pytest -q tools/codegen/tests

test-firmware:
	cd firmware && $(PIO) test -e native

test-app:
	cd app && $(FLUTTER) test

lint:
	cd app && dart format --set-exit-if-changed lib test && $(FLUTTER) analyze

build-firmware:
	cd firmware && $(PIO) run -e esp32dev -e esp32dev-sim

flash:
	cd firmware && $(PIO) run -e esp32dev -t upload

flash-sim:
	cd firmware && $(PIO) run -e esp32dev-sim -t upload

monitor:
	cd firmware && $(PIO) device monitor -b 115200
