// This is a generated file - do not edit.
//
// Generated from logbox.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Catálogo de eventos (§7.5).
class EventType extends $pb.ProtobufEnum {
  static const EventType EVENT_UNKNOWN = EventType._(0, _omitEnumNames ? '' : 'EVENT_UNKNOWN');
  static const EventType TRIP_START = EventType._(1, _omitEnumNames ? '' : 'TRIP_START');
  static const EventType TRIP_END = EventType._(2, _omitEnumNames ? '' : 'TRIP_END');
  static const EventType ENGINE_START = EventType._(3, _omitEnumNames ? '' : 'ENGINE_START');
  static const EventType HARSH_ACCEL = EventType._(4, _omitEnumNames ? '' : 'HARSH_ACCEL');
  static const EventType HARSH_BRAKE = EventType._(5, _omitEnumNames ? '' : 'HARSH_BRAKE');
  static const EventType OVERSPEED_START = EventType._(6, _omitEnumNames ? '' : 'OVERSPEED_START');
  static const EventType OVERSPEED_END = EventType._(7, _omitEnumNames ? '' : 'OVERSPEED_END');
  static const EventType COLD_HIGH_RPM = EventType._(8, _omitEnumNames ? '' : 'COLD_HIGH_RPM');
  static const EventType IDLE_LONG = EventType._(9, _omitEnumNames ? '' : 'IDLE_LONG');
  static const EventType DTC_NEW = EventType._(10, _omitEnumNames ? '' : 'DTC_NEW');
  static const EventType DTC_CLEARED = EventType._(11, _omitEnumNames ? '' : 'DTC_CLEARED');
  static const EventType MIL_ON = EventType._(12, _omitEnumNames ? '' : 'MIL_ON');
  static const EventType MIL_OFF = EventType._(13, _omitEnumNames ? '' : 'MIL_OFF');
  static const EventType ALERT_RAISED = EventType._(14, _omitEnumNames ? '' : 'ALERT_RAISED');
  static const EventType ALERT_CLEARED = EventType._(15, _omitEnumNames ? '' : 'ALERT_CLEARED');
  static const EventType LOW_BATTERY = EventType._(16, _omitEnumNames ? '' : 'LOW_BATTERY');
  static const EventType POWER_LOSS = EventType._(17, _omitEnumNames ? '' : 'POWER_LOSS');
  static const EventType IMPACT = EventType._(18, _omitEnumNames ? '' : 'IMPACT');
  static const EventType GEOFENCE_ENTER = EventType._(19, _omitEnumNames ? '' : 'GEOFENCE_ENTER');
  static const EventType GEOFENCE_EXIT = EventType._(20, _omitEnumNames ? '' : 'GEOFENCE_EXIT');
  static const EventType DEVICE_BOOT = EventType._(21, _omitEnumNames ? '' : 'DEVICE_BOOT');
  static const EventType FW_UPDATED = EventType._(22, _omitEnumNames ? '' : 'FW_UPDATED');

  static const $core.List<EventType> values = <EventType>[
    EVENT_UNKNOWN,
    TRIP_START,
    TRIP_END,
    ENGINE_START,
    HARSH_ACCEL,
    HARSH_BRAKE,
    OVERSPEED_START,
    OVERSPEED_END,
    COLD_HIGH_RPM,
    IDLE_LONG,
    DTC_NEW,
    DTC_CLEARED,
    MIL_ON,
    MIL_OFF,
    ALERT_RAISED,
    ALERT_CLEARED,
    LOW_BATTERY,
    POWER_LOSS,
    IMPACT,
    GEOFENCE_ENTER,
    GEOFENCE_EXIT,
    DEVICE_BOOT,
    FW_UPDATED,
  ];

  static final $core.List<EventType?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 22);
  static EventType? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const EventType._(super.value, super.name);
}

class Severity extends $pb.ProtobufEnum {
  static const Severity INFO = Severity._(0, _omitEnumNames ? '' : 'INFO');
  static const Severity LOW = Severity._(1, _omitEnumNames ? '' : 'LOW');
  static const Severity MEDIUM = Severity._(2, _omitEnumNames ? '' : 'MEDIUM');
  static const Severity HIGH = Severity._(3, _omitEnumNames ? '' : 'HIGH');
  static const Severity CRITICAL = Severity._(4, _omitEnumNames ? '' : 'CRITICAL');

