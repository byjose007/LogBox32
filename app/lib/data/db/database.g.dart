// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $VehiclesTable extends Vehicles with TableInfo<$VehiclesTable, Vehicle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VehiclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _makeMeta = const VerificationMeta('make');
  @override
  late final GeneratedColumn<String> make = GeneratedColumn<String>(
    'make',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _modelMeta = const VerificationMeta('model');
  @override
  late final GeneratedColumn<String> model = GeneratedColumn<String>(
    'model',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vinMeta = const VerificationMeta('vin');
  @override
  late final GeneratedColumn<String> vin = GeneratedColumn<String>(
    'vin',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _odometerKmMeta = const VerificationMeta('odometerKm');
  @override
  late final GeneratedColumn<double> odometerKm = GeneratedColumn<double>(
    'odometer_km',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _odometerAtMeta = const VerificationMeta('odometerAt');
  @override
  late final GeneratedColumn<DateTime> odometerAt = GeneratedColumn<DateTime>(
    'odometer_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tankLMeta = const VerificationMeta('tankL');
  @override
  late final GeneratedColumn<double> tankL = GeneratedColumn<double>(
    'tank_l',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fuelPricePerGalMeta = const VerificationMeta('fuelPricePerGal');
  @override
  late final GeneratedColumn<double> fuelPricePerGal = GeneratedColumn<double>(
    'fuel_price_per_gal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fuelKMeta = const VerificationMeta('fuelK');
  @override
  late final GeneratedColumn<double> fuelK = GeneratedColumn<double>(
    'fuel_k',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta('deviceId');
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bleRemoteIdMeta = const VerificationMeta('bleRemoteId');
  @override
  late final GeneratedColumn<String> bleRemoteId = GeneratedColumn<String>(
    'ble_remote_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    make,
    model,
    year,
    vin,
    odometerKm,
    odometerAt,
    tankL,
    fuelPricePerGal,
    fuelK,
    deviceId,
    bleRemoteId,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vehicles';
  @override
  VerificationContext validateIntegrity(Insertable<Vehicle> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('make')) {
      context.handle(_makeMeta, make.isAcceptableOrUnknown(data['make']!, _makeMeta));
    }
    if (data.containsKey('model')) {
      context.handle(_modelMeta, model.isAcceptableOrUnknown(data['model']!, _modelMeta));
    }
    if (data.containsKey('year')) {
      context.handle(_yearMeta, year.isAcceptableOrUnknown(data['year']!, _yearMeta));
    }
    if (data.containsKey('vin')) {
      context.handle(_vinMeta, vin.isAcceptableOrUnknown(data['vin']!, _vinMeta));
    }
    if (data.containsKey('odometer_km')) {
      context.handle(_odometerKmMeta, odometerKm.isAcceptableOrUnknown(data['odometer_km']!, _odometerKmMeta));
    }
    if (data.containsKey('odometer_at')) {
      context.handle(_odometerAtMeta, odometerAt.isAcceptableOrUnknown(data['odometer_at']!, _odometerAtMeta));
    }
    if (data.containsKey('tank_l')) {
      context.handle(_tankLMeta, tankL.isAcceptableOrUnknown(data['tank_l']!, _tankLMeta));
    }
    if (data.containsKey('fuel_price_per_gal')) {
      context.handle(
        _fuelPricePerGalMeta,
        fuelPricePerGal.isAcceptableOrUnknown(data['fuel_price_per_gal']!, _fuelPricePerGalMeta),
      );
    }
    if (data.containsKey('fuel_k')) {
      context.handle(_fuelKMeta, fuelK.isAcceptableOrUnknown(data['fuel_k']!, _fuelKMeta));
    }
    if (data.containsKey('device_id')) {
      context.handle(_deviceIdMeta, deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta));
    }
    if (data.containsKey('ble_remote_id')) {
      context.handle(_bleRemoteIdMeta, bleRemoteId.isAcceptableOrUnknown(data['ble_remote_id']!, _bleRemoteIdMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Vehicle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Vehicle(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      make: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}make'])!,
      model: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}model'])!,
      year: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}year']),
      vin: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}vin']),
      odometerKm: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}odometer_km'])!,
      odometerAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}odometer_at']),
      tankL: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}tank_l']),
      fuelPricePerGal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fuel_price_per_gal'],
      ),
      fuelK: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}fuel_k'])!,
      deviceId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}device_id']),
      bleRemoteId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}ble_remote_id']),
      createdAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $VehiclesTable createAlias(String alias) {
    return $VehiclesTable(attachedDatabase, alias);
  }
}

