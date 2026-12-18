"""Genera código desde contract/ (make gen). No editar a mano los archivos generados."""
from __future__ import annotations

import re
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[2]
CONTRACT = ROOT / "contract"
HEADER = "Generado por tools/codegen/gen.py desde contract/. NO EDITAR."

PRIORITY = {"high": 1, "medium": 2, "low": 5, "event": 0, "trip": 0}
SEVERITY = {"INFO": 0, "LOW": 1, "MEDIUM": 2, "HIGH": 3, "CRITICAL": 4, "FROM_KB": -1}


def load(name: str) -> dict:
    return yaml.safe_load((CONTRACT / name).read_text())


def ident(rule_id: str) -> str:
    return rule_id.replace("-", "")


def camel(s: str) -> str:
    parts = re.split(r"[_\-]", s)
    return parts[0].lower() + "".join(p[:1].upper() + p[1:] for p in parts[1:])


def dart_str(s: str) -> str:
    return "'" + s.replace("\\", "\\\\").replace("'", "\\'").replace("$", "\\$") + "'"


def num(v: float) -> str:
    return repr(float(v)) if isinstance(v, float) else str(v)


def gen_cpp(signals: dict, rules: dict) -> str:
    out = [f"// {HEADER}", "#pragma once", "#include <cstdint>", "", "namespace lb {", "",
           f"constexpr uint32_t kSchemaVersion = {signals['schemaVersion']};", "",
           "struct SignalDef {", "    uint16_t id;", "    const char* key;",
           "    int16_t pid;        // -1 si no es un PID del modo 01",
           "    uint8_t bytes;      // bytes de datos esperados",
           "    double scale;", "    uint8_t every;      // 1 alta, 2 media, 5 baja, 0 no se consulta", "};", "",
           "namespace sig {"]
    for s in signals["signals"]:
        out.append(f"constexpr uint16_t {s['key'].upper()} = {s['id']};")
    out += ["}  // namespace sig", "", "constexpr SignalDef kSignals[] = {"]
    for s in signals["signals"]:
        pid = s.get("pid", -1)
        out.append(f"    {{{s['id']}, \"{s['key']}\", {pid}, {s.get('bytes', 0)}, {num(s['scale'])}, {PRIORITY[s['priority']]}}},")
    out += ["};", f"constexpr size_t kSignalCount = {len(signals['signals'])};", ""]
    eo = ", ".join(str(i) for i in signals["engine_off_signals"])
    out += [f"constexpr uint16_t kEngineOffSignals[] = {{{eo}}};", ""]
    out.append("namespace rules {")
    d = rules["defaults"]
    for k, v in d.items():
        out.append(f"constexpr double {camel(k)} = {num(v)};")
    for rid, r in rules["rules"].items():
        if "firmware" not in r["where"]:
            continue
        out.append(f"// {rid} {r['title_es']}")
        out.append(f"constexpr int8_t {ident(rid)}_severity = {SEVERITY[r['severity']]};")
        for k, v in r["params"].items():
            out.append(f"constexpr double {ident(rid)}_{k} = {num(v)};")
    ds = rules["driving_score"]
    out += [f"constexpr double harshAccelKmhps = {num(ds['harsh_accel_kmhps'])};",
            f"constexpr double harshBrakeKmhps = {num(ds['harsh_brake_kmhps'])};",
            f"constexpr double eventGapS = {num(ds['event_gap_s'])};",
            f"constexpr double idleFreeS = {num(ds['idle_free_s'])};",
            f"constexpr double tripStartRpm = {num(rules['trip']['start_rpm'])};",
            f"constexpr double tripEndStoppedS = {num(rules['trip']['end_stopped_s'])};",
            "}  // namespace rules", "", "}  // namespace lb", ""]
    return "\n".join(out)


def gen_dart_signals(signals: dict) -> str:
    out = [f"// {HEADER}", "// ignore_for_file: public_member_api_docs", "",
           "/// Prioridad de muestreo de una señal (§7.1).",
           "enum SignalPriority { high, medium, low, event, trip }", "",
           "class SignalDef {",
           "  const SignalDef({required this.id, required this.key, required this.nameEs, required this.unit,",
           "      required this.scale, required this.priority, this.pid});",
           "  final int id;", "  final String key;", "  final String nameEs;", "  final String unit;",
           "  final double scale;", "  final SignalPriority priority;", "  final int? pid;",
           "  double real(int raw) => raw * scale;", "}", "",
           f"const int kSchemaVersion = {signals['schemaVersion']};", "",
           "abstract final class Sig {"]
    for s in signals["signals"]:
        out.append(f"  static const int {camel(s['key'])} = {s['id']};")
    out += ["}", "", "const List<SignalDef> kSignals = <SignalDef>["]
    for s in signals["signals"]:
        pid = f", pid: {s['pid']}" if "pid" in s else ""
        out.append(f"  SignalDef(id: {s['id']}, key: {dart_str(s['key'])}, nameEs: {dart_str(s['name_es'])}, "
                   f"unit: {dart_str(str(s['unit']))}, scale: {float(s['scale'])}, priority: SignalPriority.{s['priority']}{pid}),")
    out += ["];", "", "final Map<int, SignalDef> kSignalsById = <int, SignalDef>{for (final s in kSignals) s.id: s};",
            "final Map<String, SignalDef> kSignalsByKey = <String, SignalDef>{for (final s in kSignals) s.key: s};", ""]
    return "\n".join(out)


