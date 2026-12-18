"""Genera contract/tests/{rules,scoring,fuel}/*.json.

Las transiciones esperadas están escritas a mano (columna `expect`) a partir de la semántica de
contract/rules.yaml. tests/test_vectors.py comprueba que la implementación de referencia
(reference.py) obtiene exactamente lo mismo, así los vectores son coherentes antes de que
firmware y app los usen.
"""
from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "contract" / "tests"


def series(t_from: int, t_to: int, step: int, values: dict) -> list[dict]:
    return [{"t": t, "v": dict(values)} for t in range(t_from, t_to + 1, step)]


def rule_cases() -> list[dict]:
    cases: list[dict] = []

    # R-001: ≥105 °C durante 10 s; cierra tras 20 s por debajo.
    s = series(0, 4, 1, {"coolant_c": 104}) + series(5, 20, 1, {"coolant_c": 106}) + series(21, 50, 1, {"coolant_c": 100})
    cases.append({"name": "R-001 abre a los 10 s y cierra a los 20 s", "rule": "R-001", "samples": s,
                  "expect": [{"t": 15, "state": "open"}, {"t": 41, "state": "closed"}]})
    s = series(0, 8, 1, {"coolant_c": 106}) + series(9, 9, 1, {"coolant_c": 104}) + series(10, 30, 1, {"coolant_c": 106})
    cases.append({"name": "R-001 una interrupción reinicia la cuenta", "rule": "R-001", "samples": s,
                  "expect": [{"t": 20, "state": "open"}]})

    # R-002: ≥100 °C durante 30 s.
    s = series(0, 40, 5, {"coolant_c": 101}) + series(45, 120, 5, {"coolant_c": 95})
    cases.append({"name": "R-002 temperatura alta", "rule": "R-002", "samples": s,
                  "expect": [{"t": 30, "state": "open"}, {"t": 105, "state": "closed"}]})

    # R-003: motor en marcha > 60 s y batería < 13,0 V durante 30 s.
    s = series(0, 45, 5, {"rpm": 800, "battery_v": 14.0}) + series(50, 145, 5, {"rpm": 800, "battery_v": 12.5}) \
        + series(150, 250, 5, {"rpm": 800, "battery_v": 14.1})
    cases.append({"name": "R-003 alternador sin carga", "rule": "R-003", "samples": s,
                  "expect": [{"t": 95, "state": "open"}, {"t": 210, "state": "closed"}]})
    s = series(0, 100, 5, {"rpm": 0, "battery_v": 12.4})
    cases.append({"name": "R-003 no salta con el motor apagado", "rule": "R-003", "samples": s, "expect": []})

    # R-004: > 15,0 V durante 10 s.
    s = series(0, 8, 2, {"battery_v": 14.4}) + series(10, 30, 2, {"battery_v": 15.3}) + series(32, 60, 2, {"battery_v": 14.2})
    cases.append({"name": "R-004 sobretensión", "rule": "R-004", "samples": s,
                  "expect": [{"t": 20, "state": "open"}, {"t": 52, "state": "closed"}]})

    # R-007: testigo encendido, sin espera.
    s = [{"t": 0, "v": {"mil_on": 0}}, {"t": 5, "v": {"mil_on": 1}}, {"t": 10, "v": {"mil_on": 1}},
         {"t": 15, "v": {"mil_on": 0}}, {"t": 20, "v": {"mil_on": 0}}]
    cases.append({"name": "R-007 testigo", "rule": "R-007", "samples": s,
                  "expect": [{"t": 5, "state": "open"}, {"t": 15, "state": "closed"}]})

    # R-009 / R-010: mezcla pobre / rica en lazo cerrado y caliente durante 5 min.
    warm = {"coolant_c": 85, "fuel_sys_status": 2, "rpm": 2000}
    s = series(0, 400, 10, {**warm, "ltft_b1_pct": 12.0, "stft_b1_pct": 1.0})
    cases.append({"name": "R-009 ltft > 10 %", "rule": "R-009", "samples": s, "expect": [{"t": 300, "state": "open"}]})
    s = series(0, 400, 10, {**warm, "ltft_b1_pct": 6.0, "stft_b1_pct": 10.0})
    cases.append({"name": "R-009 suma > 15 %", "rule": "R-009", "samples": s, "expect": [{"t": 300, "state": "open"}]})
    s = series(0, 400, 10, {**warm, "fuel_sys_status": 4, "ltft_b1_pct": 12.0, "stft_b1_pct": 1.0})
    cases.append({"name": "R-009 no salta en lazo abierto", "rule": "R-009", "samples": s, "expect": []})
    s = series(0, 400, 10, {**warm, "coolant_c": 60, "ltft_b1_pct": 12.0, "stft_b1_pct": 1.0})
    cases.append({"name": "R-009 no salta con el motor frío", "rule": "R-009", "samples": s, "expect": []})
    s = series(0, 400, 10, {**warm, "ltft_b1_pct": -11.0, "stft_b1_pct": 0.0})
    cases.append({"name": "R-010 mezcla rica", "rule": "R-010", "samples": s, "expect": [{"t": 300, "state": "open"}]})

    # R-012: sonda delantera plana en crucero caliente (30 muestras).
    cruise = {"coolant_c": 88, "fuel_sys_status": 2, "speed_kmh": 60, "rpm": 2200}
    s = [{"t": i, "v": {**cruise, "o2_b1s1_v": 0.45 + (0.01 if i % 2 else 0.0)}} for i in range(40)]
    cases.append({"name": "R-012 sonda lenta", "rule": "R-012", "samples": s, "expect": [{"t": 29, "state": "open"}]})
    s = [{"t": i, "v": {**cruise, "o2_b1s1_v": 0.1 if i % 2 else 0.8}} for i in range(40)]
    cases.append({"name": "R-012 sonda sana", "rule": "R-012", "samples": s, "expect": []})

    # R-013: la trasera copia a la delantera.
    s = [{"t": i, "v": {**cruise, "o2_b1s1_v": 0.1 if i % 2 else 0.8, "o2_b1s2_v": 0.15 if i % 2 else 0.75}} for i in range(40)]
    cases.append({"name": "R-013 catalizador agotado", "rule": "R-013", "samples": s, "expect": [{"t": 29, "state": "open"}]})
    s = [{"t": i, "v": {**cruise, "o2_b1s1_v": 0.1 if i % 2 else 0.8, "o2_b1s2_v": 0.65 if i % 2 else 0.67}} for i in range(40)]
    cases.append({"name": "R-013 catalizador sano", "rule": "R-013", "samples": s, "expect": []})

    # R-014: 15 min en marcha sin llegar a 75 °C; cierra al llegar.
    s = [{"t": t, "v": {"rpm": 1500, "coolant_c": 60 + t // 100}} for t in range(0, 1021, 60)]
    s += [{"t": 1080, "v": {"rpm": 1500, "coolant_c": 76}}, {"t": 1140, "v": {"rpm": 1500, "coolant_c": 80}}]
    cases.append({"name": "R-014 termostato abierto", "rule": "R-014", "samples": s,
                  "expect": [{"t": 900, "state": "open"}, {"t": 1080, "state": "closed"}]})

    # R-015: ralentí alto caliente.
    s = series(0, 60, 5, {"speed_kmh": 0, "coolant_c": 85, "rpm": 1200}) + series(65, 150, 5, {"speed_kmh": 0, "coolant_c": 85, "rpm": 750})
    cases.append({"name": "R-015 ralentí alto", "rule": "R-015", "samples": s,
                  "expect": [{"t": 30, "state": "open"}, {"t": 125, "state": "closed"}]})

    # R-016: ralentí inestable (desviación > 80 rpm en 60 s).
    idle = {"speed_kmh": 0, "coolant_c": 85}
    s = [{"t": t, "v": {**idle, "rpm": 650 if (t // 2) % 2 else 850}} for t in range(0, 91, 2)]
    cases.append({"name": "R-016 ralentí inestable", "rule": "R-016", "samples": s, "expect": [{"t": 60, "state": "open"}]})
    s = [{"t": t, "v": {**idle, "rpm": 740 if (t // 2) % 2 else 760}} for t in range(0, 91, 2)]
    cases.append({"name": "R-016 ralentí estable", "rule": "R-016", "samples": s, "expect": []})

    # R-017: exceso de velocidad (evento por flanco con 60 s de separación).
    sp = [(0, 90), (5, 105), (10, 110), (15, 95), (20, 104), (25, 90), (80, 102)]
    cases.append({"name": "R-017 exceso de velocidad", "rule": "R-017",
                  "samples": [{"t": t, "v": {"speed_kmh": v}} for t, v in sp], "expect": [{"t": 5, "state": "event"}, {"t": 80, "state": "event"}]})

    # R-018: acelerón en frío.
    pts = [(0, 2000, 40), (2, 3600, 40), (4, 3000, 40), (6, 3700, 40), (40, 2000, 45), (42, 3800, 45), (50, 4000, 65)]
    cases.append({"name": "R-018 acelerón en frío", "rule": "R-018",
                  "samples": [{"t": t, "v": {"rpm": r, "coolant_c": c}} for t, r, c in pts],
                  "expect": [{"t": 2, "state": "event"}, {"t": 42, "state": "event"}]})

    # R-019: más de 10 min parado con el motor en marcha.
    s = series(0, 690, 30, {"rpm": 750, "speed_kmh": 0}) + series(720, 1980, 60, {"rpm": 1800, "speed_kmh": 40})
    cases.append({"name": "R-019 ralentí prolongado", "rule": "R-019", "samples": s,
                  "expect": [{"t": 600, "state": "open"}, {"t": 1920, "state": "closed"}]})
    return cases


def electrical_cases() -> list[dict]:
    # R-005 (reposo) y R-006 (arranque) se evalúan con cada ENGINE_START.
    return [
        {"name": "R-005 batería sana", "rule": "R-005", "input": {"off_s": 7200, "rest_v": 12.6}, "expect": None},
        {"name": "R-005 batería baja", "rule": "R-005", "input": {"off_s": 7200, "rest_v": 12.1}, "expect": "MEDIUM"},
        {"name": "R-005 batería muy baja", "rule": "R-005", "input": {"off_s": 7200, "rest_v": 11.7}, "expect": "HIGH"},
        {"name": "R-005 reposo corto no cuenta", "rule": "R-005", "input": {"off_s": 600, "rest_v": 11.7}, "expect": None},
        {"name": "R-006 arranque normal", "rule": "R-006", "input": {"crank_v": 10.4, "history": [10.5, 10.4, 10.5]}, "expect": None},
        {"name": "R-006 arranque bajo 9,6 V", "rule": "R-006", "input": {"crank_v": 9.4, "history": [10.0]}, "expect": "MEDIUM"},
        {"name": "R-006 caída de 0,5 V en la historia", "rule": "R-006", "input": {"crank_v": 9.9, "history": [10.5, 10.5, 10.4, 10.3]}, "expect": "MEDIUM"},
    ]


def scoring_cases() -> dict:
    return {
        "score": [
            {"name": "viaje limpio", "distance_km": 50, "counts": {"harsh_accel": 0, "harsh_brake": 0, "cold_high_rpm": 0, "overspeed_min": 0, "idle_min_over_3": 0}, "score": 100.0},
            {"name": "un acelerón en 100 km", "distance_km": 100, "counts": {"harsh_accel": 1, "harsh_brake": 0, "cold_high_rpm": 0, "overspeed_min": 0, "idle_min_over_3": 0}, "score": 96.0},
            {"name": "mixto en 20 km", "distance_km": 20, "counts": {"harsh_accel": 2, "harsh_brake": 1, "cold_high_rpm": 0, "overspeed_min": 1.5, "idle_min_over_3": 4}, "score": 17.5},
            {"name": "viaje corto usa 5 km", "distance_km": 2, "counts": {"harsh_accel": 0, "harsh_brake": 1, "cold_high_rpm": 0, "overspeed_min": 0, "idle_min_over_3": 0}, "score": 0.0},
            {"name": "viaje corto suave", "distance_km": 1, "counts": {"harsh_accel": 0, "harsh_brake": 0, "cold_high_rpm": 1, "overspeed_min": 0, "idle_min_over_3": 0}, "score": 40.0},
        ],
        "idle_minutes_over_3": [
            {"episodes_s": [120, 300, 600], "minutes": 9.0},
            {"episodes_s": [179, 180], "minutes": 0.0},
        ],
        "harsh_events": [
            {"name": "acelerón y frenada", "samples": [[0, 0], [1, 12], [2, 25], [3, 30], [4, 30], [5, 15], [6, 2], [7, 0]],
             "events": [{"t": 1, "type": "HARSH_ACCEL", "accel_kmhps": 12.0}, {"t": 5, "type": "HARSH_BRAKE", "accel_kmhps": -15.0}]},
            {"name": "suave", "samples": [[0, 0], [1.5, 9], [3, 18], [4.5, 27]], "events": []},
            {"name": "separación de 3 s por tipo", "samples": [[0, 0], [1, 11], [2, 22], [3, 33], [4, 44], [5, 55]],
             "events": [{"t": 1, "type": "HARSH_ACCEL", "accel_kmhps": 11.0}, {"t": 4, "type": "HARSH_ACCEL", "accel_kmhps": 11.0}]},
        ],
    }


def fuel_cases() -> dict:
    return {
        "rate": [
            {"maf_gps": 10.0, "k": 1.0, "lph": 3.2872},
            {"maf_gps": 2.5, "k": 1.0, "lph": 0.8218},
            {"maf_gps": 25.0, "k": 1.1, "lph": 9.0398},
        ],
        "calibration": [
            {"k_old": 1.0, "real_l": 40.0, "estimated_l": 36.0, "k_new": 1.0333},
            {"k_old": 1.2, "real_l": 30.0, "estimated_l": 30.0, "k_new": 1.14},
        ],
        "tolerance": 0.0005,
    }


def main() -> None:
    (OUT / "rules").mkdir(parents=True, exist_ok=True)
    (OUT / "scoring").mkdir(parents=True, exist_ok=True)
    (OUT / "fuel").mkdir(parents=True, exist_ok=True)
    dump = lambda p, d: p.write_text(json.dumps(d, indent=1, ensure_ascii=False) + "\n")  # noqa: E731
    dump(OUT / "rules" / "sustained.json", {"cases": rule_cases()})
    dump(OUT / "rules" / "electrical.json", {"cases": electrical_cases()})
    dump(OUT / "scoring" / "driving.json", scoring_cases())
    dump(OUT / "fuel" / "consumption.json", fuel_cases())


if __name__ == "__main__":
    main()
