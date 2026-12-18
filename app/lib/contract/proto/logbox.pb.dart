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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'logbox.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'logbox.pbenum.dart';

class SignalValue extends $pb.GeneratedMessage {
  factory SignalValue({
    $core.int? id,
    $core.int? raw,
  }) {
    final result = SignalValue._();
    if (id != null) result.id = id;
    if (raw != null) result.raw = raw;
    return result;
  }

  SignalValue._();

  factory SignalValue.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SignalValue()..mergeFromBuffer(data, registry);
  factory SignalValue.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SignalValue()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SignalValue',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: SignalValue.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'raw', fieldType: $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SignalValue clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SignalValue copyWith(void Function(SignalValue) updates) =>
      super.copyWith((message) => updates(message as SignalValue)) as SignalValue;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SignalValue() / SignalValue.new instead')
  static SignalValue create() => SignalValue._();
  static $pb.GeneratedMessage $_createMessage() => SignalValue._();
  @$core.override
  SignalValue createEmptyInstance() => SignalValue._();
  @$core.pragma('dart2js:noInline')
  static SignalValue getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SignalValue>(SignalValue.$_createMessage);
  static SignalValue? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get raw => $_getIZ(1);
  @$pb.TagNumber(2)
  set raw($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRaw() => $_has(1);
  @$pb.TagNumber(2)
  void clearRaw() => $_clearField(2);
}

class LiveFrame extends $pb.GeneratedMessage {
  factory LiveFrame({
    $core.int? seq,
    $fixnum.Int64? epochMs,
    $core.int? uptimeMs,
    $core.Iterable<SignalValue>? values,
  }) {
    final result = LiveFrame._();
    if (seq != null) result.seq = seq;
    if (epochMs != null) result.epochMs = epochMs;
    if (uptimeMs != null) result.uptimeMs = uptimeMs;
    if (values != null) result.values.addAll(values);
    return result;
  }

  LiveFrame._();