class Vehicle extends DataClass implements Insertable<Vehicle> {
  final int id;
  final String name;
  final String make;
  final String model;
  final int? year;
  final String? vin;
  final double odometerKm;
  final DateTime? odometerAt;
  final double? tankL;
  final double? fuelPricePerGal;
  final double fuelK;
  final String? deviceId;
  final String? bleRemoteId;
  final DateTime createdAt;
  const Vehicle({
    required this.id,
    required this.name,
    required this.make,
    required this.model,
    this.year,
    this.vin,
    required this.odometerKm,
    this.odometerAt,
    this.tankL,
    this.fuelPricePerGal,
    required this.fuelK,
    this.deviceId,
    this.bleRemoteId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['make'] = Variable<String>(make);
    map['model'] = Variable<String>(model);
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<int>(year);
    }
    if (!nullToAbsent || vin != null) {
      map['vin'] = Variable<String>(vin);
    }
    map['odometer_km'] = Variable<double>(odometerKm);
    if (!nullToAbsent || odometerAt != null) {
      map['odometer_at'] = Variable<DateTime>(odometerAt);
    }
    if (!nullToAbsent || tankL != null) {
      map['tank_l'] = Variable<double>(tankL);
    }
    if (!nullToAbsent || fuelPricePerGal != null) {
      map['fuel_price_per_gal'] = Variable<double>(fuelPricePerGal);
    }
    map['fuel_k'] = Variable<double>(fuelK);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    if (!nullToAbsent || bleRemoteId != null) {
      map['ble_remote_id'] = Variable<String>(bleRemoteId);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  VehiclesCompanion toCompanion(bool nullToAbsent) {
    return VehiclesCompanion(
      id: Value(id),
      name: Value(name),
      make: Value(make),
      model: Value(model),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      vin: vin == null && nullToAbsent ? const Value.absent() : Value(vin),
      odometerKm: Value(odometerKm),
      odometerAt: odometerAt == null && nullToAbsent ? const Value.absent() : Value(odometerAt),
      tankL: tankL == null && nullToAbsent ? const Value.absent() : Value(tankL),
      fuelPricePerGal: fuelPricePerGal == null && nullToAbsent ? const Value.absent() : Value(fuelPricePerGal),
      fuelK: Value(fuelK),
      deviceId: deviceId == null && nullToAbsent ? const Value.absent() : Value(deviceId),
      bleRemoteId: bleRemoteId == null && nullToAbsent ? const Value.absent() : Value(bleRemoteId),
      createdAt: Value(createdAt),
    );
  }

  factory Vehicle.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Vehicle(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      make: serializer.fromJson<String>(json['make']),
      model: serializer.fromJson<String>(json['model']),
      year: serializer.fromJson<int?>(json['year']),
      vin: serializer.fromJson<String?>(json['vin']),
      odometerKm: serializer.fromJson<double>(json['odometerKm']),
      odometerAt: serializer.fromJson<DateTime?>(json['odometerAt']),
      tankL: serializer.fromJson<double?>(json['tankL']),
      fuelPricePerGal: serializer.fromJson<double?>(json['fuelPricePerGal']),
      fuelK: serializer.fromJson<double>(json['fuelK']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      bleRemoteId: serializer.fromJson<String?>(json['bleRemoteId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'make': serializer.toJson<String>(make),
      'model': serializer.toJson<String>(model),
      'year': serializer.toJson<int?>(year),
      'vin': serializer.toJson<String?>(vin),
      'odometerKm': serializer.toJson<double>(odometerKm),
      'odometerAt': serializer.toJson<DateTime?>(odometerAt),
      'tankL': serializer.toJson<double?>(tankL),
      'fuelPricePerGal': serializer.toJson<double?>(fuelPricePerGal),
      'fuelK': serializer.toJson<double>(fuelK),
      'deviceId': serializer.toJson<String?>(deviceId),
      'bleRemoteId': serializer.toJson<String?>(bleRemoteId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Vehicle copyWith({
    int? id,
    String? name,
    String? make,
    String? model,
    Value<int?> year = const Value.absent(),
    Value<String?> vin = const Value.absent(),
    double? odometerKm,
    Value<DateTime?> odometerAt = const Value.absent(),
    Value<double?> tankL = const Value.absent(),
    Value<double?> fuelPricePerGal = const Value.absent(),
    double? fuelK,
    Value<String?> deviceId = const Value.absent(),
    Value<String?> bleRemoteId = const Value.absent(),
    DateTime? createdAt,
  }) => Vehicle(
    id: id ?? this.id,
    name: name ?? this.name,
    make: make ?? this.make,
    model: model ?? this.model,
    year: year.present ? year.value : this.year,
    vin: vin.present ? vin.value : this.vin,
    odometerKm: odometerKm ?? this.odometerKm,
    odometerAt: odometerAt.present ? odometerAt.value : this.odometerAt,
    tankL: tankL.present ? tankL.value : this.tankL,
    fuelPricePerGal: fuelPricePerGal.present ? fuelPricePerGal.value : this.fuelPricePerGal,
    fuelK: fuelK ?? this.fuelK,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    bleRemoteId: bleRemoteId.present ? bleRemoteId.value : this.bleRemoteId,
    createdAt: createdAt ?? this.createdAt,
  );
  Vehicle copyWithCompanion(VehiclesCompanion data) {
    return Vehicle(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      make: data.make.present ? data.make.value : this.make,
      model: data.model.present ? data.model.value : this.model,
      year: data.year.present ? data.year.value : this.year,
      vin: data.vin.present ? data.vin.value : this.vin,
      odometerKm: data.odometerKm.present ? data.odometerKm.value : this.odometerKm,
      odometerAt: data.odometerAt.present ? data.odometerAt.value : this.odometerAt,
      tankL: data.tankL.present ? data.tankL.value : this.tankL,
      fuelPricePerGal: data.fuelPricePerGal.present ? data.fuelPricePerGal.value : this.fuelPricePerGal,
      fuelK: data.fuelK.present ? data.fuelK.value : this.fuelK,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      bleRemoteId: data.bleRemoteId.present ? data.bleRemoteId.value : this.bleRemoteId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Vehicle(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('make: $make, ')
          ..write('model: $model, ')
          ..write('year: $year, ')
          ..write('vin: $vin, ')
          ..write('odometerKm: $odometerKm, ')
          ..write('odometerAt: $odometerAt, ')
          ..write('tankL: $tankL, ')
          ..write('fuelPricePerGal: $fuelPricePerGal, ')
          ..write('fuelK: $fuelK, ')
          ..write('deviceId: $deviceId, ')
          ..write('bleRemoteId: $bleRemoteId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    make,
    model,
    year,
    vin,
    odometerKm,
    odometerAt,
    tankL,
    fuelPricePerGal,
    fuelK,
    deviceId,
    bleRemoteId,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Vehicle &&
          other.id == this.id &&
          other.name == this.name &&
          other.make == this.make &&
          other.model == this.model &&
          other.year == this.year &&
          other.vin == this.vin &&
          other.odometerKm == this.odometerKm &&
          other.odometerAt == this.odometerAt &&
          other.tankL == this.tankL &&
          other.fuelPricePerGal == this.fuelPricePerGal &&
          other.fuelK == this.fuelK &&
          other.deviceId == this.deviceId &&
          other.bleRemoteId == this.bleRemoteId &&
          other.createdAt == this.createdAt);
}

class VehiclesCompanion extends UpdateCompanion<Vehicle> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> make;
  final Value<String> model;
  final Value<int?> year;
  final Value<String?> vin;
  final Value<double> odometerKm;
  final Value<DateTime?> odometerAt;
  final Value<double?> tankL;
  final Value<double?> fuelPricePerGal;
  final Value<double> fuelK;
  final Value<String?> deviceId;
  final Value<String?> bleRemoteId;
  final Value<DateTime> createdAt;
  const VehiclesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.make = const Value.absent(),
    this.model = const Value.absent(),
    this.year = const Value.absent(),
    this.vin = const Value.absent(),
    this.odometerKm = const Value.absent(),
    this.odometerAt = const Value.absent(),
    this.tankL = const Value.absent(),
    this.fuelPricePerGal = const Value.absent(),
    this.fuelK = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.bleRemoteId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  VehiclesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.make = const Value.absent(),
    this.model = const Value.absent(),
    this.year = const Value.absent(),
    this.vin = const Value.absent(),
    this.odometerKm = const Value.absent(),
    this.odometerAt = const Value.absent(),
    this.tankL = const Value.absent(),
    this.fuelPricePerGal = const Value.absent(),
    this.fuelK = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.bleRemoteId = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Vehicle> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? make,
    Expression<String>? model,
    Expression<int>? year,
    Expression<String>? vin,
    Expression<double>? odometerKm,
    Expression<DateTime>? odometerAt,
    Expression<double>? tankL,
    Expression<double>? fuelPricePerGal,
    Expression<double>? fuelK,
    Expression<String>? deviceId,
    Expression<String>? bleRemoteId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (make != null) 'make': make,
      if (model != null) 'model': model,
      if (year != null) 'year': year,
      if (vin != null) 'vin': vin,
      if (odometerKm != null) 'odometer_km': odometerKm,
      if (odometerAt != null) 'odometer_at': odometerAt,
      if (tankL != null) 'tank_l': tankL,
      if (fuelPricePerGal != null) 'fuel_price_per_gal': fuelPricePerGal,
      if (fuelK != null) 'fuel_k': fuelK,
      if (deviceId != null) 'device_id': deviceId,
      if (bleRemoteId != null) 'ble_remote_id': bleRemoteId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  VehiclesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? make,
    Value<String>? model,
    Value<int?>? year,
    Value<String?>? vin,
    Value<double>? odometerKm,
    Value<DateTime?>? odometerAt,
    Value<double?>? tankL,
    Value<double?>? fuelPricePerGal,
    Value<double>? fuelK,
    Value<String?>? deviceId,
    Value<String?>? bleRemoteId,
    Value<DateTime>? createdAt,
  }) {
    return VehiclesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      make: make ?? this.make,
      model: model ?? this.model,
      year: year ?? this.year,
      vin: vin ?? this.vin,
      odometerKm: odometerKm ?? this.odometerKm,
      odometerAt: odometerAt ?? this.odometerAt,
      tankL: tankL ?? this.tankL,
      fuelPricePerGal: fuelPricePerGal ?? this.fuelPricePerGal,
      fuelK: fuelK ?? this.fuelK,
      deviceId: deviceId ?? this.deviceId,
      bleRemoteId: bleRemoteId ?? this.bleRemoteId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (make.present) {
      map['make'] = Variable<String>(make.value);
    }
    if (model.present) {
      map['model'] = Variable<String>(model.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (vin.present) {
      map['vin'] = Variable<String>(vin.value);
    }
    if (odometerKm.present) {
      map['odometer_km'] = Variable<double>(odometerKm.value);
    }
    if (odometerAt.present) {
      map['odometer_at'] = Variable<DateTime>(odometerAt.value);
    }
    if (tankL.present) {
      map['tank_l'] = Variable<double>(tankL.value);
    }
    if (fuelPricePerGal.present) {
      map['fuel_price_per_gal'] = Variable<double>(fuelPricePerGal.value);
    }
    if (fuelK.present) {
      map['fuel_k'] = Variable<double>(fuelK.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (bleRemoteId.present) {
      map['ble_remote_id'] = Variable<String>(bleRemoteId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VehiclesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('make: $make, ')
          ..write('model: $model, ')
          ..write('year: $year, ')
          ..write('vin: $vin, ')
          ..write('odometerKm: $odometerKm, ')
          ..write('odometerAt: $odometerAt, ')
          ..write('tankL: $tankL, ')
          ..write('fuelPricePerGal: $fuelPricePerGal, ')
          ..write('fuelK: $fuelK, ')
          ..write('deviceId: $deviceId, ')
          ..write('bleRemoteId: $bleRemoteId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $SamplesTable extends Samples with TableInfo<$SamplesTable, Sample> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SamplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta('vehicleId');
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES vehicles (id)'),
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tripIdMeta = const VerificationMeta('tripId');
  @override
  late final GeneratedColumn<int> tripId = GeneratedColumn<int>(
    'trip_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _valuesMeta = const VerificationMeta('values');
  @override
  late final GeneratedColumn<String> values = GeneratedColumn<String>(
    'values',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lonMeta = const VerificationMeta('lon');
  @override
  late final GeneratedColumn<double> lon = GeneratedColumn<double>(
    'lon',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, vehicleId, at, seq, tripId, values, lat, lon];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'samples';
  @override
  VerificationContext validateIntegrity(Insertable<Sample> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta, vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(_seqMeta, seq.isAcceptableOrUnknown(data['seq']!, _seqMeta));
    }
    if (data.containsKey('trip_id')) {
      context.handle(_tripIdMeta, tripId.isAcceptableOrUnknown(data['trip_id']!, _tripIdMeta));
    }
    if (data.containsKey('values')) {
      context.handle(_valuesMeta, values.isAcceptableOrUnknown(data['values']!, _valuesMeta));
    } else if (isInserting) {
      context.missing(_valuesMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(_latMeta, lat.isAcceptableOrUnknown(data['lat']!, _latMeta));
    }
    if (data.containsKey('lon')) {
      context.handle(_lonMeta, lon.isAcceptableOrUnknown(data['lon']!, _lonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {vehicleId, seq},
  ];
  @override
  Sample map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Sample(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      seq: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}seq']),
      tripId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}trip_id']),
      values: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}values'])!,
      lat: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}lat']),
      lon: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}lon']),
    );
  }

  @override
  $SamplesTable createAlias(String alias) {
    return $SamplesTable(attachedDatabase, alias);
  }
}

class Sample extends DataClass implements Insertable<Sample> {
  final int id;
  final int vehicleId;
  final DateTime at;
  final int? seq;
  final int? tripId;
  final String values;
  final double? lat;
  final double? lon;
  const Sample({
    required this.id,
    required this.vehicleId,
    required this.at,
    this.seq,
    this.tripId,
    required this.values,
    this.lat,
    this.lon,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    map['at'] = Variable<DateTime>(at);
    if (!nullToAbsent || seq != null) {
      map['seq'] = Variable<int>(seq);
    }
    if (!nullToAbsent || tripId != null) {
      map['trip_id'] = Variable<int>(tripId);
    }
    map['values'] = Variable<String>(values);
    if (!nullToAbsent || lat != null) {
      map['lat'] = Variable<double>(lat);
    }
    if (!nullToAbsent || lon != null) {
      map['lon'] = Variable<double>(lon);
    }
    return map;
  }

  SamplesCompanion toCompanion(bool nullToAbsent) {
    return SamplesCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      at: Value(at),
      seq: seq == null && nullToAbsent ? const Value.absent() : Value(seq),
      tripId: tripId == null && nullToAbsent ? const Value.absent() : Value(tripId),
      values: Value(values),
      lat: lat == null && nullToAbsent ? const Value.absent() : Value(lat),
      lon: lon == null && nullToAbsent ? const Value.absent() : Value(lon),
    );
  }

  factory Sample.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Sample(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicleId']),
      at: serializer.fromJson<DateTime>(json['at']),
      seq: serializer.fromJson<int?>(json['seq']),
      tripId: serializer.fromJson<int?>(json['tripId']),
      values: serializer.fromJson<String>(json['values']),
      lat: serializer.fromJson<double?>(json['lat']),
      lon: serializer.fromJson<double?>(json['lon']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicleId': serializer.toJson<int>(vehicleId),
      'at': serializer.toJson<DateTime>(at),
      'seq': serializer.toJson<int?>(seq),
      'tripId': serializer.toJson<int?>(tripId),
      'values': serializer.toJson<String>(values),
      'lat': serializer.toJson<double?>(lat),
      'lon': serializer.toJson<double?>(lon),
    };
  }

  Sample copyWith({
    int? id,
    int? vehicleId,
    DateTime? at,
    Value<int?> seq = const Value.absent(),
    Value<int?> tripId = const Value.absent(),
    String? values,
    Value<double?> lat = const Value.absent(),
    Value<double?> lon = const Value.absent(),
  }) => Sample(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    at: at ?? this.at,
    seq: seq.present ? seq.value : this.seq,
    tripId: tripId.present ? tripId.value : this.tripId,
    values: values ?? this.values,
    lat: lat.present ? lat.value : this.lat,
    lon: lon.present ? lon.value : this.lon,
  );
  Sample copyWithCompanion(SamplesCompanion data) {
    return Sample(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      at: data.at.present ? data.at.value : this.at,
      seq: data.seq.present ? data.seq.value : this.seq,
      tripId: data.tripId.present ? data.tripId.value : this.tripId,
      values: data.values.present ? data.values.value : this.values,
      lat: data.lat.present ? data.lat.value : this.lat,
      lon: data.lon.present ? data.lon.value : this.lon,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Sample(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('at: $at, ')
          ..write('seq: $seq, ')
          ..write('tripId: $tripId, ')
          ..write('values: $values, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vehicleId, at, seq, tripId, values, lat, lon);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Sample &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.at == this.at &&
          other.seq == this.seq &&
          other.tripId == this.tripId &&
          other.values == this.values &&
          other.lat == this.lat &&
          other.lon == this.lon);
}

class SamplesCompanion extends UpdateCompanion<Sample> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<DateTime> at;
  final Value<int?> seq;
  final Value<int?> tripId;
  final Value<String> values;
  final Value<double?> lat;
  final Value<double?> lon;
  const SamplesCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.at = const Value.absent(),
    this.seq = const Value.absent(),
    this.tripId = const Value.absent(),
    this.values = const Value.absent(),
    this.lat = const Value.absent(),
    this.lon = const Value.absent(),
  });
  SamplesCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    required DateTime at,
    this.seq = const Value.absent(),
    this.tripId = const Value.absent(),
    required String values,
    this.lat = const Value.absent(),
    this.lon = const Value.absent(),
  }) : vehicleId = Value(vehicleId),
       at = Value(at),
       values = Value(values);
  static Insertable<Sample> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<DateTime>? at,
    Expression<int>? seq,
    Expression<int>? tripId,
    Expression<String>? values,
    Expression<double>? lat,
    Expression<double>? lon,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (at != null) 'at': at,
      if (seq != null) 'seq': seq,
      if (tripId != null) 'trip_id': tripId,
      if (values != null) 'values': values,
      if (lat != null) 'lat': lat,
      if (lon != null) 'lon': lon,
    });
  }

  SamplesCompanion copyWith({
    Value<int>? id,
    Value<int>? vehicleId,
    Value<DateTime>? at,
    Value<int?>? seq,
    Value<int?>? tripId,
    Value<String>? values,
    Value<double?>? lat,
    Value<double?>? lon,
  }) {
    return SamplesCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      at: at ?? this.at,
      seq: seq ?? this.seq,
      tripId: tripId ?? this.tripId,
      values: values ?? this.values,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (tripId.present) {
      map['trip_id'] = Variable<int>(tripId.value);
    }
    if (values.present) {
      map['values'] = Variable<String>(values.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lon.present) {
      map['lon'] = Variable<double>(lon.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SamplesCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('at: $at, ')
          ..write('seq: $seq, ')
          ..write('tripId: $tripId, ')
          ..write('values: $values, ')
          ..write('lat: $lat, ')
          ..write('lon: $lon')
          ..write(')'))
        .toString();
  }
}

class $DeviceEventsTable extends DeviceEvents with TableInfo<$DeviceEventsTable, DeviceEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeviceEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta('vehicleId');
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES vehicles (id)'),
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<int> type = GeneratedColumn<int>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severityMeta = const VerificationMeta('severity');
  @override
  late final GeneratedColumn<int> severity = GeneratedColumn<int>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ruleIdMeta = const VerificationMeta('ruleId');
  @override
  late final GeneratedColumn<String> ruleId = GeneratedColumn<String>(
    'rule_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _detailMeta = const VerificationMeta('detail');
  @override
  late final GeneratedColumn<String> detail = GeneratedColumn<String>(
    'detail',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _snapshotMeta = const VerificationMeta('snapshot');
  @override
  late final GeneratedColumn<String> snapshot = GeneratedColumn<String>(
    'snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, vehicleId, seq, at, type, severity, ruleId, detail, snapshot];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'device_events';
  @override
  VerificationContext validateIntegrity(Insertable<DeviceEvent> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta, vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(_seqMeta, seq.isAcceptableOrUnknown(data['seq']!, _seqMeta));
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('type')) {
      context.handle(_typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(_severityMeta, severity.isAcceptableOrUnknown(data['severity']!, _severityMeta));
    } else if (isInserting) {
      context.missing(_severityMeta);
    }
    if (data.containsKey('rule_id')) {
      context.handle(_ruleIdMeta, ruleId.isAcceptableOrUnknown(data['rule_id']!, _ruleIdMeta));
    }
    if (data.containsKey('detail')) {
      context.handle(_detailMeta, detail.isAcceptableOrUnknown(data['detail']!, _detailMeta));
    }
    if (data.containsKey('snapshot')) {
      context.handle(_snapshotMeta, snapshot.isAcceptableOrUnknown(data['snapshot']!, _snapshotMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {vehicleId, seq},
  ];
  @override
  DeviceEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeviceEvent(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      seq: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}seq']),
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      type: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}type'])!,
      severity: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}severity'])!,
      ruleId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}rule_id'])!,
      detail: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}detail'])!,
      snapshot: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}snapshot'])!,
    );
  }

  @override
  $DeviceEventsTable createAlias(String alias) {
    return $DeviceEventsTable(attachedDatabase, alias);
  }
}

class DeviceEvent extends DataClass implements Insertable<DeviceEvent> {
  final int id;
  final int vehicleId;
  final int? seq;
  final DateTime at;
  final int type;
  final int severity;
  final String ruleId;
  final String detail;
  final String snapshot;
  const DeviceEvent({
    required this.id,
    required this.vehicleId,
    this.seq,
    required this.at,
    required this.type,
    required this.severity,
    required this.ruleId,
    required this.detail,
    required this.snapshot,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    if (!nullToAbsent || seq != null) {
      map['seq'] = Variable<int>(seq);
    }
    map['at'] = Variable<DateTime>(at);
    map['type'] = Variable<int>(type);
    map['severity'] = Variable<int>(severity);
    map['rule_id'] = Variable<String>(ruleId);
    map['detail'] = Variable<String>(detail);
    map['snapshot'] = Variable<String>(snapshot);
    return map;
  }

  DeviceEventsCompanion toCompanion(bool nullToAbsent) {
    return DeviceEventsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      seq: seq == null && nullToAbsent ? const Value.absent() : Value(seq),
      at: Value(at),
      type: Value(type),
      severity: Value(severity),
      ruleId: Value(ruleId),
      detail: Value(detail),
      snapshot: Value(snapshot),
    );
  }

  factory DeviceEvent.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeviceEvent(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicleId']),
      seq: serializer.fromJson<int?>(json['seq']),
      at: serializer.fromJson<DateTime>(json['at']),
      type: serializer.fromJson<int>(json['type']),
      severity: serializer.fromJson<int>(json['severity']),
      ruleId: serializer.fromJson<String>(json['ruleId']),
      detail: serializer.fromJson<String>(json['detail']),
      snapshot: serializer.fromJson<String>(json['snapshot']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicleId': serializer.toJson<int>(vehicleId),
      'seq': serializer.toJson<int?>(seq),
      'at': serializer.toJson<DateTime>(at),
      'type': serializer.toJson<int>(type),
      'severity': serializer.toJson<int>(severity),
      'ruleId': serializer.toJson<String>(ruleId),
      'detail': serializer.toJson<String>(detail),
      'snapshot': serializer.toJson<String>(snapshot),
    };
  }

  DeviceEvent copyWith({
    int? id,
    int? vehicleId,
    Value<int?> seq = const Value.absent(),
    DateTime? at,
    int? type,
    int? severity,
    String? ruleId,
    String? detail,
    String? snapshot,
  }) => DeviceEvent(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    seq: seq.present ? seq.value : this.seq,
    at: at ?? this.at,
    type: type ?? this.type,
    severity: severity ?? this.severity,
    ruleId: ruleId ?? this.ruleId,
    detail: detail ?? this.detail,
    snapshot: snapshot ?? this.snapshot,
  );
  DeviceEvent copyWithCompanion(DeviceEventsCompanion data) {
    return DeviceEvent(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      seq: data.seq.present ? data.seq.value : this.seq,
      at: data.at.present ? data.at.value : this.at,
      type: data.type.present ? data.type.value : this.type,
      severity: data.severity.present ? data.severity.value : this.severity,
      ruleId: data.ruleId.present ? data.ruleId.value : this.ruleId,
      detail: data.detail.present ? data.detail.value : this.detail,
      snapshot: data.snapshot.present ? data.snapshot.value : this.snapshot,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeviceEvent(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('seq: $seq, ')
          ..write('at: $at, ')
          ..write('type: $type, ')
          ..write('severity: $severity, ')
          ..write('ruleId: $ruleId, ')
          ..write('detail: $detail, ')
          ..write('snapshot: $snapshot')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vehicleId, seq, at, type, severity, ruleId, detail, snapshot);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeviceEvent &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.seq == this.seq &&
          other.at == this.at &&
          other.type == this.type &&
          other.severity == this.severity &&
          other.ruleId == this.ruleId &&
          other.detail == this.detail &&
          other.snapshot == this.snapshot);
}

class DeviceEventsCompanion extends UpdateCompanion<DeviceEvent> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<int?> seq;
  final Value<DateTime> at;
  final Value<int> type;
  final Value<int> severity;
  final Value<String> ruleId;
  final Value<String> detail;
  final Value<String> snapshot;
  const DeviceEventsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.seq = const Value.absent(),
    this.at = const Value.absent(),
    this.type = const Value.absent(),
    this.severity = const Value.absent(),
    this.ruleId = const Value.absent(),
    this.detail = const Value.absent(),
    this.snapshot = const Value.absent(),
  });
  DeviceEventsCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    this.seq = const Value.absent(),
    required DateTime at,
    required int type,
    required int severity,
    this.ruleId = const Value.absent(),
    this.detail = const Value.absent(),
    this.snapshot = const Value.absent(),
  }) : vehicleId = Value(vehicleId),
       at = Value(at),
       type = Value(type),
       severity = Value(severity);
  static Insertable<DeviceEvent> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<int>? seq,
    Expression<DateTime>? at,
    Expression<int>? type,
    Expression<int>? severity,
    Expression<String>? ruleId,
    Expression<String>? detail,
    Expression<String>? snapshot,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (seq != null) 'seq': seq,
      if (at != null) 'at': at,
      if (type != null) 'type': type,
      if (severity != null) 'severity': severity,
      if (ruleId != null) 'rule_id': ruleId,
      if (detail != null) 'detail': detail,
      if (snapshot != null) 'snapshot': snapshot,
    });
  }

  DeviceEventsCompanion copyWith({
    Value<int>? id,
    Value<int>? vehicleId,
    Value<int?>? seq,
    Value<DateTime>? at,
    Value<int>? type,
    Value<int>? severity,
    Value<String>? ruleId,
    Value<String>? detail,
    Value<String>? snapshot,
  }) {
    return DeviceEventsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      seq: seq ?? this.seq,
      at: at ?? this.at,
      type: type ?? this.type,
      severity: severity ?? this.severity,
      ruleId: ruleId ?? this.ruleId,
      detail: detail ?? this.detail,
      snapshot: snapshot ?? this.snapshot,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (type.present) {
      map['type'] = Variable<int>(type.value);
    }
    if (severity.present) {
      map['severity'] = Variable<int>(severity.value);
    }
    if (ruleId.present) {
      map['rule_id'] = Variable<String>(ruleId.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    if (snapshot.present) {
      map['snapshot'] = Variable<String>(snapshot.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeviceEventsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('seq: $seq, ')
          ..write('at: $at, ')
          ..write('type: $type, ')
          ..write('severity: $severity, ')
          ..write('ruleId: $ruleId, ')
          ..write('detail: $detail, ')
          ..write('snapshot: $snapshot')
          ..write(')'))
        .toString();
  }
}

class $TripsTable extends Trips with TableInfo<$TripsTable, Trip> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta('vehicleId');
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES vehicles (id)'),
  );
  static const VerificationMeta _startAtMeta = const VerificationMeta('startAt');
  @override
  late final GeneratedColumn<DateTime> startAt = GeneratedColumn<DateTime>(
    'start_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endAtMeta = const VerificationMeta('endAt');
  @override
  late final GeneratedColumn<DateTime> endAt = GeneratedColumn<DateTime>(
    'end_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceKmMeta = const VerificationMeta('distanceKm');
  @override
  late final GeneratedColumn<double> distanceKm = GeneratedColumn<double>(
    'distance_km',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _durationSMeta = const VerificationMeta('durationS');
  @override
  late final GeneratedColumn<int> durationS = GeneratedColumn<int>(
    'duration_s',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxSpeedMeta = const VerificationMeta('maxSpeed');
  @override
  late final GeneratedColumn<double> maxSpeed = GeneratedColumn<double>(
    'max_speed',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _maxCoolantMeta = const VerificationMeta('maxCoolant');
  @override
  late final GeneratedColumn<double> maxCoolant = GeneratedColumn<double>(
    'max_coolant',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idleSMeta = const VerificationMeta('idleS');
  @override
  late final GeneratedColumn<int> idleS = GeneratedColumn<int>(
    'idle_s',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fuelLMeta = const VerificationMeta('fuelL');
  @override
  late final GeneratedColumn<double> fuelL = GeneratedColumn<double>(
    'fuel_l',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _countsMeta = const VerificationMeta('counts');
  @override
  late final GeneratedColumn<String> counts = GeneratedColumn<String>(
    'counts',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<double> score = GeneratedColumn<double>(
    'score',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    startAt,
    endAt,
    distanceKm,
    durationS,
    maxSpeed,
    maxCoolant,
    idleS,
    fuelL,
    counts,
    score,
    route,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trips';
  @override
  VerificationContext validateIntegrity(Insertable<Trip> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta, vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('start_at')) {
      context.handle(_startAtMeta, startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta));
    } else if (isInserting) {
      context.missing(_startAtMeta);
    }
    if (data.containsKey('end_at')) {
      context.handle(_endAtMeta, endAt.isAcceptableOrUnknown(data['end_at']!, _endAtMeta));
    }
    if (data.containsKey('distance_km')) {
      context.handle(_distanceKmMeta, distanceKm.isAcceptableOrUnknown(data['distance_km']!, _distanceKmMeta));
    }
    if (data.containsKey('duration_s')) {
      context.handle(_durationSMeta, durationS.isAcceptableOrUnknown(data['duration_s']!, _durationSMeta));
    }
    if (data.containsKey('max_speed')) {
      context.handle(_maxSpeedMeta, maxSpeed.isAcceptableOrUnknown(data['max_speed']!, _maxSpeedMeta));
    }
    if (data.containsKey('max_coolant')) {
      context.handle(_maxCoolantMeta, maxCoolant.isAcceptableOrUnknown(data['max_coolant']!, _maxCoolantMeta));
    }
    if (data.containsKey('idle_s')) {
      context.handle(_idleSMeta, idleS.isAcceptableOrUnknown(data['idle_s']!, _idleSMeta));
    }
    if (data.containsKey('fuel_l')) {
      context.handle(_fuelLMeta, fuelL.isAcceptableOrUnknown(data['fuel_l']!, _fuelLMeta));
    }
    if (data.containsKey('counts')) {
      context.handle(_countsMeta, counts.isAcceptableOrUnknown(data['counts']!, _countsMeta));
    }
    if (data.containsKey('score')) {
      context.handle(_scoreMeta, score.isAcceptableOrUnknown(data['score']!, _scoreMeta));
    }
    if (data.containsKey('route')) {
      context.handle(_routeMeta, route.isAcceptableOrUnknown(data['route']!, _routeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Trip map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Trip(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      startAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}start_at'])!,
      endAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}end_at']),
      distanceKm: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}distance_km'])!,
      durationS: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}duration_s'])!,
      maxSpeed: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}max_speed'])!,
      maxCoolant: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}max_coolant']),
      idleS: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}idle_s'])!,
      fuelL: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}fuel_l'])!,
      counts: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}counts'])!,
      score: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}score']),
      route: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}route'])!,
    );
  }

  @override
  $TripsTable createAlias(String alias) {
    return $TripsTable(attachedDatabase, alias);
  }
}

class Trip extends DataClass implements Insertable<Trip> {
  final int id;
  final int vehicleId;
  final DateTime startAt;
  final DateTime? endAt;
  final double distanceKm;
  final int durationS;
  final double maxSpeed;
  final double? maxCoolant;
  final int idleS;
  final double fuelL;
  final String counts;
  final double? score;

  /// Ruta como JSON: [[lat, lon, epochS], ...]
  final String route;
  const Trip({
    required this.id,
    required this.vehicleId,
    required this.startAt,
    this.endAt,
    required this.distanceKm,
    required this.durationS,
    required this.maxSpeed,
    this.maxCoolant,
    required this.idleS,
    required this.fuelL,
    required this.counts,
    this.score,
    required this.route,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    map['start_at'] = Variable<DateTime>(startAt);
    if (!nullToAbsent || endAt != null) {
      map['end_at'] = Variable<DateTime>(endAt);
    }
    map['distance_km'] = Variable<double>(distanceKm);
    map['duration_s'] = Variable<int>(durationS);
    map['max_speed'] = Variable<double>(maxSpeed);
    if (!nullToAbsent || maxCoolant != null) {
      map['max_coolant'] = Variable<double>(maxCoolant);
    }
    map['idle_s'] = Variable<int>(idleS);
    map['fuel_l'] = Variable<double>(fuelL);
    map['counts'] = Variable<String>(counts);
    if (!nullToAbsent || score != null) {
      map['score'] = Variable<double>(score);
    }
    map['route'] = Variable<String>(route);
    return map;
  }

  TripsCompanion toCompanion(bool nullToAbsent) {
    return TripsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      startAt: Value(startAt),
      endAt: endAt == null && nullToAbsent ? const Value.absent() : Value(endAt),
      distanceKm: Value(distanceKm),
      durationS: Value(durationS),
      maxSpeed: Value(maxSpeed),
      maxCoolant: maxCoolant == null && nullToAbsent ? const Value.absent() : Value(maxCoolant),
      idleS: Value(idleS),
      fuelL: Value(fuelL),
      counts: Value(counts),
      score: score == null && nullToAbsent ? const Value.absent() : Value(score),
      route: Value(route),
    );
  }

  factory Trip.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Trip(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicleId']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      endAt: serializer.fromJson<DateTime?>(json['endAt']),
      distanceKm: serializer.fromJson<double>(json['distanceKm']),
      durationS: serializer.fromJson<int>(json['durationS']),
      maxSpeed: serializer.fromJson<double>(json['maxSpeed']),
      maxCoolant: serializer.fromJson<double?>(json['maxCoolant']),
      idleS: serializer.fromJson<int>(json['idleS']),
      fuelL: serializer.fromJson<double>(json['fuelL']),
      counts: serializer.fromJson<String>(json['counts']),
      score: serializer.fromJson<double?>(json['score']),
      route: serializer.fromJson<String>(json['route']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicleId': serializer.toJson<int>(vehicleId),
      'startAt': serializer.toJson<DateTime>(startAt),
      'endAt': serializer.toJson<DateTime?>(endAt),
      'distanceKm': serializer.toJson<double>(distanceKm),
      'durationS': serializer.toJson<int>(durationS),
      'maxSpeed': serializer.toJson<double>(maxSpeed),
      'maxCoolant': serializer.toJson<double?>(maxCoolant),
      'idleS': serializer.toJson<int>(idleS),
      'fuelL': serializer.toJson<double>(fuelL),
      'counts': serializer.toJson<String>(counts),
      'score': serializer.toJson<double?>(score),
      'route': serializer.toJson<String>(route),
    };
  }

  Trip copyWith({
    int? id,
    int? vehicleId,
    DateTime? startAt,
    Value<DateTime?> endAt = const Value.absent(),
    double? distanceKm,
    int? durationS,
    double? maxSpeed,
    Value<double?> maxCoolant = const Value.absent(),
    int? idleS,
    double? fuelL,
    String? counts,
    Value<double?> score = const Value.absent(),
    String? route,
  }) => Trip(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    startAt: startAt ?? this.startAt,
    endAt: endAt.present ? endAt.value : this.endAt,
    distanceKm: distanceKm ?? this.distanceKm,
    durationS: durationS ?? this.durationS,
    maxSpeed: maxSpeed ?? this.maxSpeed,
    maxCoolant: maxCoolant.present ? maxCoolant.value : this.maxCoolant,
    idleS: idleS ?? this.idleS,
    fuelL: fuelL ?? this.fuelL,
    counts: counts ?? this.counts,
    score: score.present ? score.value : this.score,
    route: route ?? this.route,
  );
  Trip copyWithCompanion(TripsCompanion data) {
    return Trip(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      distanceKm: data.distanceKm.present ? data.distanceKm.value : this.distanceKm,
      durationS: data.durationS.present ? data.durationS.value : this.durationS,
      maxSpeed: data.maxSpeed.present ? data.maxSpeed.value : this.maxSpeed,
      maxCoolant: data.maxCoolant.present ? data.maxCoolant.value : this.maxCoolant,
      idleS: data.idleS.present ? data.idleS.value : this.idleS,
      fuelL: data.fuelL.present ? data.fuelL.value : this.fuelL,
      counts: data.counts.present ? data.counts.value : this.counts,
      score: data.score.present ? data.score.value : this.score,
      route: data.route.present ? data.route.value : this.route,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Trip(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('durationS: $durationS, ')
          ..write('maxSpeed: $maxSpeed, ')
          ..write('maxCoolant: $maxCoolant, ')
          ..write('idleS: $idleS, ')
          ..write('fuelL: $fuelL, ')
          ..write('counts: $counts, ')
          ..write('score: $score, ')
          ..write('route: $route')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    vehicleId,
    startAt,
    endAt,
    distanceKm,
    durationS,
    maxSpeed,
    maxCoolant,
    idleS,
    fuelL,
    counts,
    score,
    route,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Trip &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.startAt == this.startAt &&
          other.endAt == this.endAt &&
          other.distanceKm == this.distanceKm &&
          other.durationS == this.durationS &&
          other.maxSpeed == this.maxSpeed &&
          other.maxCoolant == this.maxCoolant &&
          other.idleS == this.idleS &&
          other.fuelL == this.fuelL &&
          other.counts == this.counts &&
          other.score == this.score &&
          other.route == this.route);
}

class TripsCompanion extends UpdateCompanion<Trip> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<DateTime> startAt;
  final Value<DateTime?> endAt;
  final Value<double> distanceKm;
  final Value<int> durationS;
  final Value<double> maxSpeed;
  final Value<double?> maxCoolant;
  final Value<int> idleS;
  final Value<double> fuelL;
  final Value<String> counts;
  final Value<double?> score;
  final Value<String> route;
  const TripsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.startAt = const Value.absent(),
    this.endAt = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.durationS = const Value.absent(),
    this.maxSpeed = const Value.absent(),
    this.maxCoolant = const Value.absent(),
    this.idleS = const Value.absent(),
    this.fuelL = const Value.absent(),
    this.counts = const Value.absent(),
    this.score = const Value.absent(),
    this.route = const Value.absent(),
  });
  TripsCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    required DateTime startAt,
    this.endAt = const Value.absent(),
    this.distanceKm = const Value.absent(),
    this.durationS = const Value.absent(),
    this.maxSpeed = const Value.absent(),
    this.maxCoolant = const Value.absent(),
    this.idleS = const Value.absent(),
    this.fuelL = const Value.absent(),
    this.counts = const Value.absent(),
    this.score = const Value.absent(),
    this.route = const Value.absent(),
  }) : vehicleId = Value(vehicleId),
       startAt = Value(startAt);
  static Insertable<Trip> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<DateTime>? startAt,
    Expression<DateTime>? endAt,
    Expression<double>? distanceKm,
    Expression<int>? durationS,
    Expression<double>? maxSpeed,
    Expression<double>? maxCoolant,
    Expression<int>? idleS,
    Expression<double>? fuelL,
    Expression<String>? counts,
    Expression<double>? score,
    Expression<String>? route,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (startAt != null) 'start_at': startAt,
      if (endAt != null) 'end_at': endAt,
      if (distanceKm != null) 'distance_km': distanceKm,
      if (durationS != null) 'duration_s': durationS,
      if (maxSpeed != null) 'max_speed': maxSpeed,
      if (maxCoolant != null) 'max_coolant': maxCoolant,
      if (idleS != null) 'idle_s': idleS,
      if (fuelL != null) 'fuel_l': fuelL,
      if (counts != null) 'counts': counts,
      if (score != null) 'score': score,
      if (route != null) 'route': route,
    });
  }

  TripsCompanion copyWith({
    Value<int>? id,
    Value<int>? vehicleId,
    Value<DateTime>? startAt,
    Value<DateTime?>? endAt,
    Value<double>? distanceKm,
    Value<int>? durationS,
    Value<double>? maxSpeed,
    Value<double?>? maxCoolant,
    Value<int>? idleS,
    Value<double>? fuelL,
    Value<String>? counts,
    Value<double?>? score,
    Value<String>? route,
  }) {
    return TripsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      distanceKm: distanceKm ?? this.distanceKm,
      durationS: durationS ?? this.durationS,
      maxSpeed: maxSpeed ?? this.maxSpeed,
      maxCoolant: maxCoolant ?? this.maxCoolant,
      idleS: idleS ?? this.idleS,
      fuelL: fuelL ?? this.fuelL,
      counts: counts ?? this.counts,
      score: score ?? this.score,
      route: route ?? this.route,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<DateTime>(startAt.value);
    }
    if (endAt.present) {
      map['end_at'] = Variable<DateTime>(endAt.value);
    }
    if (distanceKm.present) {
      map['distance_km'] = Variable<double>(distanceKm.value);
    }
    if (durationS.present) {
      map['duration_s'] = Variable<int>(durationS.value);
    }
    if (maxSpeed.present) {
      map['max_speed'] = Variable<double>(maxSpeed.value);
    }
    if (maxCoolant.present) {
      map['max_coolant'] = Variable<double>(maxCoolant.value);
    }
    if (idleS.present) {
      map['idle_s'] = Variable<int>(idleS.value);
    }
    if (fuelL.present) {
      map['fuel_l'] = Variable<double>(fuelL.value);
    }
    if (counts.present) {
      map['counts'] = Variable<String>(counts.value);
    }
    if (score.present) {
      map['score'] = Variable<double>(score.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('distanceKm: $distanceKm, ')
          ..write('durationS: $durationS, ')
          ..write('maxSpeed: $maxSpeed, ')
          ..write('maxCoolant: $maxCoolant, ')
          ..write('idleS: $idleS, ')
          ..write('fuelL: $fuelL, ')
          ..write('counts: $counts, ')
          ..write('score: $score, ')
          ..write('route: $route')
          ..write(')'))
        .toString();
  }
}

