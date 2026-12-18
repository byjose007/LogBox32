import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

/// Perfil del vehículo (F-DEV-05). Fase 1: un vehículo activo, el modelo ya admite varios.
class Vehicles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get make => text().withDefault(const Constant(''))();
  TextColumn get model => text().withDefault(const Constant(''))();
  IntColumn get year => integer().nullable()();
  TextColumn get vin => text().nullable()();
  RealColumn get odometerKm => real().withDefault(const Constant(0))();
  DateTimeColumn get odometerAt => dateTime().nullable()();
  RealColumn get tankL => real().nullable()();
  RealColumn get fuelPricePerGal => real().nullable()();
  RealColumn get fuelK => real().withDefault(const Constant(1))();
  TextColumn get deviceId => text().nullable()();
  TextColumn get bleRemoteId => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Muestras guardadas cada 2 s durante la sesión (valores reales por clave de signals.yaml, en JSON).
class Samples extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get vehicleId => integer().references(Vehicles, #id)();
  DateTimeColumn get at => dateTime()();
  IntColumn get seq => integer().nullable()();
  IntColumn get tripId => integer().nullable()();
  TextColumn get values => text()();
  RealColumn get lat => real().nullable()();
  RealColumn get lon => real().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {vehicleId, seq},
  ];
}

/// Eventos del equipo (Event de logbox.proto) y de la app.
class DeviceEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get vehicleId => integer().references(Vehicles, #id)();
  IntColumn get seq => integer().nullable()();
  DateTimeColumn get at => dateTime()();
  IntColumn get type => integer()();
  IntColumn get severity => integer()();
  TextColumn get ruleId => text().withDefault(const Constant(''))();
  TextColumn get detail => text().withDefault(const Constant(''))();
  TextColumn get snapshot => text().withDefault(const Constant('{}'))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {vehicleId, seq},
  ];
}

class Trips extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get vehicleId => integer().references(Vehicles, #id)();
  DateTimeColumn get startAt => dateTime()();
  DateTimeColumn get endAt => dateTime().nullable()();
  RealColumn get distanceKm => real().withDefault(const Constant(0))();
  IntColumn get durationS => integer().withDefault(const Constant(0))();
  RealColumn get maxSpeed => real().withDefault(const Constant(0))();
  RealColumn get maxCoolant => real().nullable()();
  IntColumn get idleS => integer().withDefault(const Constant(0))();
  RealColumn get fuelL => real().withDefault(const Constant(0))();
  TextColumn get counts => text().withDefault(const Constant('{}'))();
  RealColumn get score => real().nullable()();

  /// Ruta como JSON: [[lat, lon, epochS], ...]
  TextColumn get route => text().withDefault(const Constant('[]'))();
}

class DtcReadings extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get vehicleId => integer().references(Vehicles, #id)();
  DateTimeColumn get at => dateTime()();
  TextColumn get code => text()();
  IntColumn get kind => integer()();
  BoolColumn get milOn => boolean().withDefault(const Constant(false))();
  TextColumn get freeze => text().nullable()();
  DateTimeColumn get clearedAt => dateTime().nullable()();
}

/// Alertas: una fila por apertura de regla; se cierra al recibir el cierre.
class Alerts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get vehicleId => integer().references(Vehicles, #id)();
  TextColumn get ruleId => text()();
  IntColumn get severity => integer()();
  DateTimeColumn get openedAt => dateTime()();
  DateTimeColumn get closedAt => dateTime().nullable()();
  TextColumn get source => text().withDefault(const Constant('app'))();
  TextColumn get snapshot => text().withDefault(const Constant('{}'))();
  DateTimeColumn get notifiedAt => dateTime().nullable()();
}

class MaintenanceTasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get vehicleId => integer().references(Vehicles, #id)();
  TextColumn get key => text()();
  TextColumn get customName => text().nullable()();
  IntColumn get intervalKm => integer().nullable()();
  IntColumn get intervalMonths => integer().nullable()();
  RealColumn get lastDoneKm => real().nullable()();
  DateTimeColumn get lastDoneAt => dateTime().nullable()();
}

class ServiceRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get vehicleId => integer().references(Vehicles, #id)();
  TextColumn get taskKey => text().nullable()();
  DateTimeColumn get at => dateTime()();
  RealColumn get odometerKm => real()();
  RealColumn get cost => real().withDefault(const Constant(0))();
  TextColumn get notes => text().withDefault(const Constant(''))();
}

class FuelLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get vehicleId => integer().references(Vehicles, #id)();
  DateTimeColumn get at => dateTime()();
  RealColumn get odometerKm => real()();
  RealColumn get liters => real()();
  RealColumn get totalCost => real()();
  BoolColumn get fullTank => boolean().withDefault(const Constant(true))();

  /// Litros estimados por MAF desde el lleno anterior (para calibrar k).
  RealColumn get estimatedL => real().nullable()();
}

class EngineStarts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get vehicleId => integer().references(Vehicles, #id)();
  DateTimeColumn get at => dateTime()();
  RealColumn get crankV => real().nullable()();
  RealColumn get restV => real().nullable()();
  IntColumn get offS => integer().nullable()();
}

class KvSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DriftDatabase(
  tables: [
    Vehicles,
    Samples,
    DeviceEvents,
    Trips,
    DtcReadings,
    Alerts,
    MaintenanceTasks,
    ServiceRecords,
    FuelLogs,
    EngineStarts,
    KvSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'logbox'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await customStatement('CREATE INDEX IF NOT EXISTS samples_at ON samples (vehicle_id, at)');
      await customStatement('CREATE INDEX IF NOT EXISTS events_at ON device_events (vehicle_id, at)');
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  // ---------------------------------------------------------------- ajustes
  Future<String?> getSetting(String key) async =>
      (await (select(kvSettings)..where((t) => t.key.equals(key))).getSingleOrNull())?.value;

  Future<void> setSetting(String key, String value) =>
      into(kvSettings).insertOnConflictUpdate(KvSettingsCompanion.insert(key: key, value: value));

  // ---------------------------------------------------------------- vehículos
  Stream<Vehicle?> watchActiveVehicle() =>
      (select(vehicles)
            ..orderBy([(t) => OrderingTerm.desc(t.id)])
            ..limit(1))
          .watchSingleOrNull();

  Future<Vehicle?> activeVehicle() =>
      (select(vehicles)
            ..orderBy([(t) => OrderingTerm.desc(t.id)])
            ..limit(1))
          .getSingleOrNull();

  // ---------------------------------------------------------------- eventos
  /// Inserta un evento del equipo ignorando duplicados (misma seq llegada en vivo y por FETCH_LOG).
  Future<bool> insertEventIfNew(DeviceEventsCompanion e) async {
    final id = await into(deviceEvents).insert(e, mode: InsertMode.insertOrIgnore);
    return id > 0;
  }

  Stream<List<DeviceEvent>> watchEvents(int vehicleId, {int limit = 200}) =>
      (select(deviceEvents)
            ..where((t) => t.vehicleId.equals(vehicleId))
            ..orderBy([(t) => OrderingTerm.desc(t.at)])
            ..limit(limit))
          .watch();

  // ---------------------------------------------------------------- alertas
  Future<Alert?> openAlert(int vehicleId, String ruleId) =>
      (select(alerts)
            ..where((t) => t.vehicleId.equals(vehicleId) & t.ruleId.equals(ruleId) & t.closedAt.isNull())
            ..limit(1))
          .getSingleOrNull();

  Stream<List<Alert>> watchOpenAlerts(int vehicleId) =>
      (select(alerts)
            ..where((t) => t.vehicleId.equals(vehicleId) & t.closedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.severity), (t) => OrderingTerm.desc(t.openedAt)]))
          .watch();

  Stream<List<Alert>> watchAlertHistory(int vehicleId, {int limit = 200}) =>
      (select(alerts)
            ..where((t) => t.vehicleId.equals(vehicleId))
            ..orderBy([(t) => OrderingTerm.desc(t.openedAt)])
            ..limit(limit))
          .watch();

  /// Fecha de la última notificación de una regla (para no repetir en 15 min).
  Future<DateTime?> lastNotified(int vehicleId, String ruleId) async {
    final row =
        await (select(alerts)
              ..where((t) => t.vehicleId.equals(vehicleId) & t.ruleId.equals(ruleId) & t.notifiedAt.isNotNull())
              ..orderBy([(t) => OrderingTerm.desc(t.notifiedAt)])
              ..limit(1))
            .getSingleOrNull();
    return row?.notifiedAt;
  }

  // ---------------------------------------------------------------- viajes
  Stream<List<Trip>> watchTrips(int vehicleId) =>
      (select(trips)
            ..where((t) => t.vehicleId.equals(vehicleId))
            ..orderBy([(t) => OrderingTerm.desc(t.startAt)]))
          .watch();

  Future<Trip?> openTrip(int vehicleId) =>
      (select(trips)
            ..where((t) => t.vehicleId.equals(vehicleId) & t.endAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.startAt)])
            ..limit(1))
          .getSingleOrNull();

  Future<List<Sample>> samplesBetween(int vehicleId, DateTime from, DateTime to) =>
      (select(samples)
            ..where((t) => t.vehicleId.equals(vehicleId) & t.at.isBetweenValues(from, to))
            ..orderBy([(t) => OrderingTerm.asc(t.at)]))
          .get();

  // ---------------------------------------------------------------- DTC
  Stream<List<DtcReading>> watchActiveDtcs(int vehicleId) =>
      (select(dtcReadings)
            ..where((t) => t.vehicleId.equals(vehicleId) & t.clearedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.at)]))
          .watch();

  Stream<List<DtcReading>> watchDtcHistory(int vehicleId) =>
      (select(dtcReadings)
            ..where((t) => t.vehicleId.equals(vehicleId))
            ..orderBy([(t) => OrderingTerm.desc(t.at)]))
          .watch();

  /// Sustituye la lectura activa por la nueva lista de códigos: los que ya no aparecen quedan como borrados.
  Future<List<String>> applyDtcReport(int vehicleId, DateTime at, List<(String, int)> codes, {required bool milOn}) =>
      transaction(() async {
        final active = await (select(
          dtcReadings,
        )..where((t) => t.vehicleId.equals(vehicleId) & t.clearedAt.isNull())).get();
        final activeKeys = {for (final d in active) '${d.code}/${d.kind}'};
        final newKeys = {for (final c in codes) '${c.$1}/${c.$2}'};
        for (final d in active) {
          if (!newKeys.contains('${d.code}/${d.kind}')) {
            await (update(
              dtcReadings,
            )..where((t) => t.id.equals(d.id))).write(DtcReadingsCompanion(clearedAt: Value(at)));
          }
        }
        final added = <String>[];
        for (final c in codes) {
          if (activeKeys.contains('${c.$1}/${c.$2}')) continue;
          await into(dtcReadings).insert(
            DtcReadingsCompanion.insert(vehicleId: vehicleId, at: at, code: c.$1, kind: c.$2, milOn: Value(milOn)),
          );
          added.add(c.$1);
        }
        return added;
      });

  // ---------------------------------------------------------------- mantenimiento y gastos
  Stream<List<MaintenanceTask>> watchTasks(int vehicleId) =>
      (select(maintenanceTasks)..where((t) => t.vehicleId.equals(vehicleId))).watch();

  Stream<List<ServiceRecord>> watchServices(int vehicleId) =>
      (select(serviceRecords)
            ..where((t) => t.vehicleId.equals(vehicleId))
            ..orderBy([(t) => OrderingTerm.desc(t.at)]))
          .watch();

  Stream<List<FuelLog>> watchFuel(int vehicleId) =>
      (select(fuelLogs)
            ..where((t) => t.vehicleId.equals(vehicleId))
            ..orderBy([(t) => OrderingTerm.desc(t.at)]))
          .watch();

  Future<List<EngineStart>> recentStarts(int vehicleId, {int limit = 30}) =>
      (select(engineStarts)
            ..where((t) => t.vehicleId.equals(vehicleId))
            ..orderBy([(t) => OrderingTerm.desc(t.at)])
            ..limit(limit))
          .get();

  /// Litros estimados por MAF entre dos fechas (suma de fuelL de los viajes).
  Future<double> estimatedFuelSince(int vehicleId, DateTime since) {
    final sum = trips.fuelL.sum();
    final q = selectOnly(trips)
      ..addColumns([sum])
      ..where(trips.vehicleId.equals(vehicleId) & trips.startAt.isBiggerOrEqualValue(since));
    return q.getSingle().then((row) => row.read(sum) ?? 0);
  }

  /// Borra muestras de más de `days` días (las muestras ocupan; viajes y eventos se conservan).
  Future<int> pruneSamples(int days) =>
      (delete(samples)..where((t) => t.at.isSmallerThanValue(DateTime.now().subtract(Duration(days: days))))).go();
}