  factory LiveFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LiveFrame()..mergeFromBuffer(data, registry);
  factory LiveFrame.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LiveFrame()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'LiveFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: LiveFrame.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'seq', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'epochMs', $pb.PbFieldType.OU6, defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(3, _omitFieldNames ? '' : 'uptimeMs', fieldType: $pb.PbFieldType.OU3)
    ..pPM<SignalValue>(4, _omitFieldNames ? '' : 'values', subBuilder: SignalValue.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LiveFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LiveFrame copyWith(void Function(LiveFrame) updates) =>
      super.copyWith((message) => updates(message as LiveFrame)) as LiveFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LiveFrame() / LiveFrame.new instead')
  static LiveFrame create() => LiveFrame._();
  static $pb.GeneratedMessage $_createMessage() => LiveFrame._();
  @$core.override
  LiveFrame createEmptyInstance() => LiveFrame._();
  @$core.pragma('dart2js:noInline')
  static LiveFrame getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LiveFrame>(LiveFrame.$_createMessage);
  static LiveFrame? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get seq => $_getIZ(0);
  @$pb.TagNumber(1)
  set seq($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSeq() => $_has(0);
  @$pb.TagNumber(1)
  void clearSeq() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get epochMs => $_getI64(1);
  @$pb.TagNumber(2)
  set epochMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEpochMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearEpochMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get uptimeMs => $_getIZ(2);
  @$pb.TagNumber(3)
  set uptimeMs($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUptimeMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearUptimeMs() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<SignalValue> get values => $_getList(3);
}

class Event extends $pb.GeneratedMessage {
  factory Event({
    $core.int? seq,
    $fixnum.Int64? epochMs,
    EventType? type,
    Severity? severity,
    $core.String? ruleId,
    $core.Iterable<SignalValue>? snapshot,
    $core.String? detail,
    $core.int? uptimeMs,
  }) {
    final result = Event._();
    if (seq != null) result.seq = seq;
    if (epochMs != null) result.epochMs = epochMs;
    if (type != null) result.type = type;
    if (severity != null) result.severity = severity;
    if (ruleId != null) result.ruleId = ruleId;
    if (snapshot != null) result.snapshot.addAll(snapshot);
    if (detail != null) result.detail = detail;
    if (uptimeMs != null) result.uptimeMs = uptimeMs;
    return result;
  }

  Event._();

  factory Event.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Event()..mergeFromBuffer(data, registry);
  factory Event.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Event()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Event',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'), createEmptyInstance: Event.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'seq', fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'epochMs', $pb.PbFieldType.OU6, defaultOrMaker: $fixnum.Int64.ZERO)
    ..aE<EventType>(3, _omitFieldNames ? '' : 'type', enumValues: EventType.values)
    ..aE<Severity>(4, _omitFieldNames ? '' : 'severity', enumValues: Severity.values)
    ..aOS(5, _omitFieldNames ? '' : 'ruleId')
    ..pPM<SignalValue>(6, _omitFieldNames ? '' : 'snapshot', subBuilder: SignalValue.$_createMessage)
    ..aOS(7, _omitFieldNames ? '' : 'detail')
    ..aI(8, _omitFieldNames ? '' : 'uptimeMs', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Event clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Event copyWith(void Function(Event) updates) => super.copyWith((message) => updates(message as Event)) as Event;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Event() / Event.new instead')
  static Event create() => Event._();
  static $pb.GeneratedMessage $_createMessage() => Event._();
  @$core.override
  Event createEmptyInstance() => Event._();
  @$core.pragma('dart2js:noInline')
  static Event getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Event>(Event.$_createMessage);
  static Event? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get seq => $_getIZ(0);
  @$pb.TagNumber(1)
  set seq($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSeq() => $_has(0);
  @$pb.TagNumber(1)
  void clearSeq() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get epochMs => $_getI64(1);
  @$pb.TagNumber(2)
  set epochMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEpochMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearEpochMs() => $_clearField(2);

  @$pb.TagNumber(3)
  EventType get type => $_getN(2);
  @$pb.TagNumber(3)
  set type(EventType value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasType() => $_has(2);
  @$pb.TagNumber(3)
  void clearType() => $_clearField(3);

  @$pb.TagNumber(4)
  Severity get severity => $_getN(3);
  @$pb.TagNumber(4)
  set severity(Severity value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSeverity() => $_has(3);
  @$pb.TagNumber(4)
  void clearSeverity() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get ruleId => $_getSZ(4);
  @$pb.TagNumber(5)
  set ruleId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRuleId() => $_has(4);
  @$pb.TagNumber(5)
  void clearRuleId() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<SignalValue> get snapshot => $_getList(5);

  @$pb.TagNumber(7)
  $core.String get detail => $_getSZ(6);
  @$pb.TagNumber(7)
  set detail($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDetail() => $_has(6);
  @$pb.TagNumber(7)
  void clearDetail() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get uptimeMs => $_getIZ(7);
  @$pb.TagNumber(8)
  set uptimeMs($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasUptimeMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearUptimeMs() => $_clearField(8);
}

class Command extends $pb.GeneratedMessage {
  factory Command({
    $core.int? id,
    Command_Type? type,
    $fixnum.Int64? argU64,
    $core.List<$core.int>? payload,
  }) {
    final result = Command._();
    if (id != null) result.id = id;
    if (type != null) result.type = type;
    if (argU64 != null) result.argU64 = argU64;
    if (payload != null) result.payload = payload;
    return result;
  }

  Command._();

  factory Command.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Command()..mergeFromBuffer(data, registry);
  factory Command.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Command()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Command',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: Command.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aE<Command_Type>(2, _omitFieldNames ? '' : 'type', enumValues: Command_Type.values)
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'argU64', $pb.PbFieldType.OU6, defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.List<$core.int>>(4, _omitFieldNames ? '' : 'payload', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Command clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Command copyWith(void Function(Command) updates) =>
      super.copyWith((message) => updates(message as Command)) as Command;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Command() / Command.new instead')
  static Command create() => Command._();
  static $pb.GeneratedMessage $_createMessage() => Command._();
  @$core.override
  Command createEmptyInstance() => Command._();
  @$core.pragma('dart2js:noInline')
  static Command getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Command>(Command.$_createMessage);
  static Command? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  Command_Type get type => $_getN(1);
  @$pb.TagNumber(2)
  set type(Command_Type value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasType() => $_has(1);
  @$pb.TagNumber(2)
  void clearType() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get argU64 => $_getI64(2);
  @$pb.TagNumber(3)
  set argU64($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasArgU64() => $_has(2);
  @$pb.TagNumber(3)
  void clearArgU64() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get payload => $_getN(3);
  @$pb.TagNumber(4)
  set payload($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPayload() => $_has(3);
  @$pb.TagNumber(4)
  void clearPayload() => $_clearField(4);
}

class CommandResponse extends $pb.GeneratedMessage {
  factory CommandResponse({
    $core.int? id,
    Status? status,
    $core.List<$core.int>? payload,
    $core.String? message,
  }) {
    final result = CommandResponse._();
    if (id != null) result.id = id;
    if (status != null) result.status = status;
    if (payload != null) result.payload = payload;
    if (message != null) result.message = message;
    return result;
  }

  CommandResponse._();

  factory CommandResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommandResponse()..mergeFromBuffer(data, registry);
  factory CommandResponse.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommandResponse()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CommandResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: CommandResponse.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'id', fieldType: $pb.PbFieldType.OU3)
    ..aE<Status>(2, _omitFieldNames ? '' : 'status', enumValues: Status.values)
    ..a<$core.List<$core.int>>(3, _omitFieldNames ? '' : 'payload', $pb.PbFieldType.OY)
    ..aOS(4, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommandResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommandResponse copyWith(void Function(CommandResponse) updates) =>
      super.copyWith((message) => updates(message as CommandResponse)) as CommandResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CommandResponse() / CommandResponse.new instead')
  static CommandResponse create() => CommandResponse._();
  static $pb.GeneratedMessage $_createMessage() => CommandResponse._();
  @$core.override
  CommandResponse createEmptyInstance() => CommandResponse._();
  @$core.pragma('dart2js:noInline')
  static CommandResponse getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CommandResponse>(CommandResponse.$_createMessage);
  static CommandResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get id => $_getIZ(0);
  @$pb.TagNumber(1)
  set id($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  Status get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(Status value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get payload => $_getN(2);
  @$pb.TagNumber(3)
  set payload($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPayload() => $_has(2);
  @$pb.TagNumber(3)
  void clearPayload() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get message => $_getSZ(3);
  @$pb.TagNumber(4)
  set message($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMessage() => $_has(3);
  @$pb.TagNumber(4)
  void clearMessage() => $_clearField(4);
}

/// Contenido de la característica DeviceInfo.
class DeviceInfo extends $pb.GeneratedMessage {
  factory DeviceInfo({
    $core.String? deviceId,
    $core.String? fwVersion,
    $core.String? hwRev,
    $core.int? obdProtocol,
    $core.Iterable<$core.int>? supportedSignals,
    $core.bool? elmConnected,
    $core.bool? ecuAwake,
    $core.int? schemaVersion,
    $core.String? elmVersion,
  }) {
    final result = DeviceInfo._();
    if (deviceId != null) result.deviceId = deviceId;
    if (fwVersion != null) result.fwVersion = fwVersion;
    if (hwRev != null) result.hwRev = hwRev;
    if (obdProtocol != null) result.obdProtocol = obdProtocol;
    if (supportedSignals != null) result.supportedSignals.addAll(supportedSignals);
    if (elmConnected != null) result.elmConnected = elmConnected;
    if (ecuAwake != null) result.ecuAwake = ecuAwake;
    if (schemaVersion != null) result.schemaVersion = schemaVersion;
    if (elmVersion != null) result.elmVersion = elmVersion;
    return result;
  }

  DeviceInfo._();

  factory DeviceInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceInfo()..mergeFromBuffer(data, registry);
  factory DeviceInfo.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeviceInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: DeviceInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'deviceId')
    ..aOS(2, _omitFieldNames ? '' : 'fwVersion')
    ..aOS(3, _omitFieldNames ? '' : 'hwRev')
    ..aI(4, _omitFieldNames ? '' : 'obdProtocol', fieldType: $pb.PbFieldType.OU3)
    ..p<$core.int>(5, _omitFieldNames ? '' : 'supportedSignals', $pb.PbFieldType.KU3)
    ..aOB(6, _omitFieldNames ? '' : 'elmConnected')
    ..aOB(7, _omitFieldNames ? '' : 'ecuAwake')
    ..aI(8, _omitFieldNames ? '' : 'schemaVersion', fieldType: $pb.PbFieldType.OU3)
    ..aOS(9, _omitFieldNames ? '' : 'elmVersion')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceInfo copyWith(void Function(DeviceInfo) updates) =>
      super.copyWith((message) => updates(message as DeviceInfo)) as DeviceInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceInfo() / DeviceInfo.new instead')
  static DeviceInfo create() => DeviceInfo._();
  static $pb.GeneratedMessage $_createMessage() => DeviceInfo._();
  @$core.override
  DeviceInfo createEmptyInstance() => DeviceInfo._();
  @$core.pragma('dart2js:noInline')
  static DeviceInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceInfo>(DeviceInfo.$_createMessage);
  static DeviceInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get deviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set deviceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get fwVersion => $_getSZ(1);
  @$pb.TagNumber(2)
  set fwVersion($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFwVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearFwVersion() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get hwRev => $_getSZ(2);
  @$pb.TagNumber(3)
  set hwRev($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHwRev() => $_has(2);
  @$pb.TagNumber(3)
  void clearHwRev() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get obdProtocol => $_getIZ(3);
  @$pb.TagNumber(4)
  set obdProtocol($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasObdProtocol() => $_has(3);
  @$pb.TagNumber(4)
  void clearObdProtocol() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.int> get supportedSignals => $_getList(4);

  @$pb.TagNumber(6)
  $core.bool get elmConnected => $_getBF(5);
  @$pb.TagNumber(6)
  set elmConnected($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasElmConnected() => $_has(5);
  @$pb.TagNumber(6)
  void clearElmConnected() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get ecuAwake => $_getBF(6);
  @$pb.TagNumber(7)
  set ecuAwake($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasEcuAwake() => $_has(6);
  @$pb.TagNumber(7)
  void clearEcuAwake() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get schemaVersion => $_getIZ(7);
  @$pb.TagNumber(8)
  set schemaVersion($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSchemaVersion() => $_has(7);
  @$pb.TagNumber(8)
  void clearSchemaVersion() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get elmVersion => $_getSZ(8);
  @$pb.TagNumber(9)
  set elmVersion($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasElmVersion() => $_has(8);
  @$pb.TagNumber(9)
  void clearElmVersion() => $_clearField(9);
}

/// Payload de READ_DTC.
class DtcCode extends $pb.GeneratedMessage {
  factory DtcCode({
    $core.String? code,
    DtcCode_Kind? kind,
  }) {
    final result = DtcCode._();
    if (code != null) result.code = code;
    if (kind != null) result.kind = kind;
    return result;
  }

  DtcCode._();

  factory DtcCode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DtcCode()..mergeFromBuffer(data, registry);
  factory DtcCode.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DtcCode()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DtcCode',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: DtcCode.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..aE<DtcCode_Kind>(2, _omitFieldNames ? '' : 'kind', enumValues: DtcCode_Kind.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DtcCode clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DtcCode copyWith(void Function(DtcCode) updates) =>
      super.copyWith((message) => updates(message as DtcCode)) as DtcCode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DtcCode() / DtcCode.new instead')
  static DtcCode create() => DtcCode._();
  static $pb.GeneratedMessage $_createMessage() => DtcCode._();
  @$core.override
  DtcCode createEmptyInstance() => DtcCode._();
  @$core.pragma('dart2js:noInline')
  static DtcCode getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DtcCode>(DtcCode.$_createMessage);
  static DtcCode? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  DtcCode_Kind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(DtcCode_Kind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);
}

class DtcReport extends $pb.GeneratedMessage {
  factory DtcReport({
    $core.Iterable<DtcCode>? codes,
    $core.bool? milOn,
  }) {
    final result = DtcReport._();
    if (codes != null) result.codes.addAll(codes);
    if (milOn != null) result.milOn = milOn;
    return result;
  }

  DtcReport._();

  factory DtcReport.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DtcReport()..mergeFromBuffer(data, registry);
  factory DtcReport.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DtcReport()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DtcReport',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: DtcReport.$_createMessage)
    ..pPM<DtcCode>(1, _omitFieldNames ? '' : 'codes', subBuilder: DtcCode.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'milOn')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DtcReport clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DtcReport copyWith(void Function(DtcReport) updates) =>
      super.copyWith((message) => updates(message as DtcReport)) as DtcReport;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DtcReport() / DtcReport.new instead')
  static DtcReport create() => DtcReport._();
  static $pb.GeneratedMessage $_createMessage() => DtcReport._();
  @$core.override
  DtcReport createEmptyInstance() => DtcReport._();
  @$core.pragma('dart2js:noInline')
  static DtcReport getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DtcReport>(DtcReport.$_createMessage);
  static DtcReport? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<DtcCode> get codes => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get milOn => $_getBF(1);
  @$pb.TagNumber(2)
  set milOn($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMilOn() => $_has(1);
  @$pb.TagNumber(2)
  void clearMilOn() => $_clearField(2);
}

/// Payload de READ_FREEZE_FRAME: valores del modo 02 trama 0.
class FreezeFrame extends $pb.GeneratedMessage {
  factory FreezeFrame({
    $core.String? dtc,
    $core.Iterable<SignalValue>? values,
  }) {
    final result = FreezeFrame._();
    if (dtc != null) result.dtc = dtc;
    if (values != null) result.values.addAll(values);
    return result;
  }

  FreezeFrame._();

  factory FreezeFrame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FreezeFrame()..mergeFromBuffer(data, registry);
  factory FreezeFrame.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FreezeFrame()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'FreezeFrame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: FreezeFrame.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'dtc')
    ..pPM<SignalValue>(2, _omitFieldNames ? '' : 'values', subBuilder: SignalValue.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FreezeFrame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FreezeFrame copyWith(void Function(FreezeFrame) updates) =>
      super.copyWith((message) => updates(message as FreezeFrame)) as FreezeFrame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FreezeFrame() / FreezeFrame.new instead')
  static FreezeFrame create() => FreezeFrame._();
  static $pb.GeneratedMessage $_createMessage() => FreezeFrame._();
  @$core.override
  FreezeFrame createEmptyInstance() => FreezeFrame._();
  @$core.pragma('dart2js:noInline')
  static FreezeFrame getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FreezeFrame>(FreezeFrame.$_createMessage);
  static FreezeFrame? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get dtc => $_getSZ(0);
  @$pb.TagNumber(1)
  set dtc($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDtc() => $_has(0);
  @$pb.TagNumber(1)
  void clearDtc() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<SignalValue> get values => $_getList(1);
}

/// Payload de READ_READINESS: modo 01 PID 01 crudo (A, B, C, D).
class Readiness extends $pb.GeneratedMessage {
  factory Readiness({
    $core.List<$core.int>? raw,
  }) {
    final result = Readiness._();
    if (raw != null) result.raw = raw;
    return result;
  }

  Readiness._();

  factory Readiness.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Readiness()..mergeFromBuffer(data, registry);
  factory Readiness.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Readiness()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Readiness',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: Readiness.$_createMessage)
    ..a<$core.List<$core.int>>(1, _omitFieldNames ? '' : 'raw', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Readiness clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Readiness copyWith(void Function(Readiness) updates) =>
      super.copyWith((message) => updates(message as Readiness)) as Readiness;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Readiness() / Readiness.new instead')
  static Readiness create() => Readiness._();
  static $pb.GeneratedMessage $_createMessage() => Readiness._();
  @$core.override
  Readiness createEmptyInstance() => Readiness._();
  @$core.pragma('dart2js:noInline')
  static Readiness getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Readiness>(Readiness.$_createMessage);
  static Readiness? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get raw => $_getN(0);
  @$pb.TagNumber(1)
  set raw($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRaw() => $_has(0);
  @$pb.TagNumber(1)
  void clearRaw() => $_clearField(1);
}

/// Payload de SET_CONFIG (claves NVS §8.7). Solo se aplican los campos presentes (has_*).
class DeviceConfig extends $pb.GeneratedMessage {
  factory DeviceConfig({
    $core.String? elmName,
    $core.String? elmMac,
    $core.String? elmPin,
    $core.int? obdProto,
    $core.int? tempWarnC,
    $core.int? tempCritC,
    $core.int? speedLimitKmh,
    $core.int? logIntervalMs,
    $core.bool? buzzer,
    $core.int? simScenario,
  }) {
    final result = DeviceConfig._();
    if (elmName != null) result.elmName = elmName;
    if (elmMac != null) result.elmMac = elmMac;
    if (elmPin != null) result.elmPin = elmPin;
    if (obdProto != null) result.obdProto = obdProto;
    if (tempWarnC != null) result.tempWarnC = tempWarnC;
    if (tempCritC != null) result.tempCritC = tempCritC;
    if (speedLimitKmh != null) result.speedLimitKmh = speedLimitKmh;
    if (logIntervalMs != null) result.logIntervalMs = logIntervalMs;
    if (buzzer != null) result.buzzer = buzzer;
    if (simScenario != null) result.simScenario = simScenario;
    return result;
  }

  DeviceConfig._();

  factory DeviceConfig.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceConfig()..mergeFromBuffer(data, registry);
  factory DeviceConfig.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceConfig()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'DeviceConfig',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: DeviceConfig.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'elmName')
    ..aOS(2, _omitFieldNames ? '' : 'elmMac')
    ..aOS(3, _omitFieldNames ? '' : 'elmPin')
    ..aI(4, _omitFieldNames ? '' : 'obdProto', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'tempWarnC', fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'tempCritC', fieldType: $pb.PbFieldType.OU3)
    ..aI(7, _omitFieldNames ? '' : 'speedLimitKmh', fieldType: $pb.PbFieldType.OU3)
    ..aI(8, _omitFieldNames ? '' : 'logIntervalMs', fieldType: $pb.PbFieldType.OU3)
    ..aOB(9, _omitFieldNames ? '' : 'buzzer')
    ..aI(10, _omitFieldNames ? '' : 'simScenario', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceConfig clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceConfig copyWith(void Function(DeviceConfig) updates) =>
      super.copyWith((message) => updates(message as DeviceConfig)) as DeviceConfig;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceConfig() / DeviceConfig.new instead')
  static DeviceConfig create() => DeviceConfig._();
  static $pb.GeneratedMessage $_createMessage() => DeviceConfig._();
  @$core.override
  DeviceConfig createEmptyInstance() => DeviceConfig._();
  @$core.pragma('dart2js:noInline')
  static DeviceConfig getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceConfig>(DeviceConfig.$_createMessage);
  static DeviceConfig? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get elmName => $_getSZ(0);
  @$pb.TagNumber(1)
  set elmName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasElmName() => $_has(0);
  @$pb.TagNumber(1)
  void clearElmName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get elmMac => $_getSZ(1);
  @$pb.TagNumber(2)
  set elmMac($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasElmMac() => $_has(1);
  @$pb.TagNumber(2)
  void clearElmMac() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get elmPin => $_getSZ(2);
  @$pb.TagNumber(3)
  set elmPin($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasElmPin() => $_has(2);
  @$pb.TagNumber(3)
  void clearElmPin() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get obdProto => $_getIZ(3);
  @$pb.TagNumber(4)
  set obdProto($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasObdProto() => $_has(3);
  @$pb.TagNumber(4)
  void clearObdProto() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get tempWarnC => $_getIZ(4);
  @$pb.TagNumber(5)
  set tempWarnC($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTempWarnC() => $_has(4);
  @$pb.TagNumber(5)
  void clearTempWarnC() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get tempCritC => $_getIZ(5);
  @$pb.TagNumber(6)
  set tempCritC($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTempCritC() => $_has(5);
  @$pb.TagNumber(6)
  void clearTempCritC() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get speedLimitKmh => $_getIZ(6);
  @$pb.TagNumber(7)
  set speedLimitKmh($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSpeedLimitKmh() => $_has(6);
  @$pb.TagNumber(7)
  void clearSpeedLimitKmh() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get logIntervalMs => $_getIZ(7);
  @$pb.TagNumber(8)
  set logIntervalMs($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasLogIntervalMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearLogIntervalMs() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.bool get buzzer => $_getBF(8);
  @$pb.TagNumber(9)
  set buzzer($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasBuzzer() => $_has(8);
  @$pb.TagNumber(9)
  void clearBuzzer() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.int get simScenario => $_getIZ(9);
  @$pb.TagNumber(10)
  set simScenario($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSimScenario() => $_has(9);
  @$pb.TagNumber(10)
  void clearSimScenario() => $_clearField(10);
}

/// Payload de OTA_BEGIN.
class OtaBegin extends $pb.GeneratedMessage {
  factory OtaBegin({
    $core.int? size,
    $core.List<$core.int>? sha256,
    $core.List<$core.int>? signature,
    $core.String? version,
  }) {
    final result = OtaBegin._();
    if (size != null) result.size = size;
    if (sha256 != null) result.sha256 = sha256;
    if (signature != null) result.signature = signature;
    if (version != null) result.version = version;
    return result;
  }

  OtaBegin._();

  factory OtaBegin.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OtaBegin()..mergeFromBuffer(data, registry);
  factory OtaBegin.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      OtaBegin()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'OtaBegin',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: OtaBegin.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'size', fieldType: $pb.PbFieldType.OU3)
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'sha256', $pb.PbFieldType.OY)
    ..a<$core.List<$core.int>>(3, _omitFieldNames ? '' : 'signature', $pb.PbFieldType.OY)
    ..aOS(4, _omitFieldNames ? '' : 'version')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OtaBegin clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OtaBegin copyWith(void Function(OtaBegin) updates) =>
      super.copyWith((message) => updates(message as OtaBegin)) as OtaBegin;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use OtaBegin() / OtaBegin.new instead')
  static OtaBegin create() => OtaBegin._();
  static $pb.GeneratedMessage $_createMessage() => OtaBegin._();
  @$core.override
  OtaBegin createEmptyInstance() => OtaBegin._();
  @$core.pragma('dart2js:noInline')
  static OtaBegin getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OtaBegin>(OtaBegin.$_createMessage);
  static OtaBegin? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get size => $_getIZ(0);
  @$pb.TagNumber(1)
  set size($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSize() => $_has(0);
  @$pb.TagNumber(1)
  void clearSize() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get sha256 => $_getN(1);
  @$pb.TagNumber(2)
  set sha256($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSha256() => $_has(1);
  @$pb.TagNumber(2)
  void clearSha256() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.List<$core.int> get signature => $_getN(2);
  @$pb.TagNumber(3)
  set signature($core.List<$core.int> value) => $_setBytes(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSignature() => $_has(2);
  @$pb.TagNumber(3)
  void clearSignature() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get version => $_getSZ(3);
  @$pb.TagNumber(4)
  set version($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearVersion() => $_clearField(4);
}

enum LogRecord_Kind { frame, event, notSet }

/// Registro guardado en flash y enviado por LogData.
class LogRecord extends $pb.GeneratedMessage {
  factory LogRecord({
    LiveFrame? frame,
    Event? event,
  }) {
    final result = LogRecord._();
    if (frame != null) result.frame = frame;
    if (event != null) result.event = event;
    return result;
  }

  LogRecord._();

  factory LogRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogRecord()..mergeFromBuffer(data, registry);
  factory LogRecord.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogRecord()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, LogRecord_Kind> _LogRecord_KindByTag = {
    1: LogRecord_Kind.frame,
    2: LogRecord_Kind.event,
    0: LogRecord_Kind.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'LogRecord',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: LogRecord.$_createMessage)
    ..oo(0, [1, 2])
    ..aOM<LiveFrame>(1, _omitFieldNames ? '' : 'frame', subBuilder: LiveFrame.$_createMessage)
    ..aOM<Event>(2, _omitFieldNames ? '' : 'event', subBuilder: Event.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogRecord clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogRecord copyWith(void Function(LogRecord) updates) =>
      super.copyWith((message) => updates(message as LogRecord)) as LogRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LogRecord() / LogRecord.new instead')
  static LogRecord create() => LogRecord._();
  static $pb.GeneratedMessage $_createMessage() => LogRecord._();
  @$core.override
  LogRecord createEmptyInstance() => LogRecord._();
  @$core.pragma('dart2js:noInline')
  static LogRecord getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LogRecord>(LogRecord.$_createMessage);
  static LogRecord? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  LogRecord_Kind whichKind() => _LogRecord_KindByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  void clearKind() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  LiveFrame get frame => $_getN(0);
  @$pb.TagNumber(1)
  set frame(LiveFrame value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFrame() => $_has(0);
  @$pb.TagNumber(1)
  void clearFrame() => $_clearField(1);
  @$pb.TagNumber(1)
  LiveFrame ensureFrame() => $_ensure(0);

  @$pb.TagNumber(2)
  Event get event => $_getN(1);
  @$pb.TagNumber(2)
  set event(Event value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEvent() => $_has(1);
  @$pb.TagNumber(2)
  void clearEvent() => $_clearField(2);
  @$pb.TagNumber(2)
  Event ensureEvent() => $_ensure(1);
}

/// Una notificación de LogData: un registro y si es el último del tramo pedido.
class LogChunk extends $pb.GeneratedMessage {
  factory LogChunk({
    LogRecord? record,
    $core.bool? last,
  }) {
    final result = LogChunk._();
    if (record != null) result.record = record;
    if (last != null) result.last = last;
    return result;
  }

  LogChunk._();

  factory LogChunk.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogChunk()..mergeFromBuffer(data, registry);
  factory LogChunk.fromJson($core.String json, [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LogChunk()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'LogChunk',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'logbox.v1'),
      createEmptyInstance: LogChunk.$_createMessage)
    ..aOM<LogRecord>(1, _omitFieldNames ? '' : 'record', subBuilder: LogRecord.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'last')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogChunk clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LogChunk copyWith(void Function(LogChunk) updates) =>
      super.copyWith((message) => updates(message as LogChunk)) as LogChunk;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LogChunk() / LogChunk.new instead')
  static LogChunk create() => LogChunk._();
  static $pb.GeneratedMessage $_createMessage() => LogChunk._();
  @$core.override
  LogChunk createEmptyInstance() => LogChunk._();
  @$core.pragma('dart2js:noInline')
  static LogChunk getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LogChunk>(LogChunk.$_createMessage);
  static LogChunk? _defaultInstance;

  @$pb.TagNumber(1)
  LogRecord get record => $_getN(0);
  @$pb.TagNumber(1)
  set record(LogRecord value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRecord() => $_has(0);
  @$pb.TagNumber(1)
  void clearRecord() => $_clearField(1);
  @$pb.TagNumber(1)
  LogRecord ensureRecord() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get last => $_getBF(1);
  @$pb.TagNumber(2)
  set last($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLast() => $_has(1);
  @$pb.TagNumber(2)
  void clearLast() => $_clearField(2);
}

const $core.bool _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