class $DtcReadingsTable extends DtcReadings with TableInfo<$DtcReadingsTable, DtcReading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DtcReadingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta('vehicleId');
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES vehicles (id)'),
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<int> kind = GeneratedColumn<int>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _milOnMeta = const VerificationMeta('milOn');
  @override
  late final GeneratedColumn<bool> milOn = GeneratedColumn<bool>(
    'mil_on',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("mil_on" IN (0, 1))'),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _freezeMeta = const VerificationMeta('freeze');
  @override
  late final GeneratedColumn<String> freeze = GeneratedColumn<String>(
    'freeze',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clearedAtMeta = const VerificationMeta('clearedAt');
  @override
  late final GeneratedColumn<DateTime> clearedAt = GeneratedColumn<DateTime>(
    'cleared_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, vehicleId, at, code, kind, milOn, freeze, clearedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dtc_readings';
  @override
  VerificationContext validateIntegrity(Insertable<DtcReading> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta, vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('code')) {
      context.handle(_codeMeta, code.isAcceptableOrUnknown(data['code']!, _codeMeta));
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(_kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('mil_on')) {
      context.handle(_milOnMeta, milOn.isAcceptableOrUnknown(data['mil_on']!, _milOnMeta));
    }
    if (data.containsKey('freeze')) {
      context.handle(_freezeMeta, freeze.isAcceptableOrUnknown(data['freeze']!, _freezeMeta));
    }
    if (data.containsKey('cleared_at')) {
      context.handle(_clearedAtMeta, clearedAt.isAcceptableOrUnknown(data['cleared_at']!, _clearedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DtcReading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DtcReading(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      code: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}code'])!,
      kind: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}kind'])!,
      milOn: attachedDatabase.typeMapping.read(DriftSqlType.bool, data['${effectivePrefix}mil_on'])!,
      freeze: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}freeze']),
      clearedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}cleared_at']),
    );
  }

  @override
  $DtcReadingsTable createAlias(String alias) {
    return $DtcReadingsTable(attachedDatabase, alias);
  }
}

class DtcReading extends DataClass implements Insertable<DtcReading> {
  final int id;
  final int vehicleId;
  final DateTime at;
  final String code;
  final int kind;
  final bool milOn;
  final String? freeze;
  final DateTime? clearedAt;
  const DtcReading({
    required this.id,
    required this.vehicleId,
    required this.at,
    required this.code,
    required this.kind,
    required this.milOn,
    this.freeze,
    this.clearedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    map['at'] = Variable<DateTime>(at);
    map['code'] = Variable<String>(code);
    map['kind'] = Variable<int>(kind);
    map['mil_on'] = Variable<bool>(milOn);
    if (!nullToAbsent || freeze != null) {
      map['freeze'] = Variable<String>(freeze);
    }
    if (!nullToAbsent || clearedAt != null) {
      map['cleared_at'] = Variable<DateTime>(clearedAt);
    }
    return map;
  }

  DtcReadingsCompanion toCompanion(bool nullToAbsent) {
    return DtcReadingsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      at: Value(at),
      code: Value(code),
      kind: Value(kind),
      milOn: Value(milOn),
      freeze: freeze == null && nullToAbsent ? const Value.absent() : Value(freeze),
      clearedAt: clearedAt == null && nullToAbsent ? const Value.absent() : Value(clearedAt),
    );
  }

  factory DtcReading.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DtcReading(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicleId']),
      at: serializer.fromJson<DateTime>(json['at']),
      code: serializer.fromJson<String>(json['code']),
      kind: serializer.fromJson<int>(json['kind']),
      milOn: serializer.fromJson<bool>(json['milOn']),
      freeze: serializer.fromJson<String?>(json['freeze']),
      clearedAt: serializer.fromJson<DateTime?>(json['clearedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicleId': serializer.toJson<int>(vehicleId),
      'at': serializer.toJson<DateTime>(at),
      'code': serializer.toJson<String>(code),
      'kind': serializer.toJson<int>(kind),
      'milOn': serializer.toJson<bool>(milOn),
      'freeze': serializer.toJson<String?>(freeze),
      'clearedAt': serializer.toJson<DateTime?>(clearedAt),
    };
  }

  DtcReading copyWith({
    int? id,
    int? vehicleId,
    DateTime? at,
    String? code,
    int? kind,
    bool? milOn,
    Value<String?> freeze = const Value.absent(),
    Value<DateTime?> clearedAt = const Value.absent(),
  }) => DtcReading(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    at: at ?? this.at,
    code: code ?? this.code,
    kind: kind ?? this.kind,
    milOn: milOn ?? this.milOn,
    freeze: freeze.present ? freeze.value : this.freeze,
    clearedAt: clearedAt.present ? clearedAt.value : this.clearedAt,
  );
  DtcReading copyWithCompanion(DtcReadingsCompanion data) {
    return DtcReading(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      at: data.at.present ? data.at.value : this.at,
      code: data.code.present ? data.code.value : this.code,
      kind: data.kind.present ? data.kind.value : this.kind,
      milOn: data.milOn.present ? data.milOn.value : this.milOn,
      freeze: data.freeze.present ? data.freeze.value : this.freeze,
      clearedAt: data.clearedAt.present ? data.clearedAt.value : this.clearedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DtcReading(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('at: $at, ')
          ..write('code: $code, ')
          ..write('kind: $kind, ')
          ..write('milOn: $milOn, ')
          ..write('freeze: $freeze, ')
          ..write('clearedAt: $clearedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vehicleId, at, code, kind, milOn, freeze, clearedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DtcReading &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.at == this.at &&
          other.code == this.code &&
          other.kind == this.kind &&
          other.milOn == this.milOn &&
          other.freeze == this.freeze &&
          other.clearedAt == this.clearedAt);
}

class DtcReadingsCompanion extends UpdateCompanion<DtcReading> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<DateTime> at;
  final Value<String> code;
  final Value<int> kind;
  final Value<bool> milOn;
  final Value<String?> freeze;
  final Value<DateTime?> clearedAt;
  const DtcReadingsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.at = const Value.absent(),
    this.code = const Value.absent(),
    this.kind = const Value.absent(),
    this.milOn = const Value.absent(),
    this.freeze = const Value.absent(),
    this.clearedAt = const Value.absent(),
  });
  DtcReadingsCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    required DateTime at,
    required String code,
    required int kind,
    this.milOn = const Value.absent(),
    this.freeze = const Value.absent(),
    this.clearedAt = const Value.absent(),
  }) : vehicleId = Value(vehicleId),
       at = Value(at),
       code = Value(code),
       kind = Value(kind);
  static Insertable<DtcReading> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<DateTime>? at,
    Expression<String>? code,
    Expression<int>? kind,
    Expression<bool>? milOn,
    Expression<String>? freeze,
    Expression<DateTime>? clearedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (at != null) 'at': at,
      if (code != null) 'code': code,
      if (kind != null) 'kind': kind,
      if (milOn != null) 'mil_on': milOn,
      if (freeze != null) 'freeze': freeze,
      if (clearedAt != null) 'cleared_at': clearedAt,
    });
  }

  DtcReadingsCompanion copyWith({
    Value<int>? id,
    Value<int>? vehicleId,
    Value<DateTime>? at,
    Value<String>? code,
    Value<int>? kind,
    Value<bool>? milOn,
    Value<String?>? freeze,
    Value<DateTime?>? clearedAt,
  }) {
    return DtcReadingsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      at: at ?? this.at,
      code: code ?? this.code,
      kind: kind ?? this.kind,
      milOn: milOn ?? this.milOn,
      freeze: freeze ?? this.freeze,
      clearedAt: clearedAt ?? this.clearedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (kind.present) {
      map['kind'] = Variable<int>(kind.value);
    }
    if (milOn.present) {
      map['mil_on'] = Variable<bool>(milOn.value);
    }
    if (freeze.present) {
      map['freeze'] = Variable<String>(freeze.value);
    }
    if (clearedAt.present) {
      map['cleared_at'] = Variable<DateTime>(clearedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DtcReadingsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('at: $at, ')
          ..write('code: $code, ')
          ..write('kind: $kind, ')
          ..write('milOn: $milOn, ')
          ..write('freeze: $freeze, ')
          ..write('clearedAt: $clearedAt')
          ..write(')'))
        .toString();
  }
}

class $AlertsTable extends Alerts with TableInfo<$AlertsTable, Alert> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AlertsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta('vehicleId');
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES vehicles (id)'),
  );
  static const VerificationMeta _ruleIdMeta = const VerificationMeta('ruleId');
  @override
  late final GeneratedColumn<String> ruleId = GeneratedColumn<String>(
    'rule_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _severityMeta = const VerificationMeta('severity');
  @override
  late final GeneratedColumn<int> severity = GeneratedColumn<int>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _openedAtMeta = const VerificationMeta('openedAt');
  @override
  late final GeneratedColumn<DateTime> openedAt = GeneratedColumn<DateTime>(
    'opened_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _closedAtMeta = const VerificationMeta('closedAt');
  @override
  late final GeneratedColumn<DateTime> closedAt = GeneratedColumn<DateTime>(
    'closed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('app'),
  );
  static const VerificationMeta _snapshotMeta = const VerificationMeta('snapshot');
  @override
  late final GeneratedColumn<String> snapshot = GeneratedColumn<String>(
    'snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _notifiedAtMeta = const VerificationMeta('notifiedAt');
  @override
  late final GeneratedColumn<DateTime> notifiedAt = GeneratedColumn<DateTime>(
    'notified_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    ruleId,
    severity,
    openedAt,
    closedAt,
    source,
    snapshot,
    notifiedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'alerts';
  @override
  VerificationContext validateIntegrity(Insertable<Alert> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta, vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('rule_id')) {
      context.handle(_ruleIdMeta, ruleId.isAcceptableOrUnknown(data['rule_id']!, _ruleIdMeta));
    } else if (isInserting) {
      context.missing(_ruleIdMeta);
    }
    if (data.containsKey('severity')) {
      context.handle(_severityMeta, severity.isAcceptableOrUnknown(data['severity']!, _severityMeta));
    } else if (isInserting) {
      context.missing(_severityMeta);
    }
    if (data.containsKey('opened_at')) {
      context.handle(_openedAtMeta, openedAt.isAcceptableOrUnknown(data['opened_at']!, _openedAtMeta));
    } else if (isInserting) {
      context.missing(_openedAtMeta);
    }
    if (data.containsKey('closed_at')) {
      context.handle(_closedAtMeta, closedAt.isAcceptableOrUnknown(data['closed_at']!, _closedAtMeta));
    }
    if (data.containsKey('source')) {
      context.handle(_sourceMeta, source.isAcceptableOrUnknown(data['source']!, _sourceMeta));
    }
    if (data.containsKey('snapshot')) {
      context.handle(_snapshotMeta, snapshot.isAcceptableOrUnknown(data['snapshot']!, _snapshotMeta));
    }
    if (data.containsKey('notified_at')) {
      context.handle(_notifiedAtMeta, notifiedAt.isAcceptableOrUnknown(data['notified_at']!, _notifiedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Alert map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Alert(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      ruleId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}rule_id'])!,
      severity: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}severity'])!,
      openedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}opened_at'])!,
      closedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}closed_at']),
      source: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}source'])!,
      snapshot: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}snapshot'])!,
      notifiedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}notified_at']),
    );
  }

  @override
  $AlertsTable createAlias(String alias) {
    return $AlertsTable(attachedDatabase, alias);
  }
}

class Alert extends DataClass implements Insertable<Alert> {
  final int id;
  final int vehicleId;
  final String ruleId;
  final int severity;
  final DateTime openedAt;
  final DateTime? closedAt;
  final String source;
  final String snapshot;
  final DateTime? notifiedAt;
  const Alert({
    required this.id,
    required this.vehicleId,
    required this.ruleId,
    required this.severity,
    required this.openedAt,
    this.closedAt,
    required this.source,
    required this.snapshot,
    this.notifiedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    map['rule_id'] = Variable<String>(ruleId);
    map['severity'] = Variable<int>(severity);
    map['opened_at'] = Variable<DateTime>(openedAt);
    if (!nullToAbsent || closedAt != null) {
      map['closed_at'] = Variable<DateTime>(closedAt);
    }
    map['source'] = Variable<String>(source);
    map['snapshot'] = Variable<String>(snapshot);
    if (!nullToAbsent || notifiedAt != null) {
      map['notified_at'] = Variable<DateTime>(notifiedAt);
    }
    return map;
  }

  AlertsCompanion toCompanion(bool nullToAbsent) {
    return AlertsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      ruleId: Value(ruleId),
      severity: Value(severity),
      openedAt: Value(openedAt),
      closedAt: closedAt == null && nullToAbsent ? const Value.absent() : Value(closedAt),
      source: Value(source),
      snapshot: Value(snapshot),
      notifiedAt: notifiedAt == null && nullToAbsent ? const Value.absent() : Value(notifiedAt),
    );
  }

