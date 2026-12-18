"""Valida los vectores compartidos contra la implementación de referencia."""
from __future__ import annotations

import json
import sys
from pathlib import Path

import pytest
import yaml

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import reference as ref  # noqa: E402

ROOT = Path(__file__).resolve().parents[3]
RULES = yaml.safe_load((ROOT / "contract" / "rules.yaml").read_text())
TESTS = ROOT / "contract" / "tests"


def load(rel: str) -> dict:
    return json.loads((TESTS / rel).read_text())


@pytest.mark.parametrize("case", load("rules/sustained.json")["cases"], ids=lambda c: c["name"])
def test_rule_vectors(case: dict) -> None:
    eng = ref.RuleEngine(RULES["rules"], RULES["defaults"])
    got = []
    for s in case["samples"]:
        for rid, state in eng.step(s["t"], s["v"]):
            if rid == case["rule"]:
                got.append({"t": s["t"], "state": state})
    assert got == case["expect"]


@pytest.mark.parametrize("case", load("rules/electrical.json")["cases"], ids=lambda c: c["name"])
def test_electrical(case: dict) -> None:
    params = RULES["rules"][case["rule"]]["params"]
    i = case["input"]
    got = ref.r005(params, i["off_s"], i["rest_v"]) if case["rule"] == "R-005" else ref.r006(params, i["crank_v"], i["history"])
    assert got == case["expect"]


def test_scoring() -> None:
    cfg = RULES["driving_score"]
    data = load("scoring/driving.json")
    for c in data["score"]:
        assert ref.driving_score(cfg, c["distance_km"], c["counts"]) == pytest.approx(c["score"]), c["name"]
    for c in data["idle_minutes_over_3"]:
        assert ref.idle_minutes_over(cfg, c["episodes_s"]) == pytest.approx(c["minutes"])
    for c in data["harsh_events"]:
        assert ref.harsh_events(cfg, c["samples"]) == c["events"], c["name"]


def test_fuel() -> None:
    cfg = RULES["fuel"]
    data = load("fuel/consumption.json")
    tol = data["tolerance"]
    for c in data["rate"]:
        assert ref.fuel_rate_lph(cfg, c["maf_gps"], c["k"]) == pytest.approx(c["lph"], abs=tol)
    for c in data["calibration"]:
        assert ref.calibrate(cfg, c["k_old"], c["real_l"], c["estimated_l"]) == pytest.approx(c["k_new"], abs=tol)


def test_signal_ids_unique() -> None:
    sig = yaml.safe_load((ROOT / "contract" / "signals.yaml").read_text())["signals"]
    ids = [s["id"] for s in sig]
    keys = [s["key"] for s in sig]
    assert len(ids) == len(set(ids)) and len(keys) == len(set(keys))
