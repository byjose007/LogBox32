"""Implementación de referencia (Python) de las reglas, puntuación y consumo.

No se usa en producción: sirve para validar que los vectores de contract/tests son coherentes
con la semántica de contract/rules.yaml. Firmware (C++) y app (Dart) deben comportarse igual.
"""
from __future__ import annotations

import statistics
from dataclasses import dataclass, field
from typing import Any

Values = dict[str, float]


@dataclass
class Hysteresis:
    hold_s: float
    close_factor: float = 2.0
    is_open: bool = False
    true_since: float | None = None
    false_since: float | None = None

    def update(self, t: float, cond: bool) -> str | None:
        if cond:
            self.false_since = None
            if self.true_since is None:
                self.true_since = t
            if not self.is_open and t - self.true_since >= self.hold_s:
                self.is_open = True
                return "open"
        else:
            self.true_since = None
            if self.false_since is None:
                self.false_since = t
            if self.is_open and t - self.false_since >= self.hold_s * self.close_factor:
                self.is_open = False
                return "closed"
        return None


@dataclass
class RuleEngine:
    rules: dict[str, Any]
    defaults: dict[str, Any]
    values: Values = field(default_factory=dict)
    engine_on_since: float | None = None
    max_coolant_since_on: float = -1000.0
    hyst: dict[str, Hysteresis] = field(default_factory=dict)
    last_event: dict[str, float] = field(default_factory=dict)
    prev_cond: dict[str, bool] = field(default_factory=dict)
    window: dict[str, list[tuple[float, Values]]] = field(default_factory=dict)
    open_state: dict[str, bool] = field(default_factory=dict)

    def v(self, key: str) -> float | None:
        return self.values.get(key)

    def _h(self, rid: str) -> Hysteresis:
        if rid not in self.hyst:
            self.hyst[rid] = Hysteresis(self.rules[rid]["params"].get("hold_s", 0), self.defaults["close_factor"])
        return self.hyst[rid]

    def step(self, t: float, sample: Values) -> list[tuple[str, str]]:
        self.values.update(sample)
        d = self.defaults
        rpm = self.v("rpm")
        running = rpm is not None and rpm > d["engine_on_rpm"]
        if running:
            if self.engine_on_since is None:
                self.engine_on_since = t
                self.max_coolant_since_on = -1000.0
        else:
            self.engine_on_since = None
        coolant = self.v("coolant_c")
        if running and coolant is not None:
            self.max_coolant_since_on = max(self.max_coolant_since_on, coolant)
        running_s = (t - self.engine_on_since) if self.engine_on_since is not None else 0.0
        speed = self.v("speed_kmh")
        stopped = speed is not None and speed == 0
        warm = coolant is not None and coolant > d["warm_c"]
        closed_loop = self.v("fuel_sys_status") == d["closed_loop_code"]
        battery = self.v("battery_v")
        ltft, stft = self.v("ltft_b1_pct"), self.v("stft_b1_pct")
        out: list[tuple[str, str]] = []

        def sustained(rid: str, cond: bool) -> None:
            r = self._h(rid).update(t, cond)
            if r:
                out.append((rid, r))

        def event(rid: str, cond: bool) -> None:
            prev = self.prev_cond.get(rid, False)
            self.prev_cond[rid] = cond
            cooldown = self.rules[rid]["params"]["cooldown_s"]
            if cond and not prev:
                last = self.last_event.get(rid)
                if last is None or t - last >= cooldown:
                    self.last_event[rid] = t
                    out.append((rid, "event"))

        def window_state(rid: str, cond: bool) -> None:
            was = self.open_state.get(rid, False)
            if cond != was:
                self.open_state[rid] = cond
                out.append((rid, "open" if cond else "closed"))

        p = lambda rid: self.rules[rid]["params"]  # noqa: E731

        sustained("R-001", coolant is not None and coolant >= p("R-001")["coolant_min_c"])
        sustained("R-002", coolant is not None and coolant >= p("R-002")["coolant_min_c"])
        sustained("R-003", running and running_s > p("R-003")["engine_running_min_s"]
                  and battery is not None and battery < p("R-003")["battery_max_v"])
        sustained("R-004", battery is not None and battery > p("R-004")["battery_min_v"])
        sustained("R-007", self.v("mil_on") == 1)
        fuel_ok = running and warm and closed_loop and ltft is not None and stft is not None
        sustained("R-009", fuel_ok and (ltft > p("R-009")["ltft_min_pct"] or ltft + stft > p("R-009")["total_min_pct"]))
        sustained("R-010", fuel_ok and (ltft < p("R-010")["ltft_max_pct"] or ltft + stft < p("R-010")["total_max_pct"]))
        sustained("R-015", running and stopped and coolant is not None and coolant > p("R-015")["coolant_min_c"]
                  and rpm is not None and rpm > p("R-015")["rpm_min"])
        sustained("R-019", running and stopped)

        # R-014: calentamiento.
        r14 = p("R-014")
        if self.open_state.get("R-014", False):
            if coolant is not None and coolant >= r14["warm_c"]:
                window_state("R-014", False)
        elif running and running_s >= r14["running_s"] and self.max_coolant_since_on < r14["warm_c"]:
            window_state("R-014", True)

        # R-012 / R-013: ventana de las últimas N muestras de crucero caliente en lazo cerrado.
        cruise = running and warm and closed_loop and speed is not None and d["cruise_min_kmh"] <= speed <= d["cruise_max_kmh"]
        if cruise and self.v("o2_b1s1_v") is not None:
            w = self.window.setdefault("o2", [])
            w.append((t, dict(self.values)))
            n = p("R-012")["min_samples"]
            del w[:-n]
            if len(w) >= n:
                s1 = statistics.pstdev([x[1]["o2_b1s1_v"] for x in w])
                window_state("R-012", s1 < p("R-012")["o2_std_max_v"])
                if all("o2_b1s2_v" in x[1] for x in w) and s1 > 0:
                    s2 = statistics.pstdev([x[1]["o2_b1s2_v"] for x in w])
                    window_state("R-013", s2 / s1 > p("R-013")["ratio_min"])

        # R-016: ventana de tiempo en ralentí caliente.
        if running and stopped and warm:
            w = self.window.setdefault("idle", [])
            w.append((t, {"rpm": rpm or 0.0}))
            win = p("R-016")["window_s"]
            covered = w[0][0] <= t - win
            while w and w[0][0] < t - win:
                w.pop(0)
            if covered:
                window_state("R-016", statistics.pstdev([x[1]["rpm"] for x in w]) > p("R-016")["rpm_std_min"])
        else:
            self.window["idle"] = []

        event("R-017", speed is not None and speed > p("R-017")["speed_limit_kmh"])
        event("R-018", coolant is not None and rpm is not None and coolant < p("R-018")["coolant_max_c"]
              and rpm > p("R-018")["rpm_min"])
        return out