  factory Alert.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Alert(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicleId']),
      ruleId: serializer.fromJson<String>(json['ruleId']),
      severity: serializer.fromJson<int>(json['severity']),
      openedAt: serializer.fromJson<DateTime>(json['openedAt']),
      closedAt: serializer.fromJson<DateTime?>(json['closedAt']),
      source: serializer.fromJson<String>(json['source']),
      snapshot: serializer.fromJson<String>(json['snapshot']),
      notifiedAt: serializer.fromJson<DateTime?>(json['notifiedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicleId': serializer.toJson<int>(vehicleId),
      'ruleId': serializer.toJson<String>(ruleId),
      'severity': serializer.toJson<int>(severity),
      'openedAt': serializer.toJson<DateTime>(openedAt),
      'closedAt': serializer.toJson<DateTime?>(closedAt),
      'source': serializer.toJson<String>(source),
      'snapshot': serializer.toJson<String>(snapshot),
      'notifiedAt': serializer.toJson<DateTime?>(notifiedAt),
    };
  }

  Alert copyWith({
    int? id,
    int? vehicleId,
    String? ruleId,
    int? severity,
    DateTime? openedAt,
    Value<DateTime?> closedAt = const Value.absent(),
    String? source,
    String? snapshot,
    Value<DateTime?> notifiedAt = const Value.absent(),
  }) => Alert(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    ruleId: ruleId ?? this.ruleId,
    severity: severity ?? this.severity,
    openedAt: openedAt ?? this.openedAt,
    closedAt: closedAt.present ? closedAt.value : this.closedAt,
    source: source ?? this.source,
    snapshot: snapshot ?? this.snapshot,
    notifiedAt: notifiedAt.present ? notifiedAt.value : this.notifiedAt,
  );
  Alert copyWithCompanion(AlertsCompanion data) {
    return Alert(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      ruleId: data.ruleId.present ? data.ruleId.value : this.ruleId,
      severity: data.severity.present ? data.severity.value : this.severity,
      openedAt: data.openedAt.present ? data.openedAt.value : this.openedAt,
      closedAt: data.closedAt.present ? data.closedAt.value : this.closedAt,
      source: data.source.present ? data.source.value : this.source,
      snapshot: data.snapshot.present ? data.snapshot.value : this.snapshot,
      notifiedAt: data.notifiedAt.present ? data.notifiedAt.value : this.notifiedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Alert(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('ruleId: $ruleId, ')
          ..write('severity: $severity, ')
          ..write('openedAt: $openedAt, ')
          ..write('closedAt: $closedAt, ')
          ..write('source: $source, ')
          ..write('snapshot: $snapshot, ')
          ..write('notifiedAt: $notifiedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vehicleId, ruleId, severity, openedAt, closedAt, source, snapshot, notifiedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Alert &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.ruleId == this.ruleId &&
          other.severity == this.severity &&
          other.openedAt == this.openedAt &&
          other.closedAt == this.closedAt &&
          other.source == this.source &&
          other.snapshot == this.snapshot &&
          other.notifiedAt == this.notifiedAt);
}

class AlertsCompanion extends UpdateCompanion<Alert> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<String> ruleId;
  final Value<int> severity;
  final Value<DateTime> openedAt;
  final Value<DateTime?> closedAt;
  final Value<String> source;
  final Value<String> snapshot;
  final Value<DateTime?> notifiedAt;
  const AlertsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.ruleId = const Value.absent(),
    this.severity = const Value.absent(),
    this.openedAt = const Value.absent(),
    this.closedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.snapshot = const Value.absent(),
    this.notifiedAt = const Value.absent(),
  });
  AlertsCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    required String ruleId,
    required int severity,
    required DateTime openedAt,
    this.closedAt = const Value.absent(),
    this.source = const Value.absent(),
    this.snapshot = const Value.absent(),
    this.notifiedAt = const Value.absent(),
  }) : vehicleId = Value(vehicleId),
       ruleId = Value(ruleId),
       severity = Value(severity),
       openedAt = Value(openedAt);
  static Insertable<Alert> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<String>? ruleId,
    Expression<int>? severity,
    Expression<DateTime>? openedAt,
    Expression<DateTime>? closedAt,
    Expression<String>? source,
    Expression<String>? snapshot,
    Expression<DateTime>? notifiedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (ruleId != null) 'rule_id': ruleId,
      if (severity != null) 'severity': severity,
      if (openedAt != null) 'opened_at': openedAt,
      if (closedAt != null) 'closed_at': closedAt,
      if (source != null) 'source': source,
      if (snapshot != null) 'snapshot': snapshot,
      if (notifiedAt != null) 'notified_at': notifiedAt,
    });
  }

  AlertsCompanion copyWith({
    Value<int>? id,
    Value<int>? vehicleId,
    Value<String>? ruleId,
    Value<int>? severity,
    Value<DateTime>? openedAt,
    Value<DateTime?>? closedAt,
    Value<String>? source,
    Value<String>? snapshot,
    Value<DateTime?>? notifiedAt,
  }) {
    return AlertsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      ruleId: ruleId ?? this.ruleId,
      severity: severity ?? this.severity,
      openedAt: openedAt ?? this.openedAt,
      closedAt: closedAt ?? this.closedAt,
      source: source ?? this.source,
      snapshot: snapshot ?? this.snapshot,
      notifiedAt: notifiedAt ?? this.notifiedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (ruleId.present) {
      map['rule_id'] = Variable<String>(ruleId.value);
    }
    if (severity.present) {
      map['severity'] = Variable<int>(severity.value);
    }
    if (openedAt.present) {
      map['opened_at'] = Variable<DateTime>(openedAt.value);
    }
    if (closedAt.present) {
      map['closed_at'] = Variable<DateTime>(closedAt.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (snapshot.present) {
      map['snapshot'] = Variable<String>(snapshot.value);
    }
    if (notifiedAt.present) {
      map['notified_at'] = Variable<DateTime>(notifiedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AlertsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('ruleId: $ruleId, ')
          ..write('severity: $severity, ')
          ..write('openedAt: $openedAt, ')
          ..write('closedAt: $closedAt, ')
          ..write('source: $source, ')
          ..write('snapshot: $snapshot, ')
          ..write('notifiedAt: $notifiedAt')
          ..write(')'))
        .toString();
  }
}

class $MaintenanceTasksTable extends MaintenanceTasks with TableInfo<$MaintenanceTasksTable, MaintenanceTask> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MaintenanceTasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta('vehicleId');
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES vehicles (id)'),
  );
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customNameMeta = const VerificationMeta('customName');
  @override
  late final GeneratedColumn<String> customName = GeneratedColumn<String>(
    'custom_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intervalKmMeta = const VerificationMeta('intervalKm');
  @override
  late final GeneratedColumn<int> intervalKm = GeneratedColumn<int>(
    'interval_km',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intervalMonthsMeta = const VerificationMeta('intervalMonths');
  @override
  late final GeneratedColumn<int> intervalMonths = GeneratedColumn<int>(
    'interval_months',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastDoneKmMeta = const VerificationMeta('lastDoneKm');
  @override
  late final GeneratedColumn<double> lastDoneKm = GeneratedColumn<double>(
    'last_done_km',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastDoneAtMeta = const VerificationMeta('lastDoneAt');
  @override
  late final GeneratedColumn<DateTime> lastDoneAt = GeneratedColumn<DateTime>(
    'last_done_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    vehicleId,
    key,
    customName,
    intervalKm,
    intervalMonths,
    lastDoneKm,
    lastDoneAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'maintenance_tasks';
  @override
  VerificationContext validateIntegrity(Insertable<MaintenanceTask> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta, vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('key')) {
      context.handle(_keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('custom_name')) {
      context.handle(_customNameMeta, customName.isAcceptableOrUnknown(data['custom_name']!, _customNameMeta));
    }
    if (data.containsKey('interval_km')) {
      context.handle(_intervalKmMeta, intervalKm.isAcceptableOrUnknown(data['interval_km']!, _intervalKmMeta));
    }
    if (data.containsKey('interval_months')) {
      context.handle(
        _intervalMonthsMeta,
        intervalMonths.isAcceptableOrUnknown(data['interval_months']!, _intervalMonthsMeta),
      );
    }
    if (data.containsKey('last_done_km')) {
      context.handle(_lastDoneKmMeta, lastDoneKm.isAcceptableOrUnknown(data['last_done_km']!, _lastDoneKmMeta));
    }
    if (data.containsKey('last_done_at')) {
      context.handle(_lastDoneAtMeta, lastDoneAt.isAcceptableOrUnknown(data['last_done_at']!, _lastDoneAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MaintenanceTask map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MaintenanceTask(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      key: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      customName: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}custom_name']),
      intervalKm: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}interval_km']),
      intervalMonths: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}interval_months']),
      lastDoneKm: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}last_done_km']),
      lastDoneAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}last_done_at']),
    );
  }

  @override
  $MaintenanceTasksTable createAlias(String alias) {
    return $MaintenanceTasksTable(attachedDatabase, alias);
  }
}

class MaintenanceTask extends DataClass implements Insertable<MaintenanceTask> {
  final int id;
  final int vehicleId;
  final String key;
  final String? customName;
  final int? intervalKm;
  final int? intervalMonths;
  final double? lastDoneKm;
  final DateTime? lastDoneAt;
  const MaintenanceTask({
    required this.id,
    required this.vehicleId,
    required this.key,
    this.customName,
    this.intervalKm,
    this.intervalMonths,
    this.lastDoneKm,
    this.lastDoneAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    map['key'] = Variable<String>(key);
    if (!nullToAbsent || customName != null) {
      map['custom_name'] = Variable<String>(customName);
    }
    if (!nullToAbsent || intervalKm != null) {
      map['interval_km'] = Variable<int>(intervalKm);
    }
    if (!nullToAbsent || intervalMonths != null) {
      map['interval_months'] = Variable<int>(intervalMonths);
    }
    if (!nullToAbsent || lastDoneKm != null) {
      map['last_done_km'] = Variable<double>(lastDoneKm);
    }
    if (!nullToAbsent || lastDoneAt != null) {
      map['last_done_at'] = Variable<DateTime>(lastDoneAt);
    }
    return map;
  }

  MaintenanceTasksCompanion toCompanion(bool nullToAbsent) {
    return MaintenanceTasksCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      key: Value(key),
      customName: customName == null && nullToAbsent ? const Value.absent() : Value(customName),
      intervalKm: intervalKm == null && nullToAbsent ? const Value.absent() : Value(intervalKm),
      intervalMonths: intervalMonths == null && nullToAbsent ? const Value.absent() : Value(intervalMonths),
      lastDoneKm: lastDoneKm == null && nullToAbsent ? const Value.absent() : Value(lastDoneKm),
      lastDoneAt: lastDoneAt == null && nullToAbsent ? const Value.absent() : Value(lastDoneAt),
    );
  }

  factory MaintenanceTask.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MaintenanceTask(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicleId']),
      key: serializer.fromJson<String>(json['key']),
      customName: serializer.fromJson<String?>(json['customName']),
      intervalKm: serializer.fromJson<int?>(json['intervalKm']),
      intervalMonths: serializer.fromJson<int?>(json['intervalMonths']),
      lastDoneKm: serializer.fromJson<double?>(json['lastDoneKm']),
      lastDoneAt: serializer.fromJson<DateTime?>(json['lastDoneAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicleId': serializer.toJson<int>(vehicleId),
      'key': serializer.toJson<String>(key),
      'customName': serializer.toJson<String?>(customName),
      'intervalKm': serializer.toJson<int?>(intervalKm),
      'intervalMonths': serializer.toJson<int?>(intervalMonths),
      'lastDoneKm': serializer.toJson<double?>(lastDoneKm),
      'lastDoneAt': serializer.toJson<DateTime?>(lastDoneAt),
    };
  }

  MaintenanceTask copyWith({
    int? id,
    int? vehicleId,
    String? key,
    Value<String?> customName = const Value.absent(),
    Value<int?> intervalKm = const Value.absent(),
    Value<int?> intervalMonths = const Value.absent(),
    Value<double?> lastDoneKm = const Value.absent(),
    Value<DateTime?> lastDoneAt = const Value.absent(),
  }) => MaintenanceTask(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    key: key ?? this.key,
    customName: customName.present ? customName.value : this.customName,
    intervalKm: intervalKm.present ? intervalKm.value : this.intervalKm,
    intervalMonths: intervalMonths.present ? intervalMonths.value : this.intervalMonths,
    lastDoneKm: lastDoneKm.present ? lastDoneKm.value : this.lastDoneKm,
    lastDoneAt: lastDoneAt.present ? lastDoneAt.value : this.lastDoneAt,
  );
  MaintenanceTask copyWithCompanion(MaintenanceTasksCompanion data) {
    return MaintenanceTask(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      key: data.key.present ? data.key.value : this.key,
      customName: data.customName.present ? data.customName.value : this.customName,
      intervalKm: data.intervalKm.present ? data.intervalKm.value : this.intervalKm,
      intervalMonths: data.intervalMonths.present ? data.intervalMonths.value : this.intervalMonths,
      lastDoneKm: data.lastDoneKm.present ? data.lastDoneKm.value : this.lastDoneKm,
      lastDoneAt: data.lastDoneAt.present ? data.lastDoneAt.value : this.lastDoneAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceTask(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('key: $key, ')
          ..write('customName: $customName, ')
          ..write('intervalKm: $intervalKm, ')
          ..write('intervalMonths: $intervalMonths, ')
          ..write('lastDoneKm: $lastDoneKm, ')
          ..write('lastDoneAt: $lastDoneAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vehicleId, key, customName, intervalKm, intervalMonths, lastDoneKm, lastDoneAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MaintenanceTask &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.key == this.key &&
          other.customName == this.customName &&
          other.intervalKm == this.intervalKm &&
          other.intervalMonths == this.intervalMonths &&
          other.lastDoneKm == this.lastDoneKm &&
          other.lastDoneAt == this.lastDoneAt);
}

class MaintenanceTasksCompanion extends UpdateCompanion<MaintenanceTask> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<String> key;
  final Value<String?> customName;
  final Value<int?> intervalKm;
  final Value<int?> intervalMonths;
  final Value<double?> lastDoneKm;
  final Value<DateTime?> lastDoneAt;
  const MaintenanceTasksCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.key = const Value.absent(),
    this.customName = const Value.absent(),
    this.intervalKm = const Value.absent(),
    this.intervalMonths = const Value.absent(),
    this.lastDoneKm = const Value.absent(),
    this.lastDoneAt = const Value.absent(),
  });
  MaintenanceTasksCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    required String key,
    this.customName = const Value.absent(),
    this.intervalKm = const Value.absent(),
    this.intervalMonths = const Value.absent(),
    this.lastDoneKm = const Value.absent(),
    this.lastDoneAt = const Value.absent(),
  }) : vehicleId = Value(vehicleId),
       key = Value(key);
  static Insertable<MaintenanceTask> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<String>? key,
    Expression<String>? customName,
    Expression<int>? intervalKm,
    Expression<int>? intervalMonths,
    Expression<double>? lastDoneKm,
    Expression<DateTime>? lastDoneAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (key != null) 'key': key,
      if (customName != null) 'custom_name': customName,
      if (intervalKm != null) 'interval_km': intervalKm,
      if (intervalMonths != null) 'interval_months': intervalMonths,
      if (lastDoneKm != null) 'last_done_km': lastDoneKm,
      if (lastDoneAt != null) 'last_done_at': lastDoneAt,
    });
  }

  MaintenanceTasksCompanion copyWith({
    Value<int>? id,
    Value<int>? vehicleId,
    Value<String>? key,
    Value<String?>? customName,
    Value<int?>? intervalKm,
    Value<int?>? intervalMonths,
    Value<double?>? lastDoneKm,
    Value<DateTime?>? lastDoneAt,
  }) {
    return MaintenanceTasksCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      key: key ?? this.key,
      customName: customName ?? this.customName,
      intervalKm: intervalKm ?? this.intervalKm,
      intervalMonths: intervalMonths ?? this.intervalMonths,
      lastDoneKm: lastDoneKm ?? this.lastDoneKm,
      lastDoneAt: lastDoneAt ?? this.lastDoneAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (customName.present) {
      map['custom_name'] = Variable<String>(customName.value);
    }
    if (intervalKm.present) {
      map['interval_km'] = Variable<int>(intervalKm.value);
    }
    if (intervalMonths.present) {
      map['interval_months'] = Variable<int>(intervalMonths.value);
    }
    if (lastDoneKm.present) {
      map['last_done_km'] = Variable<double>(lastDoneKm.value);
    }
    if (lastDoneAt.present) {
      map['last_done_at'] = Variable<DateTime>(lastDoneAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MaintenanceTasksCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('key: $key, ')
          ..write('customName: $customName, ')
          ..write('intervalKm: $intervalKm, ')
          ..write('intervalMonths: $intervalMonths, ')
          ..write('lastDoneKm: $lastDoneKm, ')
          ..write('lastDoneAt: $lastDoneAt')
          ..write(')'))
        .toString();
  }
}