  static const $core.List<Severity> values = <Severity>[
    INFO,
    LOW,
    MEDIUM,
    HIGH,
    CRITICAL,
  ];

  static final $core.List<Severity?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 4);
  static Severity? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Severity._(super.value, super.name);
}

class Status extends $pb.ProtobufEnum {
  static const Status OK = Status._(0, _omitEnumNames ? '' : 'OK');
  static const Status ERROR = Status._(1, _omitEnumNames ? '' : 'ERROR');
  static const Status NOT_SUPPORTED = Status._(2, _omitEnumNames ? '' : 'NOT_SUPPORTED');
  static const Status BUSY = Status._(3, _omitEnumNames ? '' : 'BUSY');
  static const Status ECU_ASLEEP = Status._(4, _omitEnumNames ? '' : 'ECU_ASLEEP');

  static const $core.List<Status> values = <Status>[
    OK,
    ERROR,
    NOT_SUPPORTED,
    BUSY,
    ECU_ASLEEP,
  ];

  static final $core.List<Status?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 4);
  static Status? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Status._(super.value, super.name);
}

class Command_Type extends $pb.ProtobufEnum {
  static const Command_Type PING = Command_Type._(0, _omitEnumNames ? '' : 'PING');
  static const Command_Type SET_TIME = Command_Type._(1, _omitEnumNames ? '' : 'SET_TIME');
  static const Command_Type READ_DTC = Command_Type._(2, _omitEnumNames ? '' : 'READ_DTC');
  static const Command_Type CLEAR_DTC = Command_Type._(3, _omitEnumNames ? '' : 'CLEAR_DTC');
  static const Command_Type READ_FREEZE_FRAME = Command_Type._(4, _omitEnumNames ? '' : 'READ_FREEZE_FRAME');
  static const Command_Type READ_READINESS = Command_Type._(5, _omitEnumNames ? '' : 'READ_READINESS');
  static const Command_Type FETCH_LOG = Command_Type._(6, _omitEnumNames ? '' : 'FETCH_LOG');
  static const Command_Type ACK_LOG = Command_Type._(7, _omitEnumNames ? '' : 'ACK_LOG');
  static const Command_Type SET_CONFIG = Command_Type._(8, _omitEnumNames ? '' : 'SET_CONFIG');
  static const Command_Type OTA_BEGIN = Command_Type._(9, _omitEnumNames ? '' : 'OTA_BEGIN');
  static const Command_Type OTA_END = Command_Type._(10, _omitEnumNames ? '' : 'OTA_END');
  static const Command_Type REBOOT = Command_Type._(11, _omitEnumNames ? '' : 'REBOOT');
  static const Command_Type WIFI_PANEL = Command_Type._(12, _omitEnumNames ? '' : 'WIFI_PANEL');

  static const $core.List<Command_Type> values = <Command_Type>[
    PING,
    SET_TIME,
    READ_DTC,
    CLEAR_DTC,
    READ_FREEZE_FRAME,
    READ_READINESS,
    FETCH_LOG,
    ACK_LOG,
    SET_CONFIG,
    OTA_BEGIN,
    OTA_END,
    REBOOT,
    WIFI_PANEL,
  ];

  static final $core.List<Command_Type?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 12);
  static Command_Type? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Command_Type._(super.value, super.name);
}

class DtcCode_Kind extends $pb.ProtobufEnum {
  static const DtcCode_Kind STORED = DtcCode_Kind._(0, _omitEnumNames ? '' : 'STORED');
  static const DtcCode_Kind PENDING = DtcCode_Kind._(1, _omitEnumNames ? '' : 'PENDING');
  static const DtcCode_Kind PERMANENT = DtcCode_Kind._(2, _omitEnumNames ? '' : 'PERMANENT');

  static const $core.List<DtcCode_Kind> values = <DtcCode_Kind>[
    STORED,
    PENDING,
    PERMANENT,
  ];

  static final $core.List<DtcCode_Kind?> _byValue = $pb.ProtobufEnum.$_initByValueList(values, 2);
  static DtcCode_Kind? valueOf($core.int value) => value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DtcCode_Kind._(super.value, super.name);
}

const $core.bool _omitEnumNames = $core.bool.fromEnvironment('protobuf.omit_enum_names');