def r005(params: dict, off_s: float, rest_v: float) -> str | None:
    if off_s < params["rest_min_s"] or rest_v >= params["battery_max_v"]:
        return None
    return "HIGH" if rest_v < params["high_below_v"] else "MEDIUM"


def r006(params: dict, crank_v: float, history: list[float]) -> str | None:
    if crank_v < params["crank_min_v"]:
        return "MEDIUM"
    hist = history[-params["history"]:]
    if hist and statistics.median(hist) - crank_v > params["drop_v"]:
        return "MEDIUM"
    return None


def driving_score(cfg: dict, distance_km: float, counts: dict[str, float]) -> float:
    w = cfg["weights"]
    d = max(distance_km, cfg["min_distance_km"])
    penalty = sum(w[k] * counts.get(k, 0) for k in w)
    return max(0.0, 100.0 - 100.0 / d * penalty)


def idle_minutes_over(cfg: dict, episodes_s: list[float]) -> float:
    return sum(max(0.0, e - cfg["idle_free_s"]) for e in episodes_s) / 60.0


def harsh_events(cfg: dict, samples: list[list[float]]) -> list[dict]:
    out: list[dict] = []
    last: dict[str, float] = {}
    for (t0, v0), (t1, v1) in zip(samples, samples[1:]):
        dt = t1 - t0
        if dt <= 0:
            continue
        a = (v1 - v0) / dt
        kind = "HARSH_ACCEL" if a > cfg["harsh_accel_kmhps"] else "HARSH_BRAKE" if a < cfg["harsh_brake_kmhps"] else None
        if kind and (kind not in last or t1 - last[kind] >= cfg["event_gap_s"]):
            last[kind] = t1
            out.append({"t": t1, "type": kind, "accel_kmhps": round(a, 1)})
    return out


def fuel_rate_lph(cfg: dict, maf_gps: float, k: float) -> float:
    g = cfg["gasoline"]
    return maf_gps * 3600.0 / (g["afr"] * g["density_g_per_l"]) * k


def calibrate(cfg: dict, k_old: float, real_l: float, estimated_l: float) -> float:
    a = cfg["calibration_alpha"]
    return (1 - a) * k_old + a * (real_l / estimated_l)