class $ServiceRecordsTable extends ServiceRecords with TableInfo<$ServiceRecordsTable, ServiceRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServiceRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta('vehicleId');
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES vehicles (id)'),
  );
  static const VerificationMeta _taskKeyMeta = const VerificationMeta('taskKey');
  @override
  late final GeneratedColumn<String> taskKey = GeneratedColumn<String>(
    'task_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerKmMeta = const VerificationMeta('odometerKm');
  @override
  late final GeneratedColumn<double> odometerKm = GeneratedColumn<double>(
    'odometer_km',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  @override
  late final GeneratedColumn<double> cost = GeneratedColumn<double>(
    'cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [id, vehicleId, taskKey, at, odometerKm, cost, notes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'service_records';
  @override
  VerificationContext validateIntegrity(Insertable<ServiceRecord> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta, vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('task_key')) {
      context.handle(_taskKeyMeta, taskKey.isAcceptableOrUnknown(data['task_key']!, _taskKeyMeta));
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('odometer_km')) {
      context.handle(_odometerKmMeta, odometerKm.isAcceptableOrUnknown(data['odometer_km']!, _odometerKmMeta));
    } else if (isInserting) {
      context.missing(_odometerKmMeta);
    }
    if (data.containsKey('cost')) {
      context.handle(_costMeta, cost.isAcceptableOrUnknown(data['cost']!, _costMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(_notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServiceRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServiceRecord(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      taskKey: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}task_key']),
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      odometerKm: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}odometer_km'])!,
      cost: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}cost'])!,
      notes: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}notes'])!,
    );
  }

  @override
  $ServiceRecordsTable createAlias(String alias) {
    return $ServiceRecordsTable(attachedDatabase, alias);
  }
}

class ServiceRecord extends DataClass implements Insertable<ServiceRecord> {
  final int id;
  final int vehicleId;
  final String? taskKey;
  final DateTime at;
  final double odometerKm;
  final double cost;
  final String notes;
  const ServiceRecord({
    required this.id,
    required this.vehicleId,
    this.taskKey,
    required this.at,
    required this.odometerKm,
    required this.cost,
    required this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    if (!nullToAbsent || taskKey != null) {
      map['task_key'] = Variable<String>(taskKey);
    }
    map['at'] = Variable<DateTime>(at);
    map['odometer_km'] = Variable<double>(odometerKm);
    map['cost'] = Variable<double>(cost);
    map['notes'] = Variable<String>(notes);
    return map;
  }

  ServiceRecordsCompanion toCompanion(bool nullToAbsent) {
    return ServiceRecordsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      taskKey: taskKey == null && nullToAbsent ? const Value.absent() : Value(taskKey),
      at: Value(at),
      odometerKm: Value(odometerKm),
      cost: Value(cost),
      notes: Value(notes),
    );
  }

  factory ServiceRecord.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServiceRecord(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicleId']),
      taskKey: serializer.fromJson<String?>(json['taskKey']),
      at: serializer.fromJson<DateTime>(json['at']),
      odometerKm: serializer.fromJson<double>(json['odometerKm']),
      cost: serializer.fromJson<double>(json['cost']),
      notes: serializer.fromJson<String>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicleId': serializer.toJson<int>(vehicleId),
      'taskKey': serializer.toJson<String?>(taskKey),
      'at': serializer.toJson<DateTime>(at),
      'odometerKm': serializer.toJson<double>(odometerKm),
      'cost': serializer.toJson<double>(cost),
      'notes': serializer.toJson<String>(notes),
    };
  }

  ServiceRecord copyWith({
    int? id,
    int? vehicleId,
    Value<String?> taskKey = const Value.absent(),
    DateTime? at,
    double? odometerKm,
    double? cost,
    String? notes,
  }) => ServiceRecord(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    taskKey: taskKey.present ? taskKey.value : this.taskKey,
    at: at ?? this.at,
    odometerKm: odometerKm ?? this.odometerKm,
    cost: cost ?? this.cost,
    notes: notes ?? this.notes,
  );
  ServiceRecord copyWithCompanion(ServiceRecordsCompanion data) {
    return ServiceRecord(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      taskKey: data.taskKey.present ? data.taskKey.value : this.taskKey,
      at: data.at.present ? data.at.value : this.at,
      odometerKm: data.odometerKm.present ? data.odometerKm.value : this.odometerKm,
      cost: data.cost.present ? data.cost.value : this.cost,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServiceRecord(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('taskKey: $taskKey, ')
          ..write('at: $at, ')
          ..write('odometerKm: $odometerKm, ')
          ..write('cost: $cost, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vehicleId, taskKey, at, odometerKm, cost, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServiceRecord &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.taskKey == this.taskKey &&
          other.at == this.at &&
          other.odometerKm == this.odometerKm &&
          other.cost == this.cost &&
          other.notes == this.notes);
}

class ServiceRecordsCompanion extends UpdateCompanion<ServiceRecord> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<String?> taskKey;
  final Value<DateTime> at;
  final Value<double> odometerKm;
  final Value<double> cost;
  final Value<String> notes;
  const ServiceRecordsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.taskKey = const Value.absent(),
    this.at = const Value.absent(),
    this.odometerKm = const Value.absent(),
    this.cost = const Value.absent(),
    this.notes = const Value.absent(),
  });
  ServiceRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    this.taskKey = const Value.absent(),
    required DateTime at,
    required double odometerKm,
    this.cost = const Value.absent(),
    this.notes = const Value.absent(),
  }) : vehicleId = Value(vehicleId),
       at = Value(at),
       odometerKm = Value(odometerKm);
  static Insertable<ServiceRecord> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<String>? taskKey,
    Expression<DateTime>? at,
    Expression<double>? odometerKm,
    Expression<double>? cost,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (taskKey != null) 'task_key': taskKey,
      if (at != null) 'at': at,
      if (odometerKm != null) 'odometer_km': odometerKm,
      if (cost != null) 'cost': cost,
      if (notes != null) 'notes': notes,
    });
  }

  ServiceRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? vehicleId,
    Value<String?>? taskKey,
    Value<DateTime>? at,
    Value<double>? odometerKm,
    Value<double>? cost,
    Value<String>? notes,
  }) {
    return ServiceRecordsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      taskKey: taskKey ?? this.taskKey,
      at: at ?? this.at,
      odometerKm: odometerKm ?? this.odometerKm,
      cost: cost ?? this.cost,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (taskKey.present) {
      map['task_key'] = Variable<String>(taskKey.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (odometerKm.present) {
      map['odometer_km'] = Variable<double>(odometerKm.value);
    }
    if (cost.present) {
      map['cost'] = Variable<double>(cost.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServiceRecordsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('taskKey: $taskKey, ')
          ..write('at: $at, ')
          ..write('odometerKm: $odometerKm, ')
          ..write('cost: $cost, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $FuelLogsTable extends FuelLogs with TableInfo<$FuelLogsTable, FuelLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FuelLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta('vehicleId');
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES vehicles (id)'),
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _odometerKmMeta = const VerificationMeta('odometerKm');
  @override
  late final GeneratedColumn<double> odometerKm = GeneratedColumn<double>(
    'odometer_km',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _litersMeta = const VerificationMeta('liters');
  @override
  late final GeneratedColumn<double> liters = GeneratedColumn<double>(
    'liters',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalCostMeta = const VerificationMeta('totalCost');
  @override
  late final GeneratedColumn<double> totalCost = GeneratedColumn<double>(
    'total_cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullTankMeta = const VerificationMeta('fullTank');
  @override
  late final GeneratedColumn<bool> fullTank = GeneratedColumn<bool>(
    'full_tank',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("full_tank" IN (0, 1))'),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _estimatedLMeta = const VerificationMeta('estimatedL');
  @override
  late final GeneratedColumn<double> estimatedL = GeneratedColumn<double>(
    'estimated_l',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, vehicleId, at, odometerKm, liters, totalCost, fullTank, estimatedL];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fuel_logs';
  @override
  VerificationContext validateIntegrity(Insertable<FuelLog> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta, vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('odometer_km')) {
      context.handle(_odometerKmMeta, odometerKm.isAcceptableOrUnknown(data['odometer_km']!, _odometerKmMeta));
    } else if (isInserting) {
      context.missing(_odometerKmMeta);
    }
    if (data.containsKey('liters')) {
      context.handle(_litersMeta, liters.isAcceptableOrUnknown(data['liters']!, _litersMeta));
    } else if (isInserting) {
      context.missing(_litersMeta);
    }
    if (data.containsKey('total_cost')) {
      context.handle(_totalCostMeta, totalCost.isAcceptableOrUnknown(data['total_cost']!, _totalCostMeta));
    } else if (isInserting) {
      context.missing(_totalCostMeta);
    }
    if (data.containsKey('full_tank')) {
      context.handle(_fullTankMeta, fullTank.isAcceptableOrUnknown(data['full_tank']!, _fullTankMeta));
    }
    if (data.containsKey('estimated_l')) {
      context.handle(_estimatedLMeta, estimatedL.isAcceptableOrUnknown(data['estimated_l']!, _estimatedLMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FuelLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FuelLog(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      odometerKm: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}odometer_km'])!,
      liters: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}liters'])!,
      totalCost: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}total_cost'])!,
      fullTank: attachedDatabase.typeMapping.read(DriftSqlType.bool, data['${effectivePrefix}full_tank'])!,
      estimatedL: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}estimated_l']),
    );
  }

  @override
  $FuelLogsTable createAlias(String alias) {
    return $FuelLogsTable(attachedDatabase, alias);
  }
}

class FuelLog extends DataClass implements Insertable<FuelLog> {
  final int id;
  final int vehicleId;
  final DateTime at;
  final double odometerKm;
  final double liters;
  final double totalCost;
  final bool fullTank;

  /// Litros estimados por MAF desde el lleno anterior (para calibrar k).
  final double? estimatedL;
  const FuelLog({
    required this.id,
    required this.vehicleId,
    required this.at,
    required this.odometerKm,
    required this.liters,
    required this.totalCost,
    required this.fullTank,
    this.estimatedL,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    map['at'] = Variable<DateTime>(at);
    map['odometer_km'] = Variable<double>(odometerKm);
    map['liters'] = Variable<double>(liters);
    map['total_cost'] = Variable<double>(totalCost);
    map['full_tank'] = Variable<bool>(fullTank);
    if (!nullToAbsent || estimatedL != null) {
      map['estimated_l'] = Variable<double>(estimatedL);
    }
    return map;
  }

  FuelLogsCompanion toCompanion(bool nullToAbsent) {
    return FuelLogsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      at: Value(at),
      odometerKm: Value(odometerKm),
      liters: Value(liters),
      totalCost: Value(totalCost),
      fullTank: Value(fullTank),
      estimatedL: estimatedL == null && nullToAbsent ? const Value.absent() : Value(estimatedL),
    );
  }

  factory FuelLog.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FuelLog(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicleId']),
      at: serializer.fromJson<DateTime>(json['at']),
      odometerKm: serializer.fromJson<double>(json['odometerKm']),
      liters: serializer.fromJson<double>(json['liters']),
      totalCost: serializer.fromJson<double>(json['totalCost']),
      fullTank: serializer.fromJson<bool>(json['fullTank']),
      estimatedL: serializer.fromJson<double?>(json['estimatedL']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicleId': serializer.toJson<int>(vehicleId),
      'at': serializer.toJson<DateTime>(at),
      'odometerKm': serializer.toJson<double>(odometerKm),
      'liters': serializer.toJson<double>(liters),
      'totalCost': serializer.toJson<double>(totalCost),
      'fullTank': serializer.toJson<bool>(fullTank),
      'estimatedL': serializer.toJson<double?>(estimatedL),
    };
  }

  FuelLog copyWith({
    int? id,
    int? vehicleId,
    DateTime? at,
    double? odometerKm,
    double? liters,
    double? totalCost,
    bool? fullTank,
    Value<double?> estimatedL = const Value.absent(),
  }) => FuelLog(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    at: at ?? this.at,
    odometerKm: odometerKm ?? this.odometerKm,
    liters: liters ?? this.liters,
    totalCost: totalCost ?? this.totalCost,
    fullTank: fullTank ?? this.fullTank,
    estimatedL: estimatedL.present ? estimatedL.value : this.estimatedL,
  );
  FuelLog copyWithCompanion(FuelLogsCompanion data) {
    return FuelLog(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      at: data.at.present ? data.at.value : this.at,
      odometerKm: data.odometerKm.present ? data.odometerKm.value : this.odometerKm,
      liters: data.liters.present ? data.liters.value : this.liters,
      totalCost: data.totalCost.present ? data.totalCost.value : this.totalCost,
      fullTank: data.fullTank.present ? data.fullTank.value : this.fullTank,
      estimatedL: data.estimatedL.present ? data.estimatedL.value : this.estimatedL,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FuelLog(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('at: $at, ')
          ..write('odometerKm: $odometerKm, ')
          ..write('liters: $liters, ')
          ..write('totalCost: $totalCost, ')
          ..write('fullTank: $fullTank, ')
          ..write('estimatedL: $estimatedL')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vehicleId, at, odometerKm, liters, totalCost, fullTank, estimatedL);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FuelLog &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.at == this.at &&
          other.odometerKm == this.odometerKm &&
          other.liters == this.liters &&
          other.totalCost == this.totalCost &&
          other.fullTank == this.fullTank &&
          other.estimatedL == this.estimatedL);
}

class FuelLogsCompanion extends UpdateCompanion<FuelLog> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<DateTime> at;
  final Value<double> odometerKm;
  final Value<double> liters;
  final Value<double> totalCost;
  final Value<bool> fullTank;
  final Value<double?> estimatedL;
  const FuelLogsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.at = const Value.absent(),
    this.odometerKm = const Value.absent(),
    this.liters = const Value.absent(),
    this.totalCost = const Value.absent(),
    this.fullTank = const Value.absent(),
    this.estimatedL = const Value.absent(),
  });
  FuelLogsCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    required DateTime at,
    required double odometerKm,
    required double liters,
    required double totalCost,
    this.fullTank = const Value.absent(),
    this.estimatedL = const Value.absent(),
  }) : vehicleId = Value(vehicleId),
       at = Value(at),
       odometerKm = Value(odometerKm),
       liters = Value(liters),
       totalCost = Value(totalCost);
  static Insertable<FuelLog> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<DateTime>? at,
    Expression<double>? odometerKm,
    Expression<double>? liters,
    Expression<double>? totalCost,
    Expression<bool>? fullTank,
    Expression<double>? estimatedL,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (at != null) 'at': at,
      if (odometerKm != null) 'odometer_km': odometerKm,
      if (liters != null) 'liters': liters,
      if (totalCost != null) 'total_cost': totalCost,
      if (fullTank != null) 'full_tank': fullTank,
      if (estimatedL != null) 'estimated_l': estimatedL,
    });
  }

  FuelLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? vehicleId,
    Value<DateTime>? at,
    Value<double>? odometerKm,
    Value<double>? liters,
    Value<double>? totalCost,
    Value<bool>? fullTank,
    Value<double?>? estimatedL,
  }) {
    return FuelLogsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      at: at ?? this.at,
      odometerKm: odometerKm ?? this.odometerKm,
      liters: liters ?? this.liters,
      totalCost: totalCost ?? this.totalCost,
      fullTank: fullTank ?? this.fullTank,
      estimatedL: estimatedL ?? this.estimatedL,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (odometerKm.present) {
      map['odometer_km'] = Variable<double>(odometerKm.value);
    }
    if (liters.present) {
      map['liters'] = Variable<double>(liters.value);
    }
    if (totalCost.present) {
      map['total_cost'] = Variable<double>(totalCost.value);
    }
    if (fullTank.present) {
      map['full_tank'] = Variable<bool>(fullTank.value);
    }
    if (estimatedL.present) {
      map['estimated_l'] = Variable<double>(estimatedL.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FuelLogsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('at: $at, ')
          ..write('odometerKm: $odometerKm, ')
          ..write('liters: $liters, ')
          ..write('totalCost: $totalCost, ')
          ..write('fullTank: $fullTank, ')
          ..write('estimatedL: $estimatedL')
          ..write(')'))
        .toString();
  }
}

class $EngineStartsTable extends EngineStarts with TableInfo<$EngineStartsTable, EngineStart> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EngineStartsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _vehicleIdMeta = const VerificationMeta('vehicleId');
  @override
  late final GeneratedColumn<int> vehicleId = GeneratedColumn<int>(
    'vehicle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES vehicles (id)'),
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _crankVMeta = const VerificationMeta('crankV');
  @override
  late final GeneratedColumn<double> crankV = GeneratedColumn<double>(
    'crank_v',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restVMeta = const VerificationMeta('restV');
  @override
  late final GeneratedColumn<double> restV = GeneratedColumn<double>(
    'rest_v',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _offSMeta = const VerificationMeta('offS');
  @override
  late final GeneratedColumn<int> offS = GeneratedColumn<int>(
    'off_s',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, vehicleId, at, crankV, restV, offS];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'engine_starts';
  @override
  VerificationContext validateIntegrity(Insertable<EngineStart> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('vehicle_id')) {
      context.handle(_vehicleIdMeta, vehicleId.isAcceptableOrUnknown(data['vehicle_id']!, _vehicleIdMeta));
    } else if (isInserting) {
      context.missing(_vehicleIdMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    if (data.containsKey('crank_v')) {
      context.handle(_crankVMeta, crankV.isAcceptableOrUnknown(data['crank_v']!, _crankVMeta));
    }
    if (data.containsKey('rest_v')) {
      context.handle(_restVMeta, restV.isAcceptableOrUnknown(data['rest_v']!, _restVMeta));
    }
    if (data.containsKey('off_s')) {
      context.handle(_offSMeta, offS.isAcceptableOrUnknown(data['off_s']!, _offSMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EngineStart map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EngineStart(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      vehicleId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}vehicle_id'])!,
      at: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}at'])!,
      crankV: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}crank_v']),
      restV: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}rest_v']),
      offS: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}off_s']),
    );
  }

  @override
  $EngineStartsTable createAlias(String alias) {
    return $EngineStartsTable(attachedDatabase, alias);
  }
}

class EngineStart extends DataClass implements Insertable<EngineStart> {
  final int id;
  final int vehicleId;
  final DateTime at;
  final double? crankV;
  final double? restV;
  final int? offS;
  const EngineStart({required this.id, required this.vehicleId, required this.at, this.crankV, this.restV, this.offS});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['vehicle_id'] = Variable<int>(vehicleId);
    map['at'] = Variable<DateTime>(at);
    if (!nullToAbsent || crankV != null) {
      map['crank_v'] = Variable<double>(crankV);
    }
    if (!nullToAbsent || restV != null) {
      map['rest_v'] = Variable<double>(restV);
    }
    if (!nullToAbsent || offS != null) {
      map['off_s'] = Variable<int>(offS);
    }
    return map;
  }

  EngineStartsCompanion toCompanion(bool nullToAbsent) {
    return EngineStartsCompanion(
      id: Value(id),
      vehicleId: Value(vehicleId),
      at: Value(at),
      crankV: crankV == null && nullToAbsent ? const Value.absent() : Value(crankV),
      restV: restV == null && nullToAbsent ? const Value.absent() : Value(restV),
      offS: offS == null && nullToAbsent ? const Value.absent() : Value(offS),
    );
  }

  factory EngineStart.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EngineStart(
      id: serializer.fromJson<int>(json['id']),
      vehicleId: serializer.fromJson<int>(json['vehicleId']),
      at: serializer.fromJson<DateTime>(json['at']),
      crankV: serializer.fromJson<double?>(json['crankV']),
      restV: serializer.fromJson<double?>(json['restV']),
      offS: serializer.fromJson<int?>(json['offS']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'vehicleId': serializer.toJson<int>(vehicleId),
      'at': serializer.toJson<DateTime>(at),
      'crankV': serializer.toJson<double?>(crankV),
      'restV': serializer.toJson<double?>(restV),
      'offS': serializer.toJson<int?>(offS),
    };
  }

  EngineStart copyWith({
    int? id,
    int? vehicleId,
    DateTime? at,
    Value<double?> crankV = const Value.absent(),
    Value<double?> restV = const Value.absent(),
    Value<int?> offS = const Value.absent(),
  }) => EngineStart(
    id: id ?? this.id,
    vehicleId: vehicleId ?? this.vehicleId,
    at: at ?? this.at,
    crankV: crankV.present ? crankV.value : this.crankV,
    restV: restV.present ? restV.value : this.restV,
    offS: offS.present ? offS.value : this.offS,
  );
  EngineStart copyWithCompanion(EngineStartsCompanion data) {
    return EngineStart(
      id: data.id.present ? data.id.value : this.id,
      vehicleId: data.vehicleId.present ? data.vehicleId.value : this.vehicleId,
      at: data.at.present ? data.at.value : this.at,
      crankV: data.crankV.present ? data.crankV.value : this.crankV,
      restV: data.restV.present ? data.restV.value : this.restV,
      offS: data.offS.present ? data.offS.value : this.offS,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EngineStart(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('at: $at, ')
          ..write('crankV: $crankV, ')
          ..write('restV: $restV, ')
          ..write('offS: $offS')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, vehicleId, at, crankV, restV, offS);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EngineStart &&
          other.id == this.id &&
          other.vehicleId == this.vehicleId &&
          other.at == this.at &&
          other.crankV == this.crankV &&
          other.restV == this.restV &&
          other.offS == this.offS);
}