def gen_dart_rules(rules: dict) -> str:
    out = [f"// {HEADER}", "// ignore_for_file: public_member_api_docs", "",
           "enum RuleKind { sustained, event, windowStats, warmup, restVoltage, crank, dtcNew, maintenance, server }", "",
           "class RuleDef {",
           "  const RuleDef({required this.id, required this.kind, required this.severity, required this.system,",
           "      required this.where, required this.params, required this.titleEs, required this.meaningEs,",
           "      required this.actionEs, required this.canDrive});",
           "  final String id;", "  final RuleKind kind;",
           "  /// 0 INFO … 4 CRITICAL; -1 = según la base de códigos.", "  final int severity;",
           "  final String system;", "  final List<String> where;", "  final Map<String, num> params;",
           "  final String titleEs;", "  final String meaningEs;", "  final String actionEs;", "  final String canDrive;",
           "  num p(String key) => params[key]!;", "}", ""]
    kinds = {"sustained": "sustained", "event": "event", "window_stats": "windowStats", "warmup": "warmup",
             "rest_voltage": "restVoltage", "crank": "crank", "dtc_new": "dtcNew", "maintenance": "maintenance",
             "server": "server"}
    out.append("const Map<String, RuleDef> kRules = <String, RuleDef>{")
    for rid, r in rules["rules"].items():
        params = ", ".join(f"{dart_str(k)}: {num(v)}" for k, v in r["params"].items())
        where = ", ".join(dart_str(w) for w in r["where"])
        out.append(f"  {dart_str(rid)}: RuleDef(id: {dart_str(rid)}, kind: RuleKind.{kinds[r['kind']]}, "
                   f"severity: {SEVERITY[r['severity']]}, system: {dart_str(r['system'])}, where: <String>[{where}], "
                   f"params: <String, num>{{{params}}}, titleEs: {dart_str(r['title_es'])}, "
                   f"meaningEs: {dart_str(r['meaning_es'])}, actionEs: {dart_str(r['action_es'])}, canDrive: {dart_str(r['can_drive'])}),")
    out.append("};")
    d = rules["defaults"]
    out += ["", "abstract final class RuleDefaults {"]
    for k, v in d.items():
        out.append(f"  static const num {camel(k)} = {num(v)};")
    out.append("}")
    h = rules["health"]
    out += ["", "class HealthSystemDef {",
            "  const HealthSystemDef(this.key, this.weight, this.nameEs, this.rules);",
            "  final String key;", "  final int weight;", "  final String nameEs;", "  final List<String> rules;", "}", "",
            "const List<HealthSystemDef> kHealthSystems = <HealthSystemDef>["]
    for k, s in h["systems"].items():
        rl = ", ".join(dart_str(x) for x in s["rules"])
        out.append(f"  HealthSystemDef({dart_str(k)}, {s['weight']}, {dart_str(s['name_es'])}, <String>[{rl}]),")
    out += ["];", "", "const Map<int, double> kHealthPenalty = <int, double>{"]
    for sev, pen in h["penalty"].items():
        out.append(f"  {SEVERITY[sev]}: {float(pen)},")
    out += ["};", f"const int kHealthCriticalCap = {h['critical_cap']};", ""]
    ds = rules["driving_score"]
    out += ["abstract final class DrivingScoreDefs {"]
    for k, v in ds["weights"].items():
        out.append(f"  static const double w{camel(k)[0].upper() + camel(k)[1:]} = {float(v)};")
    for k in ("min_distance_km", "harsh_accel_kmhps", "harsh_brake_kmhps", "event_gap_s", "idle_free_s"):
        out.append(f"  static const double {camel(k)} = {float(ds[k])};")
    out += ["}", "", "abstract final class FuelDefs {",
            f"  static const double afr = {float(rules['fuel']['gasoline']['afr'])};",
            f"  static const double densityGPerL = {float(rules['fuel']['gasoline']['density_g_per_l'])};",
            f"  static const double calibrationAlpha = {float(rules['fuel']['calibration_alpha'])};",
            "}", "", "abstract final class TripDefs {",
            f"  static const double startRpm = {float(rules['trip']['start_rpm'])};",
            f"  static const double endStoppedS = {float(rules['trip']['end_stopped_s'])};", "}", ""]
    return "\n".join(out)


def write(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    if not path.exists() or path.read_text() != content:
        path.write_text(content)
        print(f"generado {path.relative_to(ROOT)}")


def main() -> None:
    signals, rules = load("signals.yaml"), load("rules.yaml")
    write(ROOT / "firmware" / "include" / "generated" / "contract.h", gen_cpp(signals, rules))
    write(ROOT / "app" / "lib" / "contract" / "signals.g.dart", gen_dart_signals(signals))
    write(ROOT / "app" / "lib" / "contract" / "rules.g.dart", gen_dart_rules(rules))


if __name__ == "__main__":
    main()