class EngineStartsCompanion extends UpdateCompanion<EngineStart> {
  final Value<int> id;
  final Value<int> vehicleId;
  final Value<DateTime> at;
  final Value<double?> crankV;
  final Value<double?> restV;
  final Value<int?> offS;
  const EngineStartsCompanion({
    this.id = const Value.absent(),
    this.vehicleId = const Value.absent(),
    this.at = const Value.absent(),
    this.crankV = const Value.absent(),
    this.restV = const Value.absent(),
    this.offS = const Value.absent(),
  });
  EngineStartsCompanion.insert({
    this.id = const Value.absent(),
    required int vehicleId,
    required DateTime at,
    this.crankV = const Value.absent(),
    this.restV = const Value.absent(),
    this.offS = const Value.absent(),
  }) : vehicleId = Value(vehicleId),
       at = Value(at);
  static Insertable<EngineStart> custom({
    Expression<int>? id,
    Expression<int>? vehicleId,
    Expression<DateTime>? at,
    Expression<double>? crankV,
    Expression<double>? restV,
    Expression<int>? offS,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (vehicleId != null) 'vehicle_id': vehicleId,
      if (at != null) 'at': at,
      if (crankV != null) 'crank_v': crankV,
      if (restV != null) 'rest_v': restV,
      if (offS != null) 'off_s': offS,
    });
  }

  EngineStartsCompanion copyWith({
    Value<int>? id,
    Value<int>? vehicleId,
    Value<DateTime>? at,
    Value<double?>? crankV,
    Value<double?>? restV,
    Value<int?>? offS,
  }) {
    return EngineStartsCompanion(
      id: id ?? this.id,
      vehicleId: vehicleId ?? this.vehicleId,
      at: at ?? this.at,
      crankV: crankV ?? this.crankV,
      restV: restV ?? this.restV,
      offS: offS ?? this.offS,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (vehicleId.present) {
      map['vehicle_id'] = Variable<int>(vehicleId.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    if (crankV.present) {
      map['crank_v'] = Variable<double>(crankV.value);
    }
    if (restV.present) {
      map['rest_v'] = Variable<double>(restV.value);
    }
    if (offS.present) {
      map['off_s'] = Variable<int>(offS.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EngineStartsCompanion(')
          ..write('id: $id, ')
          ..write('vehicleId: $vehicleId, ')
          ..write('at: $at, ')
          ..write('crankV: $crankV, ')
          ..write('restV: $restV, ')
          ..write('offS: $offS')
          ..write(')'))
        .toString();
  }
}

class $KvSettingsTable extends KvSettings with TableInfo<$KvSettingsTable, KvSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KvSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kv_settings';
  @override
  VerificationContext validateIntegrity(Insertable<KvSetting> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(_keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(_valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  KvSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KvSetting(
      key: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      value: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $KvSettingsTable createAlias(String alias) {
    return $KvSettingsTable(attachedDatabase, alias);
  }
}

class KvSetting extends DataClass implements Insertable<KvSetting> {
  final String key;
  final String value;
  const KvSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  KvSettingsCompanion toCompanion(bool nullToAbsent) {
    return KvSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory KvSetting.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KvSetting(key: serializer.fromJson<String>(json['key']), value: serializer.fromJson<String>(json['value']));
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'key': serializer.toJson<String>(key), 'value': serializer.toJson<String>(value)};
  }

  KvSetting copyWith({String? key, String? value}) => KvSetting(key: key ?? this.key, value: value ?? this.value);
  KvSetting copyWithCompanion(KvSettingsCompanion data) {
    return KvSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KvSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is KvSetting && other.key == this.key && other.value == this.value);
}

class KvSettingsCompanion extends UpdateCompanion<KvSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const KvSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KvSettingsCompanion.insert({required String key, required String value, this.rowid = const Value.absent()})
    : key = Value(key),
      value = Value(value);
  static Insertable<KvSetting> custom({Expression<String>? key, Expression<String>? value, Expression<int>? rowid}) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KvSettingsCompanion copyWith({Value<String>? key, Value<String>? value, Value<int>? rowid}) {
    return KvSettingsCompanion(key: key ?? this.key, value: value ?? this.value, rowid: rowid ?? this.rowid);
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KvSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $VehiclesTable vehicles = $VehiclesTable(this);
  late final $SamplesTable samples = $SamplesTable(this);
  late final $DeviceEventsTable deviceEvents = $DeviceEventsTable(this);
  late final $TripsTable trips = $TripsTable(this);
  late final $DtcReadingsTable dtcReadings = $DtcReadingsTable(this);
  late final $AlertsTable alerts = $AlertsTable(this);
  late final $MaintenanceTasksTable maintenanceTasks = $MaintenanceTasksTable(this);
  late final $ServiceRecordsTable serviceRecords = $ServiceRecordsTable(this);
  late final $FuelLogsTable fuelLogs = $FuelLogsTable(this);
  late final $EngineStartsTable engineStarts = $EngineStartsTable(this);
  late final $KvSettingsTable kvSettings = $KvSettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables => allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    vehicles,
    samples,
    deviceEvents,
    trips,
    dtcReadings,
    alerts,
    maintenanceTasks,
    serviceRecords,
    fuelLogs,
    engineStarts,
    kvSettings,
  ];
}

typedef $$VehiclesTableCreateCompanionBuilder = VehiclesCompanion Function({
  Value<int> id,
  required String name,
  Value<String> make,
  Value<String> model,
  Value<int?> year,
  Value<String?> vin,
  Value<double> odometerKm,
  Value<DateTime?> odometerAt,
  Value<double?> tankL,
  Value<double?> fuelPricePerGal,
  Value<double> fuelK,
  Value<String?> deviceId,
  Value<String?> bleRemoteId,
  Value<DateTime> createdAt,
});
typedef $$VehiclesTableUpdateCompanionBuilder = VehiclesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> make,
  Value<String> model,
  Value<int?> year,
  Value<String?> vin,
  Value<double> odometerKm,
  Value<DateTime?> odometerAt,
  Value<double?> tankL,
  Value<double?> fuelPricePerGal,
  Value<double> fuelK,
  Value<String?> deviceId,
  Value<String?> bleRemoteId,
  Value<DateTime> createdAt,
});

final class $$VehiclesTableReferences extends BaseReferences<_$AppDatabase, $VehiclesTable, Vehicle> {
  $$VehiclesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SamplesTable, List<Sample>> _samplesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.samples, aliasName: 'vehicles__id__samples__vehicle_id');

  $$SamplesTableProcessedTableManager get samplesRefs {
    final manager = $$SamplesTableTableManager(
      $_db,
      $_db.samples,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_samplesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DeviceEventsTable, List<DeviceEvent>> _deviceEventsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.deviceEvents, aliasName: 'vehicles__id__device_events__vehicle_id');

  $$DeviceEventsTableProcessedTableManager get deviceEventsRefs {
    final manager = $$DeviceEventsTableTableManager(
      $_db,
      $_db.deviceEvents,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_deviceEventsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TripsTable, List<Trip>> _tripsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.trips, aliasName: 'vehicles__id__trips__vehicle_id');

  $$TripsTableProcessedTableManager get tripsRefs {
    final manager = $$TripsTableTableManager(
      $_db,
      $_db.trips,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tripsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DtcReadingsTable, List<DtcReading>> _dtcReadingsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.dtcReadings, aliasName: 'vehicles__id__dtc_readings__vehicle_id');

  $$DtcReadingsTableProcessedTableManager get dtcReadingsRefs {
    final manager = $$DtcReadingsTableTableManager(
      $_db,
      $_db.dtcReadings,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dtcReadingsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AlertsTable, List<Alert>> _alertsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.alerts, aliasName: 'vehicles__id__alerts__vehicle_id');

  $$AlertsTableProcessedTableManager get alertsRefs {
    final manager = $$AlertsTableTableManager(
      $_db,
      $_db.alerts,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_alertsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$MaintenanceTasksTable, List<MaintenanceTask>> _maintenanceTasksRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(db.maintenanceTasks, aliasName: 'vehicles__id__maintenance_tasks__vehicle_id');

  $$MaintenanceTasksTableProcessedTableManager get maintenanceTasksRefs {
    final manager = $$MaintenanceTasksTableTableManager(
      $_db,
      $_db.maintenanceTasks,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_maintenanceTasksRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ServiceRecordsTable, List<ServiceRecord>> _serviceRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.serviceRecords, aliasName: 'vehicles__id__service_records__vehicle_id');

  $$ServiceRecordsTableProcessedTableManager get serviceRecordsRefs {
    final manager = $$ServiceRecordsTableTableManager(
      $_db,
      $_db.serviceRecords,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_serviceRecordsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$FuelLogsTable, List<FuelLog>> _fuelLogsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.fuelLogs, aliasName: 'vehicles__id__fuel_logs__vehicle_id');

  $$FuelLogsTableProcessedTableManager get fuelLogsRefs {
    final manager = $$FuelLogsTableTableManager(
      $_db,
      $_db.fuelLogs,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_fuelLogsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$EngineStartsTable, List<EngineStart>> _engineStartsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.engineStarts, aliasName: 'vehicles__id__engine_starts__vehicle_id');

  $$EngineStartsTableProcessedTableManager get engineStartsRefs {
    final manager = $$EngineStartsTableTableManager(
      $_db,
      $_db.engineStarts,
    ).filter((f) => f.vehicleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_engineStartsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$VehiclesTableFilterComposer extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get make => $composableBuilder(column: $table.make, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get year => $composableBuilder(column: $table.year, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get vin => $composableBuilder(column: $table.vin, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get odometerKm =>
      $composableBuilder(column: $table.odometerKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get odometerAt =>
      $composableBuilder(column: $table.odometerAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get tankL =>
      $composableBuilder(column: $table.tankL, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get fuelPricePerGal =>
      $composableBuilder(column: $table.fuelPricePerGal, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get fuelK =>
      $composableBuilder(column: $table.fuelK, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bleRemoteId =>
      $composableBuilder(column: $table.bleRemoteId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> samplesRefs(Expression<bool> Function($$SamplesTableFilterComposer f) f) {
    final $$SamplesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.samples,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$SamplesTableFilterComposer(
            $db: $db,
            $table: $db.samples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> deviceEventsRefs(Expression<bool> Function($$DeviceEventsTableFilterComposer f) f) {
    final $$DeviceEventsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deviceEvents,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$DeviceEventsTableFilterComposer(
            $db: $db,
            $table: $db.deviceEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tripsRefs(Expression<bool> Function($$TripsTableFilterComposer f) f) {
    final $$TripsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$TripsTableFilterComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dtcReadingsRefs(Expression<bool> Function($$DtcReadingsTableFilterComposer f) f) {
    final $$DtcReadingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dtcReadings,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$DtcReadingsTableFilterComposer(
            $db: $db,
            $table: $db.dtcReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> alertsRefs(Expression<bool> Function($$AlertsTableFilterComposer f) f) {
    final $$AlertsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.alerts,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$AlertsTableFilterComposer(
            $db: $db,
            $table: $db.alerts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> maintenanceTasksRefs(Expression<bool> Function($$MaintenanceTasksTableFilterComposer f) f) {
    final $$MaintenanceTasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceTasks,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MaintenanceTasksTableFilterComposer(
            $db: $db,
            $table: $db.maintenanceTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> serviceRecordsRefs(Expression<bool> Function($$ServiceRecordsTableFilterComposer f) f) {
    final $$ServiceRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceRecords,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ServiceRecordsTableFilterComposer(
            $db: $db,
            $table: $db.serviceRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fuelLogsRefs(Expression<bool> Function($$FuelLogsTableFilterComposer f) f) {
    final $$FuelLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fuelLogs,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$FuelLogsTableFilterComposer(
            $db: $db,
            $table: $db.fuelLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> engineStartsRefs(Expression<bool> Function($$EngineStartsTableFilterComposer f) f) {
    final $$EngineStartsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.engineStarts,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$EngineStartsTableFilterComposer(
            $db: $db,
            $table: $db.engineStarts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehiclesTableOrderingComposer extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get make =>
      $composableBuilder(column: $table.make, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get model =>
      $composableBuilder(column: $table.model, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get vin =>
      $composableBuilder(column: $table.vin, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get odometerKm =>
      $composableBuilder(column: $table.odometerKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get odometerAt =>
      $composableBuilder(column: $table.odometerAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get tankL =>
      $composableBuilder(column: $table.tankL, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get fuelPricePerGal =>
      $composableBuilder(column: $table.fuelPricePerGal, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get fuelK =>
      $composableBuilder(column: $table.fuelK, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bleRemoteId =>
      $composableBuilder(column: $table.bleRemoteId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$VehiclesTableAnnotationComposer extends Composer<_$AppDatabase, $VehiclesTable> {
  $$VehiclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name => $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get make => $composableBuilder(column: $table.make, builder: (column) => column);

  GeneratedColumn<String> get model => $composableBuilder(column: $table.model, builder: (column) => column);

  GeneratedColumn<int> get year => $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<String> get vin => $composableBuilder(column: $table.vin, builder: (column) => column);

  GeneratedColumn<double> get odometerKm => $composableBuilder(column: $table.odometerKm, builder: (column) => column);

  GeneratedColumn<DateTime> get odometerAt =>
      $composableBuilder(column: $table.odometerAt, builder: (column) => column);

  GeneratedColumn<double> get tankL => $composableBuilder(column: $table.tankL, builder: (column) => column);

  GeneratedColumn<double> get fuelPricePerGal =>
      $composableBuilder(column: $table.fuelPricePerGal, builder: (column) => column);

  GeneratedColumn<double> get fuelK => $composableBuilder(column: $table.fuelK, builder: (column) => column);

  GeneratedColumn<String> get deviceId => $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get bleRemoteId =>
      $composableBuilder(column: $table.bleRemoteId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> samplesRefs<T extends Object>(Expression<T> Function($$SamplesTableAnnotationComposer a) f) {
    final $$SamplesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.samples,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$SamplesTableAnnotationComposer(
            $db: $db,
            $table: $db.samples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> deviceEventsRefs<T extends Object>(Expression<T> Function($$DeviceEventsTableAnnotationComposer a) f) {
    final $$DeviceEventsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deviceEvents,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$DeviceEventsTableAnnotationComposer(
            $db: $db,
            $table: $db.deviceEvents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tripsRefs<T extends Object>(Expression<T> Function($$TripsTableAnnotationComposer a) f) {
    final $$TripsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trips,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$TripsTableAnnotationComposer(
            $db: $db,
            $table: $db.trips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dtcReadingsRefs<T extends Object>(Expression<T> Function($$DtcReadingsTableAnnotationComposer a) f) {
    final $$DtcReadingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dtcReadings,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$DtcReadingsTableAnnotationComposer(
            $db: $db,
            $table: $db.dtcReadings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> alertsRefs<T extends Object>(Expression<T> Function($$AlertsTableAnnotationComposer a) f) {
    final $$AlertsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.alerts,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$AlertsTableAnnotationComposer(
            $db: $db,
            $table: $db.alerts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> maintenanceTasksRefs<T extends Object>(
    Expression<T> Function($$MaintenanceTasksTableAnnotationComposer a) f,
  ) {
    final $$MaintenanceTasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.maintenanceTasks,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MaintenanceTasksTableAnnotationComposer(
            $db: $db,
            $table: $db.maintenanceTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> serviceRecordsRefs<T extends Object>(
    Expression<T> Function($$ServiceRecordsTableAnnotationComposer a) f,
  ) {
    final $$ServiceRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.serviceRecords,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ServiceRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.serviceRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fuelLogsRefs<T extends Object>(Expression<T> Function($$FuelLogsTableAnnotationComposer a) f) {
    final $$FuelLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fuelLogs,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$FuelLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.fuelLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> engineStartsRefs<T extends Object>(Expression<T> Function($$EngineStartsTableAnnotationComposer a) f) {
    final $$EngineStartsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.engineStarts,
      getReferencedColumn: (t) => t.vehicleId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$EngineStartsTableAnnotationComposer(
            $db: $db,
            $table: $db.engineStarts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VehiclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VehiclesTable,
          Vehicle,
          $$VehiclesTableFilterComposer,
          $$VehiclesTableOrderingComposer,
          $$VehiclesTableAnnotationComposer,
          $$VehiclesTableCreateCompanionBuilder,
          $$VehiclesTableUpdateCompanionBuilder,
          (Vehicle, $$VehiclesTableReferences),
          Vehicle,
          PrefetchHooks Function({
            bool samplesRefs,
            bool deviceEventsRefs,
            bool tripsRefs,
            bool dtcReadingsRefs,
            bool alertsRefs,
            bool maintenanceTasksRefs,
            bool serviceRecordsRefs,
            bool fuelLogsRefs,
            bool engineStartsRefs,
          })
        > {
  $$VehiclesTableTableManager(_$AppDatabase db, $VehiclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$VehiclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$VehiclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$VehiclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> make = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<String?> vin = const Value.absent(),
                Value<double> odometerKm = const Value.absent(),
                Value<DateTime?> odometerAt = const Value.absent(),
                Value<double?> tankL = const Value.absent(),
                Value<double?> fuelPricePerGal = const Value.absent(),
                Value<double> fuelK = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<String?> bleRemoteId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => VehiclesCompanion(
                id: id,
                name: name,
                make: make,
                model: model,
                year: year,
                vin: vin,
                odometerKm: odometerKm,
                odometerAt: odometerAt,
                tankL: tankL,
                fuelPricePerGal: fuelPricePerGal,
                fuelK: fuelK,
                deviceId: deviceId,
                bleRemoteId: bleRemoteId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> make = const Value.absent(),
                Value<String> model = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<String?> vin = const Value.absent(),
                Value<double> odometerKm = const Value.absent(),
                Value<DateTime?> odometerAt = const Value.absent(),
                Value<double?> tankL = const Value.absent(),
                Value<double?> fuelPricePerGal = const Value.absent(),
                Value<double> fuelK = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<String?> bleRemoteId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => VehiclesCompanion.insert(
                id: id,
                name: name,
                make: make,
                model: model,
                year: year,
                vin: vin,
                odometerKm: odometerKm,
                odometerAt: odometerAt,
                tankL: tankL,
                fuelPricePerGal: fuelPricePerGal,
                fuelK: fuelK,
                deviceId: deviceId,
                bleRemoteId: bleRemoteId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$VehiclesTable, Vehicle>(table), $$VehiclesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback:
              ({
                samplesRefs = false,
                deviceEventsRefs = false,
                tripsRefs = false,
                dtcReadingsRefs = false,
                alertsRefs = false,
                maintenanceTasksRefs = false,
                serviceRecordsRefs = false,
                fuelLogsRefs = false,
                engineStartsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (samplesRefs) db.samples,
                    if (deviceEventsRefs) db.deviceEvents,
                    if (tripsRefs) db.trips,
                    if (dtcReadingsRefs) db.dtcReadings,
                    if (alertsRefs) db.alerts,
                    if (maintenanceTasksRefs) db.maintenanceTasks,
                    if (serviceRecordsRefs) db.serviceRecords,
                    if (fuelLogsRefs) db.fuelLogs,
                    if (engineStartsRefs) db.engineStarts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (samplesRefs)
                        await $_getPrefetchedDataByColumns<Vehicle, $VehiclesTable, Sample, $SamplesTable>(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences._samplesRefsTable(db),
                          managerFromTypedResult: (p0) => $$VehiclesTableReferences(db, table, p0).samplesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (deviceEventsRefs)
                        await $_getPrefetchedDataByColumns<Vehicle, $VehiclesTable, DeviceEvent, $DeviceEventsTable>(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences._deviceEventsRefsTable(db),
                          managerFromTypedResult: (p0) => $$VehiclesTableReferences(db, table, p0).deviceEventsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (tripsRefs)
                        await $_getPrefetchedDataByColumns<Vehicle, $VehiclesTable, Trip, $TripsTable>(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences._tripsRefsTable(db),
                          managerFromTypedResult: (p0) => $$VehiclesTableReferences(db, table, p0).tripsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (dtcReadingsRefs)
                        await $_getPrefetchedDataByColumns<Vehicle, $VehiclesTable, DtcReading, $DtcReadingsTable>(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences._dtcReadingsRefsTable(db),
                          managerFromTypedResult: (p0) => $$VehiclesTableReferences(db, table, p0).dtcReadingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (alertsRefs)
                        await $_getPrefetchedDataByColumns<Vehicle, $VehiclesTable, Alert, $AlertsTable>(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences._alertsRefsTable(db),
                          managerFromTypedResult: (p0) => $$VehiclesTableReferences(db, table, p0).alertsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (maintenanceTasksRefs)
                        await $_getPrefetchedDataByColumns<
                          Vehicle,
                          $VehiclesTable,
                          MaintenanceTask,
                          $MaintenanceTasksTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences._maintenanceTasksRefsTable(db),
                          managerFromTypedResult: (p0) => $$VehiclesTableReferences(db, table, p0).maintenanceTasksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (serviceRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Vehicle,
                          $VehiclesTable,
                          ServiceRecord,
                          $ServiceRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences._serviceRecordsRefsTable(db),
                          managerFromTypedResult: (p0) => $$VehiclesTableReferences(db, table, p0).serviceRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (fuelLogsRefs)
                        await $_getPrefetchedDataByColumns<Vehicle, $VehiclesTable, FuelLog, $FuelLogsTable>(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences._fuelLogsRefsTable(db),
                          managerFromTypedResult: (p0) => $$VehiclesTableReferences(db, table, p0).fuelLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                      if (engineStartsRefs)
                        await $_getPrefetchedDataByColumns<Vehicle, $VehiclesTable, EngineStart, $EngineStartsTable>(
                          currentTable: table,
                          referencedTable: $$VehiclesTableReferences._engineStartsRefsTable(db),
                          managerFromTypedResult: (p0) => $$VehiclesTableReferences(db, table, p0).engineStartsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'vehicle_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$VehiclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VehiclesTable,
      Vehicle,
      $$VehiclesTableFilterComposer,
      $$VehiclesTableOrderingComposer,
      $$VehiclesTableAnnotationComposer,
      $$VehiclesTableCreateCompanionBuilder,
      $$VehiclesTableUpdateCompanionBuilder,
      (Vehicle, $$VehiclesTableReferences),
      Vehicle,
      PrefetchHooks Function({
        bool samplesRefs,
        bool deviceEventsRefs,
        bool tripsRefs,
        bool dtcReadingsRefs,
        bool alertsRefs,
        bool maintenanceTasksRefs,
        bool serviceRecordsRefs,
        bool fuelLogsRefs,
        bool engineStartsRefs,
      })
    >;
typedef $$SamplesTableCreateCompanionBuilder = SamplesCompanion Function({
  Value<int> id,
  required int vehicleId,
  required DateTime at,
  Value<int?> seq,
  Value<int?> tripId,
  required String values,
  Value<double?> lat,
  Value<double?> lon,
});
typedef $$SamplesTableUpdateCompanionBuilder = SamplesCompanion Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<DateTime> at,
  Value<int?> seq,
  Value<int?> tripId,
  Value<String> values,
  Value<double?> lat,
  Value<double?> lon,
});

final class $$SamplesTableReferences extends BaseReferences<_$AppDatabase, $SamplesTable, Sample> {
  $$SamplesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('samples__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<int>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager($_db, $_db.vehicles).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$SamplesTableFilterComposer extends Composer<_$AppDatabase, $SamplesTable> {
  $$SamplesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get seq => $composableBuilder(column: $table.seq, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get values =>
      $composableBuilder(column: $table.values, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get lat => $composableBuilder(column: $table.lat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get lon => $composableBuilder(column: $table.lon, builder: (column) => ColumnFilters(column));

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SamplesTableOrderingComposer extends Composer<_$AppDatabase, $SamplesTable> {
  $$SamplesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get seq => $composableBuilder(column: $table.seq, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get tripId =>
      $composableBuilder(column: $table.tripId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get values =>
      $composableBuilder(column: $table.values, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get lon =>
      $composableBuilder(column: $table.lon, builder: (column) => ColumnOrderings(column));

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SamplesTableAnnotationComposer extends Composer<_$AppDatabase, $SamplesTable> {
  $$SamplesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<int> get seq => $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<int> get tripId => $composableBuilder(column: $table.tripId, builder: (column) => column);

  GeneratedColumn<String> get values => $composableBuilder(column: $table.values, builder: (column) => column);

  GeneratedColumn<double> get lat => $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lon => $composableBuilder(column: $table.lon, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SamplesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SamplesTable,
          Sample,
          $$SamplesTableFilterComposer,
          $$SamplesTableOrderingComposer,
          $$SamplesTableAnnotationComposer,
          $$SamplesTableCreateCompanionBuilder,
          $$SamplesTableUpdateCompanionBuilder,
          (Sample, $$SamplesTableReferences),
          Sample,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$SamplesTableTableManager(_$AppDatabase db, $SamplesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$SamplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$SamplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$SamplesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vehicleId = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int?> seq = const Value.absent(),
                Value<int?> tripId = const Value.absent(),
                Value<String> values = const Value.absent(),
                Value<double?> lat = const Value.absent(),
                Value<double?> lon = const Value.absent(),
              }) => SamplesCompanion(
                id: id,
                vehicleId: vehicleId,
                at: at,
                seq: seq,
                tripId: tripId,
                values: values,
                lat: lat,
                lon: lon,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vehicleId,
                required DateTime at,
                Value<int?> seq = const Value.absent(),
                Value<int?> tripId = const Value.absent(),
                required String values,
                Value<double?> lat = const Value.absent(),
                Value<double?> lon = const Value.absent(),
              }) => SamplesCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                at: at,
                seq: seq,
                tripId: tripId,
                values: values,
                lat: lat,
                lon: lon,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$SamplesTable, Sample>(table), $$SamplesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $$SamplesTableReferences._vehicleIdTable(db),
                        referencedColumn: $$SamplesTableReferences._vehicleIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SamplesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SamplesTable,
      Sample,
      $$SamplesTableFilterComposer,
      $$SamplesTableOrderingComposer,
      $$SamplesTableAnnotationComposer,
      $$SamplesTableCreateCompanionBuilder,
      $$SamplesTableUpdateCompanionBuilder,
      (Sample, $$SamplesTableReferences),
      Sample,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$DeviceEventsTableCreateCompanionBuilder = DeviceEventsCompanion Function({
  Value<int> id,
  required int vehicleId,
  Value<int?> seq,
  required DateTime at,
  required int type,
  required int severity,
  Value<String> ruleId,
  Value<String> detail,
  Value<String> snapshot,
});
typedef $$DeviceEventsTableUpdateCompanionBuilder = DeviceEventsCompanion Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<int?> seq,
  Value<DateTime> at,
  Value<int> type,
  Value<int> severity,
  Value<String> ruleId,
  Value<String> detail,
  Value<String> snapshot,
});

final class $$DeviceEventsTableReferences extends BaseReferences<_$AppDatabase, $DeviceEventsTable, DeviceEvent> {
  $$DeviceEventsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('device_events__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<int>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager($_db, $_db.vehicles).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DeviceEventsTableFilterComposer extends Composer<_$AppDatabase, $DeviceEventsTable> {
  $$DeviceEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get seq => $composableBuilder(column: $table.seq, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get type => $composableBuilder(column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ruleId =>
      $composableBuilder(column: $table.ruleId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get snapshot =>
      $composableBuilder(column: $table.snapshot, builder: (column) => ColumnFilters(column));

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeviceEventsTableOrderingComposer extends Composer<_$AppDatabase, $DeviceEventsTable> {
  $$DeviceEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get seq => $composableBuilder(column: $table.seq, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get type =>
      $composableBuilder(column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ruleId =>
      $composableBuilder(column: $table.ruleId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get snapshot =>
      $composableBuilder(column: $table.snapshot, builder: (column) => ColumnOrderings(column));

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeviceEventsTableAnnotationComposer extends Composer<_$AppDatabase, $DeviceEventsTable> {
  $$DeviceEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get seq => $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<int> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get severity => $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<String> get ruleId => $composableBuilder(column: $table.ruleId, builder: (column) => column);

  GeneratedColumn<String> get detail => $composableBuilder(column: $table.detail, builder: (column) => column);

  GeneratedColumn<String> get snapshot => $composableBuilder(column: $table.snapshot, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeviceEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DeviceEventsTable,
          DeviceEvent,
          $$DeviceEventsTableFilterComposer,
          $$DeviceEventsTableOrderingComposer,
          $$DeviceEventsTableAnnotationComposer,
          $$DeviceEventsTableCreateCompanionBuilder,
          $$DeviceEventsTableUpdateCompanionBuilder,
          (DeviceEvent, $$DeviceEventsTableReferences),
          DeviceEvent,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$DeviceEventsTableTableManager(_$AppDatabase db, $DeviceEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$DeviceEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$DeviceEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$DeviceEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vehicleId = const Value.absent(),
                Value<int?> seq = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<int> type = const Value.absent(),
                Value<int> severity = const Value.absent(),
                Value<String> ruleId = const Value.absent(),
                Value<String> detail = const Value.absent(),
                Value<String> snapshot = const Value.absent(),
              }) => DeviceEventsCompanion(
                id: id,
                vehicleId: vehicleId,
                seq: seq,
                at: at,
                type: type,
                severity: severity,
                ruleId: ruleId,
                detail: detail,
                snapshot: snapshot,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vehicleId,
                Value<int?> seq = const Value.absent(),
                required DateTime at,
                required int type,
                required int severity,
                Value<String> ruleId = const Value.absent(),
                Value<String> detail = const Value.absent(),
                Value<String> snapshot = const Value.absent(),
              }) => DeviceEventsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                seq: seq,
                at: at,
                type: type,
                severity: severity,
                ruleId: ruleId,
                detail: detail,
                snapshot: snapshot,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable<$DeviceEventsTable, DeviceEvent>(table), $$DeviceEventsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $$DeviceEventsTableReferences._vehicleIdTable(db),
                        referencedColumn: $$DeviceEventsTableReferences._vehicleIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DeviceEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DeviceEventsTable,
      DeviceEvent,
      $$DeviceEventsTableFilterComposer,
      $$DeviceEventsTableOrderingComposer,
      $$DeviceEventsTableAnnotationComposer,
      $$DeviceEventsTableCreateCompanionBuilder,
      $$DeviceEventsTableUpdateCompanionBuilder,
      (DeviceEvent, $$DeviceEventsTableReferences),
      DeviceEvent,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$TripsTableCreateCompanionBuilder = TripsCompanion Function({
  Value<int> id,
  required int vehicleId,
  required DateTime startAt,
  Value<DateTime?> endAt,
  Value<double> distanceKm,
  Value<int> durationS,
  Value<double> maxSpeed,
  Value<double?> maxCoolant,
  Value<int> idleS,
  Value<double> fuelL,
  Value<String> counts,
  Value<double?> score,
  Value<String> route,
});
typedef $$TripsTableUpdateCompanionBuilder = TripsCompanion Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<DateTime> startAt,
  Value<DateTime?> endAt,
  Value<double> distanceKm,
  Value<int> durationS,
  Value<double> maxSpeed,
  Value<double?> maxCoolant,
  Value<int> idleS,
  Value<double> fuelL,
  Value<String> counts,
  Value<double?> score,
  Value<String> route,
});

final class $$TripsTableReferences extends BaseReferences<_$AppDatabase, $TripsTable, Trip> {
  $$TripsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) => db.vehicles.createAlias('trips__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<int>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager($_db, $_db.vehicles).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TripsTableFilterComposer extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get distanceKm =>
      $composableBuilder(column: $table.distanceKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationS =>
      $composableBuilder(column: $table.durationS, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get maxSpeed =>
      $composableBuilder(column: $table.maxSpeed, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get maxCoolant =>
      $composableBuilder(column: $table.maxCoolant, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get idleS => $composableBuilder(column: $table.idleS, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get fuelL =>
      $composableBuilder(column: $table.fuelL, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get counts =>
      $composableBuilder(column: $table.counts, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get score =>
      $composableBuilder(column: $table.score, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => ColumnFilters(column));

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripsTableOrderingComposer extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get distanceKm =>
      $composableBuilder(column: $table.distanceKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationS =>
      $composableBuilder(column: $table.durationS, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get maxSpeed =>
      $composableBuilder(column: $table.maxSpeed, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get maxCoolant =>
      $composableBuilder(column: $table.maxCoolant, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get idleS =>
      $composableBuilder(column: $table.idleS, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get fuelL =>
      $composableBuilder(column: $table.fuelL, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get counts =>
      $composableBuilder(column: $table.counts, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get score =>
      $composableBuilder(column: $table.score, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => ColumnOrderings(column));

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripsTableAnnotationComposer extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startAt => $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endAt => $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<double> get distanceKm => $composableBuilder(column: $table.distanceKm, builder: (column) => column);

  GeneratedColumn<int> get durationS => $composableBuilder(column: $table.durationS, builder: (column) => column);

  GeneratedColumn<double> get maxSpeed => $composableBuilder(column: $table.maxSpeed, builder: (column) => column);

  GeneratedColumn<double> get maxCoolant => $composableBuilder(column: $table.maxCoolant, builder: (column) => column);

  GeneratedColumn<int> get idleS => $composableBuilder(column: $table.idleS, builder: (column) => column);

  GeneratedColumn<double> get fuelL => $composableBuilder(column: $table.fuelL, builder: (column) => column);

  GeneratedColumn<String> get counts => $composableBuilder(column: $table.counts, builder: (column) => column);

  GeneratedColumn<double> get score => $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<String> get route => $composableBuilder(column: $table.route, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TripsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripsTable,
          Trip,
          $$TripsTableFilterComposer,
          $$TripsTableOrderingComposer,
          $$TripsTableAnnotationComposer,
          $$TripsTableCreateCompanionBuilder,
          $$TripsTableUpdateCompanionBuilder,
          (Trip, $$TripsTableReferences),
          Trip,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$TripsTableTableManager(_$AppDatabase db, $TripsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$TripsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$TripsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$TripsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vehicleId = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<DateTime?> endAt = const Value.absent(),
                Value<double> distanceKm = const Value.absent(),
                Value<int> durationS = const Value.absent(),
                Value<double> maxSpeed = const Value.absent(),
                Value<double?> maxCoolant = const Value.absent(),
                Value<int> idleS = const Value.absent(),
                Value<double> fuelL = const Value.absent(),
                Value<String> counts = const Value.absent(),
                Value<double?> score = const Value.absent(),
                Value<String> route = const Value.absent(),
              }) => TripsCompanion(
                id: id,
                vehicleId: vehicleId,
                startAt: startAt,
                endAt: endAt,
                distanceKm: distanceKm,
                durationS: durationS,
                maxSpeed: maxSpeed,
                maxCoolant: maxCoolant,
                idleS: idleS,
                fuelL: fuelL,
                counts: counts,
                score: score,
                route: route,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vehicleId,
                required DateTime startAt,
                Value<DateTime?> endAt = const Value.absent(),
                Value<double> distanceKm = const Value.absent(),
                Value<int> durationS = const Value.absent(),
                Value<double> maxSpeed = const Value.absent(),
                Value<double?> maxCoolant = const Value.absent(),
                Value<int> idleS = const Value.absent(),
                Value<double> fuelL = const Value.absent(),
                Value<String> counts = const Value.absent(),
                Value<double?> score = const Value.absent(),
                Value<String> route = const Value.absent(),
              }) => TripsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                startAt: startAt,
                endAt: endAt,
                distanceKm: distanceKm,
                durationS: durationS,
                maxSpeed: maxSpeed,
                maxCoolant: maxCoolant,
                idleS: idleS,
                fuelL: fuelL,
                counts: counts,
                score: score,
                route: route,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable<$TripsTable, Trip>(table), $$TripsTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $$TripsTableReferences._vehicleIdTable(db),
                        referencedColumn: $$TripsTableReferences._vehicleIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TripsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripsTable,
      Trip,
      $$TripsTableFilterComposer,
      $$TripsTableOrderingComposer,
      $$TripsTableAnnotationComposer,
      $$TripsTableCreateCompanionBuilder,
      $$TripsTableUpdateCompanionBuilder,
      (Trip, $$TripsTableReferences),
      Trip,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$DtcReadingsTableCreateCompanionBuilder = DtcReadingsCompanion Function({
  Value<int> id,
  required int vehicleId,
  required DateTime at,
  required String code,
  required int kind,
  Value<bool> milOn,
  Value<String?> freeze,
  Value<DateTime?> clearedAt,
});
typedef $$DtcReadingsTableUpdateCompanionBuilder = DtcReadingsCompanion Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<DateTime> at,
  Value<String> code,
  Value<int> kind,
  Value<bool> milOn,
  Value<String?> freeze,
  Value<DateTime?> clearedAt,
});

final class $$DtcReadingsTableReferences extends BaseReferences<_$AppDatabase, $DtcReadingsTable, DtcReading> {
  $$DtcReadingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('dtc_readings__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<int>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager($_db, $_db.vehicles).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DtcReadingsTableFilterComposer extends Composer<_$AppDatabase, $DtcReadingsTable> {
  $$DtcReadingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get code => $composableBuilder(column: $table.code, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get kind => $composableBuilder(column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get milOn => $composableBuilder(column: $table.milOn, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get freeze =>
      $composableBuilder(column: $table.freeze, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get clearedAt =>
      $composableBuilder(column: $table.clearedAt, builder: (column) => ColumnFilters(column));

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DtcReadingsTableOrderingComposer extends Composer<_$AppDatabase, $DtcReadingsTable> {
  $$DtcReadingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get milOn =>
      $composableBuilder(column: $table.milOn, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get freeze =>
      $composableBuilder(column: $table.freeze, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get clearedAt =>
      $composableBuilder(column: $table.clearedAt, builder: (column) => ColumnOrderings(column));

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DtcReadingsTableAnnotationComposer extends Composer<_$AppDatabase, $DtcReadingsTable> {
  $$DtcReadingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<String> get code => $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<int> get kind => $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<bool> get milOn => $composableBuilder(column: $table.milOn, builder: (column) => column);

  GeneratedColumn<String> get freeze => $composableBuilder(column: $table.freeze, builder: (column) => column);

  GeneratedColumn<DateTime> get clearedAt => $composableBuilder(column: $table.clearedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DtcReadingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DtcReadingsTable,
          DtcReading,
          $$DtcReadingsTableFilterComposer,
          $$DtcReadingsTableOrderingComposer,
          $$DtcReadingsTableAnnotationComposer,
          $$DtcReadingsTableCreateCompanionBuilder,
          $$DtcReadingsTableUpdateCompanionBuilder,
          (DtcReading, $$DtcReadingsTableReferences),
          DtcReading,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$DtcReadingsTableTableManager(_$AppDatabase db, $DtcReadingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$DtcReadingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$DtcReadingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$DtcReadingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vehicleId = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<int> kind = const Value.absent(),
                Value<bool> milOn = const Value.absent(),
                Value<String?> freeze = const Value.absent(),
                Value<DateTime?> clearedAt = const Value.absent(),
              }) => DtcReadingsCompanion(
                id: id,
                vehicleId: vehicleId,
                at: at,
                code: code,
                kind: kind,
                milOn: milOn,
                freeze: freeze,
                clearedAt: clearedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vehicleId,
                required DateTime at,
                required String code,
                required int kind,
                Value<bool> milOn = const Value.absent(),
                Value<String?> freeze = const Value.absent(),
                Value<DateTime?> clearedAt = const Value.absent(),
              }) => DtcReadingsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                at: at,
                code: code,
                kind: kind,
                milOn: milOn,
                freeze: freeze,
                clearedAt: clearedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (e.readTable<$DtcReadingsTable, DtcReading>(table), $$DtcReadingsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $$DtcReadingsTableReferences._vehicleIdTable(db),
                        referencedColumn: $$DtcReadingsTableReferences._vehicleIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DtcReadingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DtcReadingsTable,
      DtcReading,
      $$DtcReadingsTableFilterComposer,
      $$DtcReadingsTableOrderingComposer,
      $$DtcReadingsTableAnnotationComposer,
      $$DtcReadingsTableCreateCompanionBuilder,
      $$DtcReadingsTableUpdateCompanionBuilder,
      (DtcReading, $$DtcReadingsTableReferences),
      DtcReading,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$AlertsTableCreateCompanionBuilder = AlertsCompanion Function({
  Value<int> id,
  required int vehicleId,
  required String ruleId,
  required int severity,
  required DateTime openedAt,
  Value<DateTime?> closedAt,
  Value<String> source,
  Value<String> snapshot,
  Value<DateTime?> notifiedAt,
});
typedef $$AlertsTableUpdateCompanionBuilder = AlertsCompanion Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<String> ruleId,
  Value<int> severity,
  Value<DateTime> openedAt,
  Value<DateTime?> closedAt,
  Value<String> source,
  Value<String> snapshot,
  Value<DateTime?> notifiedAt,
});

final class $$AlertsTableReferences extends BaseReferences<_$AppDatabase, $AlertsTable, Alert> {
  $$AlertsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('alerts__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<int>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager($_db, $_db.vehicles).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AlertsTableFilterComposer extends Composer<_$AppDatabase, $AlertsTable> {
  $$AlertsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get ruleId =>
      $composableBuilder(column: $table.ruleId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get openedAt =>
      $composableBuilder(column: $table.openedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get closedAt =>
      $composableBuilder(column: $table.closedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get snapshot =>
      $composableBuilder(column: $table.snapshot, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get notifiedAt =>
      $composableBuilder(column: $table.notifiedAt, builder: (column) => ColumnFilters(column));

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertsTableOrderingComposer extends Composer<_$AppDatabase, $AlertsTable> {
  $$AlertsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ruleId =>
      $composableBuilder(column: $table.ruleId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get openedAt =>
      $composableBuilder(column: $table.openedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get closedAt =>
      $composableBuilder(column: $table.closedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get snapshot =>
      $composableBuilder(column: $table.snapshot, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get notifiedAt =>
      $composableBuilder(column: $table.notifiedAt, builder: (column) => ColumnOrderings(column));

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertsTableAnnotationComposer extends Composer<_$AppDatabase, $AlertsTable> {
  $$AlertsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ruleId => $composableBuilder(column: $table.ruleId, builder: (column) => column);

  GeneratedColumn<int> get severity => $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<DateTime> get openedAt => $composableBuilder(column: $table.openedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get closedAt => $composableBuilder(column: $table.closedAt, builder: (column) => column);

  GeneratedColumn<String> get source => $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get snapshot => $composableBuilder(column: $table.snapshot, builder: (column) => column);

  GeneratedColumn<DateTime> get notifiedAt =>
      $composableBuilder(column: $table.notifiedAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AlertsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AlertsTable,
          Alert,
          $$AlertsTableFilterComposer,
          $$AlertsTableOrderingComposer,
          $$AlertsTableAnnotationComposer,
          $$AlertsTableCreateCompanionBuilder,
          $$AlertsTableUpdateCompanionBuilder,
          (Alert, $$AlertsTableReferences),
          Alert,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$AlertsTableTableManager(_$AppDatabase db, $AlertsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$AlertsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$AlertsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$AlertsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vehicleId = const Value.absent(),
                Value<String> ruleId = const Value.absent(),
                Value<int> severity = const Value.absent(),
                Value<DateTime> openedAt = const Value.absent(),
                Value<DateTime?> closedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> snapshot = const Value.absent(),
                Value<DateTime?> notifiedAt = const Value.absent(),
              }) => AlertsCompanion(
                id: id,
                vehicleId: vehicleId,
                ruleId: ruleId,
                severity: severity,
                openedAt: openedAt,
                closedAt: closedAt,
                source: source,
                snapshot: snapshot,
                notifiedAt: notifiedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vehicleId,
                required String ruleId,
                required int severity,
                required DateTime openedAt,
                Value<DateTime?> closedAt = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> snapshot = const Value.absent(),
                Value<DateTime?> notifiedAt = const Value.absent(),
              }) => AlertsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                ruleId: ruleId,
                severity: severity,
                openedAt: openedAt,
                closedAt: closedAt,
                source: source,
                snapshot: snapshot,
                notifiedAt: notifiedAt,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable<$AlertsTable, Alert>(table), $$AlertsTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $$AlertsTableReferences._vehicleIdTable(db),
                        referencedColumn: $$AlertsTableReferences._vehicleIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AlertsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AlertsTable,
      Alert,
      $$AlertsTableFilterComposer,
      $$AlertsTableOrderingComposer,
      $$AlertsTableAnnotationComposer,
      $$AlertsTableCreateCompanionBuilder,
      $$AlertsTableUpdateCompanionBuilder,
      (Alert, $$AlertsTableReferences),
      Alert,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$MaintenanceTasksTableCreateCompanionBuilder = MaintenanceTasksCompanion Function({
  Value<int> id,
  required int vehicleId,
  required String key,
  Value<String?> customName,
  Value<int?> intervalKm,
  Value<int?> intervalMonths,
  Value<double?> lastDoneKm,
  Value<DateTime?> lastDoneAt,
});
typedef $$MaintenanceTasksTableUpdateCompanionBuilder = MaintenanceTasksCompanion Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<String> key,
  Value<String?> customName,
  Value<int?> intervalKm,
  Value<int?> intervalMonths,
  Value<double?> lastDoneKm,
  Value<DateTime?> lastDoneAt,
});

final class $$MaintenanceTasksTableReferences
    extends BaseReferences<_$AppDatabase, $MaintenanceTasksTable, MaintenanceTask> {
  $$MaintenanceTasksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('maintenance_tasks__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<int>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager($_db, $_db.vehicles).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$MaintenanceTasksTableFilterComposer extends Composer<_$AppDatabase, $MaintenanceTasksTable> {
  $$MaintenanceTasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get key => $composableBuilder(column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customName =>
      $composableBuilder(column: $table.customName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get intervalKm =>
      $composableBuilder(column: $table.intervalKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get intervalMonths =>
      $composableBuilder(column: $table.intervalMonths, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get lastDoneKm =>
      $composableBuilder(column: $table.lastDoneKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastDoneAt =>
      $composableBuilder(column: $table.lastDoneAt, builder: (column) => ColumnFilters(column));

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceTasksTableOrderingComposer extends Composer<_$AppDatabase, $MaintenanceTasksTable> {
  $$MaintenanceTasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customName =>
      $composableBuilder(column: $table.customName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get intervalKm =>
      $composableBuilder(column: $table.intervalKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get intervalMonths =>
      $composableBuilder(column: $table.intervalMonths, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get lastDoneKm =>
      $composableBuilder(column: $table.lastDoneKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastDoneAt =>
      $composableBuilder(column: $table.lastDoneAt, builder: (column) => ColumnOrderings(column));

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceTasksTableAnnotationComposer extends Composer<_$AppDatabase, $MaintenanceTasksTable> {
  $$MaintenanceTasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get key => $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get customName => $composableBuilder(column: $table.customName, builder: (column) => column);

  GeneratedColumn<int> get intervalKm => $composableBuilder(column: $table.intervalKm, builder: (column) => column);

  GeneratedColumn<int> get intervalMonths =>
      $composableBuilder(column: $table.intervalMonths, builder: (column) => column);

  GeneratedColumn<double> get lastDoneKm => $composableBuilder(column: $table.lastDoneKm, builder: (column) => column);

  GeneratedColumn<DateTime> get lastDoneAt =>
      $composableBuilder(column: $table.lastDoneAt, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MaintenanceTasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MaintenanceTasksTable,
          MaintenanceTask,
          $$MaintenanceTasksTableFilterComposer,
          $$MaintenanceTasksTableOrderingComposer,
          $$MaintenanceTasksTableAnnotationComposer,
          $$MaintenanceTasksTableCreateCompanionBuilder,
          $$MaintenanceTasksTableUpdateCompanionBuilder,
          (MaintenanceTask, $$MaintenanceTasksTableReferences),
          MaintenanceTask,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$MaintenanceTasksTableTableManager(_$AppDatabase db, $MaintenanceTasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$MaintenanceTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$MaintenanceTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$MaintenanceTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vehicleId = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<String?> customName = const Value.absent(),
                Value<int?> intervalKm = const Value.absent(),
                Value<int?> intervalMonths = const Value.absent(),
                Value<double?> lastDoneKm = const Value.absent(),
                Value<DateTime?> lastDoneAt = const Value.absent(),
              }) => MaintenanceTasksCompanion(
                id: id,
                vehicleId: vehicleId,
                key: key,
                customName: customName,
                intervalKm: intervalKm,
                intervalMonths: intervalMonths,
                lastDoneKm: lastDoneKm,
                lastDoneAt: lastDoneAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vehicleId,
                required String key,
                Value<String?> customName = const Value.absent(),
                Value<int?> intervalKm = const Value.absent(),
                Value<int?> intervalMonths = const Value.absent(),
                Value<double?> lastDoneKm = const Value.absent(),
                Value<DateTime?> lastDoneAt = const Value.absent(),
              }) => MaintenanceTasksCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                key: key,
                customName: customName,
                intervalKm: intervalKm,
                intervalMonths: intervalMonths,
                lastDoneKm: lastDoneKm,
                lastDoneAt: lastDoneAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MaintenanceTasksTable, MaintenanceTask>(table),
                  $$MaintenanceTasksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $$MaintenanceTasksTableReferences._vehicleIdTable(db),
                        referencedColumn: $$MaintenanceTasksTableReferences._vehicleIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MaintenanceTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MaintenanceTasksTable,
      MaintenanceTask,
      $$MaintenanceTasksTableFilterComposer,
      $$MaintenanceTasksTableOrderingComposer,
      $$MaintenanceTasksTableAnnotationComposer,
      $$MaintenanceTasksTableCreateCompanionBuilder,
      $$MaintenanceTasksTableUpdateCompanionBuilder,
      (MaintenanceTask, $$MaintenanceTasksTableReferences),
      MaintenanceTask,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$ServiceRecordsTableCreateCompanionBuilder = ServiceRecordsCompanion Function({
  Value<int> id,
  required int vehicleId,
  Value<String?> taskKey,
  required DateTime at,
  required double odometerKm,
  Value<double> cost,
  Value<String> notes,
});
typedef $$ServiceRecordsTableUpdateCompanionBuilder = ServiceRecordsCompanion Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<String?> taskKey,
  Value<DateTime> at,
  Value<double> odometerKm,
  Value<double> cost,
  Value<String> notes,
});

final class $$ServiceRecordsTableReferences extends BaseReferences<_$AppDatabase, $ServiceRecordsTable, ServiceRecord> {
  $$ServiceRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('service_records__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<int>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager($_db, $_db.vehicles).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ServiceRecordsTableFilterComposer extends Composer<_$AppDatabase, $ServiceRecordsTable> {
  $$ServiceRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get taskKey =>
      $composableBuilder(column: $table.taskKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get odometerKm =>
      $composableBuilder(column: $table.odometerKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get cost => $composableBuilder(column: $table.cost, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnFilters(column));

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceRecordsTableOrderingComposer extends Composer<_$AppDatabase, $ServiceRecordsTable> {
  $$ServiceRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get taskKey =>
      $composableBuilder(column: $table.taskKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get odometerKm =>
      $composableBuilder(column: $table.odometerKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get cost =>
      $composableBuilder(column: $table.cost, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnOrderings(column));

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceRecordsTableAnnotationComposer extends Composer<_$AppDatabase, $ServiceRecordsTable> {
  $$ServiceRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get taskKey => $composableBuilder(column: $table.taskKey, builder: (column) => column);

  GeneratedColumn<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<double> get odometerKm => $composableBuilder(column: $table.odometerKm, builder: (column) => column);

  GeneratedColumn<double> get cost => $composableBuilder(column: $table.cost, builder: (column) => column);

  GeneratedColumn<String> get notes => $composableBuilder(column: $table.notes, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ServiceRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServiceRecordsTable,
          ServiceRecord,
          $$ServiceRecordsTableFilterComposer,
          $$ServiceRecordsTableOrderingComposer,
          $$ServiceRecordsTableAnnotationComposer,
          $$ServiceRecordsTableCreateCompanionBuilder,
          $$ServiceRecordsTableUpdateCompanionBuilder,
          (ServiceRecord, $$ServiceRecordsTableReferences),
          ServiceRecord,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$ServiceRecordsTableTableManager(_$AppDatabase db, $ServiceRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ServiceRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ServiceRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ServiceRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vehicleId = const Value.absent(),
                Value<String?> taskKey = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<double> odometerKm = const Value.absent(),
                Value<double> cost = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => ServiceRecordsCompanion(
                id: id,
                vehicleId: vehicleId,
                taskKey: taskKey,
                at: at,
                odometerKm: odometerKm,
                cost: cost,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vehicleId,
                Value<String?> taskKey = const Value.absent(),
                required DateTime at,
                required double odometerKm,
                Value<double> cost = const Value.absent(),
                Value<String> notes = const Value.absent(),
              }) => ServiceRecordsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                taskKey: taskKey,
                at: at,
                odometerKm: odometerKm,
                cost: cost,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ServiceRecordsTable, ServiceRecord>(table),
                  $$ServiceRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $$ServiceRecordsTableReferences._vehicleIdTable(db),
                        referencedColumn: $$ServiceRecordsTableReferences._vehicleIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ServiceRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServiceRecordsTable,
      ServiceRecord,
      $$ServiceRecordsTableFilterComposer,
      $$ServiceRecordsTableOrderingComposer,
      $$ServiceRecordsTableAnnotationComposer,
      $$ServiceRecordsTableCreateCompanionBuilder,
      $$ServiceRecordsTableUpdateCompanionBuilder,
      (ServiceRecord, $$ServiceRecordsTableReferences),
      ServiceRecord,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$FuelLogsTableCreateCompanionBuilder = FuelLogsCompanion Function({
  Value<int> id,
  required int vehicleId,
  required DateTime at,
  required double odometerKm,
  required double liters,
  required double totalCost,
  Value<bool> fullTank,
  Value<double?> estimatedL,
});
typedef $$FuelLogsTableUpdateCompanionBuilder = FuelLogsCompanion Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<DateTime> at,
  Value<double> odometerKm,
  Value<double> liters,
  Value<double> totalCost,
  Value<bool> fullTank,
  Value<double?> estimatedL,
});

final class $$FuelLogsTableReferences extends BaseReferences<_$AppDatabase, $FuelLogsTable, FuelLog> {
  $$FuelLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('fuel_logs__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<int>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager($_db, $_db.vehicles).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$FuelLogsTableFilterComposer extends Composer<_$AppDatabase, $FuelLogsTable> {
  $$FuelLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get odometerKm =>
      $composableBuilder(column: $table.odometerKm, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get liters =>
      $composableBuilder(column: $table.liters, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalCost =>
      $composableBuilder(column: $table.totalCost, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get fullTank =>
      $composableBuilder(column: $table.fullTank, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get estimatedL =>
      $composableBuilder(column: $table.estimatedL, builder: (column) => ColumnFilters(column));

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FuelLogsTableOrderingComposer extends Composer<_$AppDatabase, $FuelLogsTable> {
  $$FuelLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get odometerKm =>
      $composableBuilder(column: $table.odometerKm, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get liters =>
      $composableBuilder(column: $table.liters, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalCost =>
      $composableBuilder(column: $table.totalCost, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get fullTank =>
      $composableBuilder(column: $table.fullTank, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get estimatedL =>
      $composableBuilder(column: $table.estimatedL, builder: (column) => ColumnOrderings(column));

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FuelLogsTableAnnotationComposer extends Composer<_$AppDatabase, $FuelLogsTable> {
  $$FuelLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<double> get odometerKm => $composableBuilder(column: $table.odometerKm, builder: (column) => column);

  GeneratedColumn<double> get liters => $composableBuilder(column: $table.liters, builder: (column) => column);

  GeneratedColumn<double> get totalCost => $composableBuilder(column: $table.totalCost, builder: (column) => column);

  GeneratedColumn<bool> get fullTank => $composableBuilder(column: $table.fullTank, builder: (column) => column);

  GeneratedColumn<double> get estimatedL => $composableBuilder(column: $table.estimatedL, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FuelLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FuelLogsTable,
          FuelLog,
          $$FuelLogsTableFilterComposer,
          $$FuelLogsTableOrderingComposer,
          $$FuelLogsTableAnnotationComposer,
          $$FuelLogsTableCreateCompanionBuilder,
          $$FuelLogsTableUpdateCompanionBuilder,
          (FuelLog, $$FuelLogsTableReferences),
          FuelLog,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$FuelLogsTableTableManager(_$AppDatabase db, $FuelLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$FuelLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$FuelLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$FuelLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> vehicleId = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
                Value<double> odometerKm = const Value.absent(),
                Value<double> liters = const Value.absent(),
                Value<double> totalCost = const Value.absent(),
                Value<bool> fullTank = const Value.absent(),
                Value<double?> estimatedL = const Value.absent(),
              }) => FuelLogsCompanion(
                id: id,
                vehicleId: vehicleId,
                at: at,
                odometerKm: odometerKm,
                liters: liters,
                totalCost: totalCost,
                fullTank: fullTank,
                estimatedL: estimatedL,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vehicleId,
                required DateTime at,
                required double odometerKm,
                required double liters,
                required double totalCost,
                Value<bool> fullTank = const Value.absent(),
                Value<double?> estimatedL = const Value.absent(),
              }) => FuelLogsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                at: at,
                odometerKm: odometerKm,
                liters: liters,
                totalCost: totalCost,
                fullTank: fullTank,
                estimatedL: estimatedL,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$FuelLogsTable, FuelLog>(table), $$FuelLogsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $$FuelLogsTableReferences._vehicleIdTable(db),
                        referencedColumn: $$FuelLogsTableReferences._vehicleIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FuelLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FuelLogsTable,
      FuelLog,
      $$FuelLogsTableFilterComposer,
      $$FuelLogsTableOrderingComposer,
      $$FuelLogsTableAnnotationComposer,
      $$FuelLogsTableCreateCompanionBuilder,
      $$FuelLogsTableUpdateCompanionBuilder,
      (FuelLog, $$FuelLogsTableReferences),
      FuelLog,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$EngineStartsTableCreateCompanionBuilder = EngineStartsCompanion Function({
  Value<int> id,
  required int vehicleId,
  required DateTime at,
  Value<double?> crankV,
  Value<double?> restV,
  Value<int?> offS,
});
typedef $$EngineStartsTableUpdateCompanionBuilder = EngineStartsCompanion Function({
  Value<int> id,
  Value<int> vehicleId,
  Value<DateTime> at,
  Value<double?> crankV,
  Value<double?> restV,
  Value<int?> offS,
});

final class $$EngineStartsTableReferences extends BaseReferences<_$AppDatabase, $EngineStartsTable, EngineStart> {
  $$EngineStartsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $VehiclesTable _vehicleIdTable(_$AppDatabase db) =>
      db.vehicles.createAlias('engine_starts__vehicle_id__vehicles__id');

  $$VehiclesTableProcessedTableManager get vehicleId {
    final $_column = $_itemColumn<int>('vehicle_id')!;

    final manager = $$VehiclesTableTableManager($_db, $_db.vehicles).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vehicleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$EngineStartsTableFilterComposer extends Composer<_$AppDatabase, $EngineStartsTable> {
  $$EngineStartsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get crankV =>
      $composableBuilder(column: $table.crankV, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get restV =>
      $composableBuilder(column: $table.restV, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get offS => $composableBuilder(column: $table.offS, builder: (column) => ColumnFilters(column));

  $$VehiclesTableFilterComposer get vehicleId {
    final $$VehiclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableFilterComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EngineStartsTableOrderingComposer extends Composer<_$AppDatabase, $EngineStartsTable> {
  $$EngineStartsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get crankV =>
      $composableBuilder(column: $table.crankV, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get restV =>
      $composableBuilder(column: $table.restV, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get offS =>
      $composableBuilder(column: $table.offS, builder: (column) => ColumnOrderings(column));

  $$VehiclesTableOrderingComposer get vehicleId {
    final $$VehiclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableOrderingComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EngineStartsTableAnnotationComposer extends Composer<_$AppDatabase, $EngineStartsTable> {
  $$EngineStartsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get at => $composableBuilder(column: $table.at, builder: (column) => column);

  GeneratedColumn<double> get crankV => $composableBuilder(column: $table.crankV, builder: (column) => column);

  GeneratedColumn<double> get restV => $composableBuilder(column: $table.restV, builder: (column) => column);

  GeneratedColumn<int> get offS => $composableBuilder(column: $table.offS, builder: (column) => column);

  $$VehiclesTableAnnotationComposer get vehicleId {
    final $$VehiclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vehicleId,
      referencedTable: $db.vehicles,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$VehiclesTableAnnotationComposer(
            $db: $db,
            $table: $db.vehicles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EngineStartsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EngineStartsTable,
          EngineStart,
          $$EngineStartsTableFilterComposer,
          $$EngineStartsTableOrderingComposer,
          $$EngineStartsTableAnnotationComposer,
          $$EngineStartsTableCreateCompanionBuilder,
          $$EngineStartsTableUpdateCompanionBuilder,
          (EngineStart, $$EngineStartsTableReferences),
          EngineStart,
          PrefetchHooks Function({bool vehicleId})
        > {
  $$EngineStartsTableTableManager(_$AppDatabase db, $EngineStartsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$EngineStartsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$EngineStartsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$EngineStartsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> vehicleId = const Value.absent(),
            Value<DateTime> at = const Value.absent(),
            Value<double?> crankV = const Value.absent(),
            Value<double?> restV = const Value.absent(),
            Value<int?> offS = const Value.absent(),
          }) => EngineStartsCompanion(id: id, vehicleId: vehicleId, at: at, crankV: crankV, restV: restV, offS: offS),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int vehicleId,
                required DateTime at,
                Value<double?> crankV = const Value.absent(),
                Value<double?> restV = const Value.absent(),
                Value<int?> offS = const Value.absent(),
              }) => EngineStartsCompanion.insert(
                id: id,
                vehicleId: vehicleId,
                at: at,
                crankV: crankV,
                restV: restV,
                offS: offS,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable<$EngineStartsTable, EngineStart>(table), $$EngineStartsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({vehicleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (vehicleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.vehicleId,
                        referencedTable: $$EngineStartsTableReferences._vehicleIdTable(db),
                        referencedColumn: $$EngineStartsTableReferences._vehicleIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EngineStartsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EngineStartsTable,
      EngineStart,
      $$EngineStartsTableFilterComposer,
      $$EngineStartsTableOrderingComposer,
      $$EngineStartsTableAnnotationComposer,
      $$EngineStartsTableCreateCompanionBuilder,
      $$EngineStartsTableUpdateCompanionBuilder,
      (EngineStart, $$EngineStartsTableReferences),
      EngineStart,
      PrefetchHooks Function({bool vehicleId})
    >;
typedef $$KvSettingsTableCreateCompanionBuilder = KvSettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$KvSettingsTableUpdateCompanionBuilder = KvSettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$KvSettingsTableFilterComposer extends Composer<_$AppDatabase, $KvSettingsTable> {
  $$KvSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => ColumnFilters(column));
}

class $$KvSettingsTableOrderingComposer extends Composer<_$AppDatabase, $KvSettingsTable> {
  $$KvSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$KvSettingsTableAnnotationComposer extends Composer<_$AppDatabase, $KvSettingsTable> {
  $$KvSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key => $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value => $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$KvSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KvSettingsTable,
          KvSetting,
          $$KvSettingsTableFilterComposer,
          $$KvSettingsTableOrderingComposer,
          $$KvSettingsTableAnnotationComposer,
          $$KvSettingsTableCreateCompanionBuilder,
          $$KvSettingsTableUpdateCompanionBuilder,
          (KvSetting, BaseReferences<_$AppDatabase, $KvSettingsTable, KvSetting>),
          KvSetting,
          PrefetchHooks Function()
        > {
  $$KvSettingsTableTableManager(_$AppDatabase db, $KvSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$KvSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$KvSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$KvSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => KvSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => KvSettingsCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KvSettingsTable, KvSetting>(table),
                  BaseReferences<_$AppDatabase, $KvSettingsTable, KvSetting>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KvSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KvSettingsTable,
      KvSetting,
      $$KvSettingsTableFilterComposer,
      $$KvSettingsTableOrderingComposer,
      $$KvSettingsTableAnnotationComposer,
      $$KvSettingsTableCreateCompanionBuilder,
      $$KvSettingsTableUpdateCompanionBuilder,
      (KvSetting, BaseReferences<_$AppDatabase, $KvSettingsTable, KvSetting>),
      KvSetting,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$VehiclesTableTableManager get vehicles => $$VehiclesTableTableManager(_db, _db.vehicles);
  $$SamplesTableTableManager get samples => $$SamplesTableTableManager(_db, _db.samples);
  $$DeviceEventsTableTableManager get deviceEvents => $$DeviceEventsTableTableManager(_db, _db.deviceEvents);
  $$TripsTableTableManager get trips => $$TripsTableTableManager(_db, _db.trips);
  $$DtcReadingsTableTableManager get dtcReadings => $$DtcReadingsTableTableManager(_db, _db.dtcReadings);
  $$AlertsTableTableManager get alerts => $$AlertsTableTableManager(_db, _db.alerts);
  $$MaintenanceTasksTableTableManager get maintenanceTasks =>
      $$MaintenanceTasksTableTableManager(_db, _db.maintenanceTasks);
  $$ServiceRecordsTableTableManager get serviceRecords => $$ServiceRecordsTableTableManager(_db, _db.serviceRecords);
  $$FuelLogsTableTableManager get fuelLogs => $$FuelLogsTableTableManager(_db, _db.fuelLogs);
  $$EngineStartsTableTableManager get engineStarts => $$EngineStartsTableTableManager(_db, _db.engineStarts);
  $$KvSettingsTableTableManager get kvSettings => $$KvSettingsTableTableManager(_db, _db.kvSettings);
}
