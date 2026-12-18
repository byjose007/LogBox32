// This is a generated file - do not edit.
//
// Generated from logbox.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use eventTypeDescriptor instead')
const EventType$json = {
  '1': 'EventType',
  '2': [
    {'1': 'EVENT_UNKNOWN', '2': 0},
    {'1': 'TRIP_START', '2': 1},
    {'1': 'TRIP_END', '2': 2},
    {'1': 'ENGINE_START', '2': 3},
    {'1': 'HARSH_ACCEL', '2': 4},
    {'1': 'HARSH_BRAKE', '2': 5},
    {'1': 'OVERSPEED_START', '2': 6},
    {'1': 'OVERSPEED_END', '2': 7},
    {'1': 'COLD_HIGH_RPM', '2': 8},
    {'1': 'IDLE_LONG', '2': 9},
    {'1': 'DTC_NEW', '2': 10},
    {'1': 'DTC_CLEARED', '2': 11},
    {'1': 'MIL_ON', '2': 12},
    {'1': 'MIL_OFF', '2': 13},
    {'1': 'ALERT_RAISED', '2': 14},
    {'1': 'ALERT_CLEARED', '2': 15},
    {'1': 'LOW_BATTERY', '2': 16},
    {'1': 'POWER_LOSS', '2': 17},
    {'1': 'IMPACT', '2': 18},
    {'1': 'GEOFENCE_ENTER', '2': 19},
    {'1': 'GEOFENCE_EXIT', '2': 20},
    {'1': 'DEVICE_BOOT', '2': 21},
    {'1': 'FW_UPDATED', '2': 22},
  ],
};

/// Descriptor for `EventType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List eventTypeDescriptor =
    $convert.base64Decode('CglFdmVudFR5cGUSEQoNRVZFTlRfVU5LTk9XThAAEg4KClRSSVBfU1RBUlQQARIMCghUUklQX0'
        'VORBACEhAKDEVOR0lORV9TVEFSVBADEg8KC0hBUlNIX0FDQ0VMEAQSDwoLSEFSU0hfQlJBS0UQ'
        'BRITCg9PVkVSU1BFRURfU1RBUlQQBhIRCg1PVkVSU1BFRURfRU5EEAcSEQoNQ09MRF9ISUdIX1'
        'JQTRAIEg0KCUlETEVfTE9ORxAJEgsKB0RUQ19ORVcQChIPCgtEVENfQ0xFQVJFRBALEgoKBk1J'
        'TF9PThAMEgsKB01JTF9PRkYQDRIQCgxBTEVSVF9SQUlTRUQQDhIRCg1BTEVSVF9DTEVBUkVEEA'
        '8SDwoLTE9XX0JBVFRFUlkQEBIOCgpQT1dFUl9MT1NTEBESCgoGSU1QQUNUEBISEgoOR0VPRkVO'
        'Q0VfRU5URVIQExIRCg1HRU9GRU5DRV9FWElUEBQSDwoLREVWSUNFX0JPT1QQFRIOCgpGV19VUE'
        'RBVEVEEBY=');

@$core.Deprecated('Use severityDescriptor instead')
const Severity$json = {
  '1': 'Severity',
  '2': [
    {'1': 'INFO', '2': 0},
    {'1': 'LOW', '2': 1},
    {'1': 'MEDIUM', '2': 2},
    {'1': 'HIGH', '2': 3},
    {'1': 'CRITICAL', '2': 4},
  ],
};

/// Descriptor for `Severity`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List severityDescriptor =
    $convert.base64Decode('CghTZXZlcml0eRIICgRJTkZPEAASBwoDTE9XEAESCgoGTUVESVVNEAISCAoESElHSBADEgwKCE'
        'NSSVRJQ0FMEAQ=');

@$core.Deprecated('Use statusDescriptor instead')
const Status$json = {
  '1': 'Status',
  '2': [
    {'1': 'OK', '2': 0},
    {'1': 'ERROR', '2': 1},
    {'1': 'NOT_SUPPORTED', '2': 2},
    {'1': 'BUSY', '2': 3},
    {'1': 'ECU_ASLEEP', '2': 4},
  ],
};

/// Descriptor for `Status`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List statusDescriptor =
    $convert.base64Decode('CgZTdGF0dXMSBgoCT0sQABIJCgVFUlJPUhABEhEKDU5PVF9TVVBQT1JURUQQAhIICgRCVVNZEA'
        'MSDgoKRUNVX0FTTEVFUBAE');

@$core.Deprecated('Use signalValueDescriptor instead')
const SignalValue$json = {
  '1': 'SignalValue',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
    {'1': 'raw', '3': 2, '4': 1, '5': 17, '10': 'raw'},
  ],
};

/// Descriptor for `SignalValue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List signalValueDescriptor =
    $convert.base64Decode('CgtTaWduYWxWYWx1ZRIOCgJpZBgBIAEoDVICaWQSEAoDcmF3GAIgASgRUgNyYXc=');

@$core.Deprecated('Use liveFrameDescriptor instead')
const LiveFrame$json = {
  '1': 'LiveFrame',
  '2': [
    {'1': 'seq', '3': 1, '4': 1, '5': 13, '10': 'seq'},
    {'1': 'epoch_ms', '3': 2, '4': 1, '5': 4, '10': 'epochMs'},
    {'1': 'uptime_ms', '3': 3, '4': 1, '5': 13, '10': 'uptimeMs'},
    {'1': 'values', '3': 4, '4': 3, '5': 11, '6': '.logbox.v1.SignalValue', '10': 'values'},
  ],
};

/// Descriptor for `LiveFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List liveFrameDescriptor =
    $convert.base64Decode('CglMaXZlRnJhbWUSEAoDc2VxGAEgASgNUgNzZXESGQoIZXBvY2hfbXMYAiABKARSB2Vwb2NoTX'
        'MSGwoJdXB0aW1lX21zGAMgASgNUgh1cHRpbWVNcxIuCgZ2YWx1ZXMYBCADKAsyFi5sb2dib3gu'
        'djEuU2lnbmFsVmFsdWVSBnZhbHVlcw==');

@$core.Deprecated('Use eventDescriptor instead')
const Event$json = {
  '1': 'Event',
  '2': [
    {'1': 'seq', '3': 1, '4': 1, '5': 13, '10': 'seq'},
    {'1': 'epoch_ms', '3': 2, '4': 1, '5': 4, '10': 'epochMs'},
    {'1': 'type', '3': 3, '4': 1, '5': 14, '6': '.logbox.v1.EventType', '10': 'type'},
    {'1': 'severity', '3': 4, '4': 1, '5': 14, '6': '.logbox.v1.Severity', '10': 'severity'},
    {'1': 'rule_id', '3': 5, '4': 1, '5': 9, '10': 'ruleId'},
    {'1': 'snapshot', '3': 6, '4': 3, '5': 11, '6': '.logbox.v1.SignalValue', '10': 'snapshot'},
    {'1': 'detail', '3': 7, '4': 1, '5': 9, '10': 'detail'},
    {'1': 'uptime_ms', '3': 8, '4': 1, '5': 13, '10': 'uptimeMs'},
  ],
};

/// Descriptor for `Event`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List eventDescriptor =
    $convert.base64Decode('CgVFdmVudBIQCgNzZXEYASABKA1SA3NlcRIZCghlcG9jaF9tcxgCIAEoBFIHZXBvY2hNcxIoCg'
        'R0eXBlGAMgASgOMhQubG9nYm94LnYxLkV2ZW50VHlwZVIEdHlwZRIvCghzZXZlcml0eRgEIAEo'
        'DjITLmxvZ2JveC52MS5TZXZlcml0eVIIc2V2ZXJpdHkSFwoHcnVsZV9pZBgFIAEoCVIGcnVsZU'
        'lkEjIKCHNuYXBzaG90GAYgAygLMhYubG9nYm94LnYxLlNpZ25hbFZhbHVlUghzbmFwc2hvdBIW'
        'CgZkZXRhaWwYByABKAlSBmRldGFpbBIbCgl1cHRpbWVfbXMYCCABKA1SCHVwdGltZU1z');

@$core.Deprecated('Use commandDescriptor instead')
const Command$json = {
  '1': 'Command',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
    {'1': 'type', '3': 2, '4': 1, '5': 14, '6': '.logbox.v1.Command.Type', '10': 'type'},
    {'1': 'arg_u64', '3': 3, '4': 1, '5': 4, '10': 'argU64'},
    {'1': 'payload', '3': 4, '4': 1, '5': 12, '10': 'payload'},
  ],
  '4': [Command_Type$json],
};

@$core.Deprecated('Use commandDescriptor instead')
const Command_Type$json = {
  '1': 'Type',
  '2': [
    {'1': 'PING', '2': 0},
    {'1': 'SET_TIME', '2': 1},
    {'1': 'READ_DTC', '2': 2},
    {'1': 'CLEAR_DTC', '2': 3},
    {'1': 'READ_FREEZE_FRAME', '2': 4},
    {'1': 'READ_READINESS', '2': 5},
    {'1': 'FETCH_LOG', '2': 6},
    {'1': 'ACK_LOG', '2': 7},
    {'1': 'SET_CONFIG', '2': 8},
    {'1': 'OTA_BEGIN', '2': 9},
    {'1': 'OTA_END', '2': 10},
    {'1': 'REBOOT', '2': 11},
    {'1': 'WIFI_PANEL', '2': 12},
  ],
};

/// Descriptor for `Command`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commandDescriptor =
    $convert.base64Decode('CgdDb21tYW5kEg4KAmlkGAEgASgNUgJpZBIrCgR0eXBlGAIgASgOMhcubG9nYm94LnYxLkNvbW'
        '1hbmQuVHlwZVIEdHlwZRIXCgdhcmdfdTY0GAMgASgEUgZhcmdVNjQSGAoHcGF5bG9hZBgEIAEo'
        'DFIHcGF5bG9hZCLKAQoEVHlwZRIICgRQSU5HEAASDAoIU0VUX1RJTUUQARIMCghSRUFEX0RUQx'
        'ACEg0KCUNMRUFSX0RUQxADEhUKEVJFQURfRlJFRVpFX0ZSQU1FEAQSEgoOUkVBRF9SRUFESU5F'
        'U1MQBRINCglGRVRDSF9MT0cQBhILCgdBQ0tfTE9HEAcSDgoKU0VUX0NPTkZJRxAIEg0KCU9UQV'
        '9CRUdJThAJEgsKB09UQV9FTkQQChIKCgZSRUJPT1QQCxIOCgpXSUZJX1BBTkVMEAw=');

@$core.Deprecated('Use commandResponseDescriptor instead')
const CommandResponse$json = {
  '1': 'CommandResponse',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 13, '10': 'id'},
    {'1': 'status', '3': 2, '4': 1, '5': 14, '6': '.logbox.v1.Status', '10': 'status'},
    {'1': 'payload', '3': 3, '4': 1, '5': 12, '10': 'payload'},
    {'1': 'message', '3': 4, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `CommandResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commandResponseDescriptor =
    $convert.base64Decode('Cg9Db21tYW5kUmVzcG9uc2USDgoCaWQYASABKA1SAmlkEikKBnN0YXR1cxgCIAEoDjIRLmxvZ2'
        'JveC52MS5TdGF0dXNSBnN0YXR1cxIYCgdwYXlsb2FkGAMgASgMUgdwYXlsb2FkEhgKB21lc3Nh'
        'Z2UYBCABKAlSB21lc3NhZ2U=');

@$core.Deprecated('Use deviceInfoDescriptor instead')
const DeviceInfo$json = {
  '1': 'DeviceInfo',
  '2': [
    {'1': 'device_id', '3': 1, '4': 1, '5': 9, '10': 'deviceId'},
    {'1': 'fw_version', '3': 2, '4': 1, '5': 9, '10': 'fwVersion'},
    {'1': 'hw_rev', '3': 3, '4': 1, '5': 9, '10': 'hwRev'},
    {'1': 'obd_protocol', '3': 4, '4': 1, '5': 13, '10': 'obdProtocol'},
    {'1': 'supported_signals', '3': 5, '4': 3, '5': 13, '10': 'supportedSignals'},
    {'1': 'elm_connected', '3': 6, '4': 1, '5': 8, '10': 'elmConnected'},
    {'1': 'ecu_awake', '3': 7, '4': 1, '5': 8, '10': 'ecuAwake'},
    {'1': 'schema_version', '3': 8, '4': 1, '5': 13, '10': 'schemaVersion'},
    {'1': 'elm_version', '3': 9, '4': 1, '5': 9, '10': 'elmVersion'},
  ],
};

/// Descriptor for `DeviceInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceInfoDescriptor =
    $convert.base64Decode('CgpEZXZpY2VJbmZvEhsKCWRldmljZV9pZBgBIAEoCVIIZGV2aWNlSWQSHQoKZndfdmVyc2lvbh'
        'gCIAEoCVIJZndWZXJzaW9uEhUKBmh3X3JldhgDIAEoCVIFaHdSZXYSIQoMb2JkX3Byb3RvY29s'
        'GAQgASgNUgtvYmRQcm90b2NvbBIrChFzdXBwb3J0ZWRfc2lnbmFscxgFIAMoDVIQc3VwcG9ydG'
        'VkU2lnbmFscxIjCg1lbG1fY29ubmVjdGVkGAYgASgIUgxlbG1Db25uZWN0ZWQSGwoJZWN1X2F3'
        'YWtlGAcgASgIUghlY3VBd2FrZRIlCg5zY2hlbWFfdmVyc2lvbhgIIAEoDVINc2NoZW1hVmVyc2'
        'lvbhIfCgtlbG1fdmVyc2lvbhgJIAEoCVIKZWxtVmVyc2lvbg==');

@$core.Deprecated('Use dtcCodeDescriptor instead')
const DtcCode$json = {
  '1': 'DtcCode',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
    {'1': 'kind', '3': 2, '4': 1, '5': 14, '6': '.logbox.v1.DtcCode.Kind', '10': 'kind'},
  ],
  '4': [DtcCode_Kind$json],
};

@$core.Deprecated('Use dtcCodeDescriptor instead')
const DtcCode_Kind$json = {
  '1': 'Kind',
  '2': [
    {'1': 'STORED', '2': 0},
    {'1': 'PENDING', '2': 1},
    {'1': 'PERMANENT', '2': 2},
  ],
};

/// Descriptor for `DtcCode`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dtcCodeDescriptor =
    $convert.base64Decode('CgdEdGNDb2RlEhIKBGNvZGUYASABKAlSBGNvZGUSKwoEa2luZBgCIAEoDjIXLmxvZ2JveC52MS'
        '5EdGNDb2RlLktpbmRSBGtpbmQiLgoES2luZBIKCgZTVE9SRUQQABILCgdQRU5ESU5HEAESDQoJ'
        'UEVSTUFORU5UEAI=');

@$core.Deprecated('Use dtcReportDescriptor instead')
const DtcReport$json = {
  '1': 'DtcReport',
  '2': [
    {'1': 'codes', '3': 1, '4': 3, '5': 11, '6': '.logbox.v1.DtcCode', '10': 'codes'},
    {'1': 'mil_on', '3': 2, '4': 1, '5': 8, '10': 'milOn'},
  ],
};

/// Descriptor for `DtcReport`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dtcReportDescriptor =
    $convert.base64Decode('CglEdGNSZXBvcnQSKAoFY29kZXMYASADKAsyEi5sb2dib3gudjEuRHRjQ29kZVIFY29kZXMSFQ'
        'oGbWlsX29uGAIgASgIUgVtaWxPbg==');

@$core.Deprecated('Use freezeFrameDescriptor instead')
const FreezeFrame$json = {
  '1': 'FreezeFrame',
  '2': [
    {'1': 'dtc', '3': 1, '4': 1, '5': 9, '10': 'dtc'},
    {'1': 'values', '3': 2, '4': 3, '5': 11, '6': '.logbox.v1.SignalValue', '10': 'values'},
  ],
};

/// Descriptor for `FreezeFrame`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List freezeFrameDescriptor =
    $convert.base64Decode('CgtGcmVlemVGcmFtZRIQCgNkdGMYASABKAlSA2R0YxIuCgZ2YWx1ZXMYAiADKAsyFi5sb2dib3'
        'gudjEuU2lnbmFsVmFsdWVSBnZhbHVlcw==');

@$core.Deprecated('Use readinessDescriptor instead')
const Readiness$json = {
  '1': 'Readiness',
  '2': [
    {'1': 'raw', '3': 1, '4': 1, '5': 12, '10': 'raw'},
  ],
};

/// Descriptor for `Readiness`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readinessDescriptor = $convert.base64Decode('CglSZWFkaW5lc3MSEAoDcmF3GAEgASgMUgNyYXc=');

@$core.Deprecated('Use deviceConfigDescriptor instead')
const DeviceConfig$json = {
  '1': 'DeviceConfig',
  '2': [
    {'1': 'elm_name', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'elmName', '17': true},
    {'1': 'elm_mac', '3': 2, '4': 1, '5': 9, '9': 1, '10': 'elmMac', '17': true},
    {'1': 'elm_pin', '3': 3, '4': 1, '5': 9, '9': 2, '10': 'elmPin', '17': true},
    {'1': 'obd_proto', '3': 4, '4': 1, '5': 13, '9': 3, '10': 'obdProto', '17': true},
    {'1': 'temp_warn_c', '3': 5, '4': 1, '5': 13, '9': 4, '10': 'tempWarnC', '17': true},
    {'1': 'temp_crit_c', '3': 6, '4': 1, '5': 13, '9': 5, '10': 'tempCritC', '17': true},
    {'1': 'speed_limit_kmh', '3': 7, '4': 1, '5': 13, '9': 6, '10': 'speedLimitKmh', '17': true},
    {'1': 'log_interval_ms', '3': 8, '4': 1, '5': 13, '9': 7, '10': 'logIntervalMs', '17': true},
    {'1': 'buzzer', '3': 9, '4': 1, '5': 8, '9': 8, '10': 'buzzer', '17': true},
    {'1': 'sim_scenario', '3': 10, '4': 1, '5': 13, '9': 9, '10': 'simScenario', '17': true},
  ],
  '8': [
    {'1': '_elm_name'},
    {'1': '_elm_mac'},
    {'1': '_elm_pin'},
    {'1': '_obd_proto'},
    {'1': '_temp_warn_c'},
    {'1': '_temp_crit_c'},
    {'1': '_speed_limit_kmh'},
    {'1': '_log_interval_ms'},
    {'1': '_buzzer'},
    {'1': '_sim_scenario'},
  ],
};

/// Descriptor for `DeviceConfig`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceConfigDescriptor =
    $convert.base64Decode('CgxEZXZpY2VDb25maWcSHgoIZWxtX25hbWUYASABKAlIAFIHZWxtTmFtZYgBARIcCgdlbG1fbW'
        'FjGAIgASgJSAFSBmVsbU1hY4gBARIcCgdlbG1fcGluGAMgASgJSAJSBmVsbVBpbogBARIgCglv'
        'YmRfcHJvdG8YBCABKA1IA1IIb2JkUHJvdG+IAQESIwoLdGVtcF93YXJuX2MYBSABKA1IBFIJdG'
        'VtcFdhcm5DiAEBEiMKC3RlbXBfY3JpdF9jGAYgASgNSAVSCXRlbXBDcml0Q4gBARIrCg9zcGVl'
        'ZF9saW1pdF9rbWgYByABKA1IBlINc3BlZWRMaW1pdEttaIgBARIrCg9sb2dfaW50ZXJ2YWxfbX'
        'MYCCABKA1IB1INbG9nSW50ZXJ2YWxNc4gBARIbCgZidXp6ZXIYCSABKAhICFIGYnV6emVyiAEB'
        'EiYKDHNpbV9zY2VuYXJpbxgKIAEoDUgJUgtzaW1TY2VuYXJpb4gBAUILCglfZWxtX25hbWVCCg'
        'oIX2VsbV9tYWNCCgoIX2VsbV9waW5CDAoKX29iZF9wcm90b0IOCgxfdGVtcF93YXJuX2NCDgoM'
        'X3RlbXBfY3JpdF9jQhIKEF9zcGVlZF9saW1pdF9rbWhCEgoQX2xvZ19pbnRlcnZhbF9tc0IJCg'
        'dfYnV6emVyQg8KDV9zaW1fc2NlbmFyaW8=');

@$core.Deprecated('Use otaBeginDescriptor instead')
const OtaBegin$json = {
  '1': 'OtaBegin',
  '2': [
    {'1': 'size', '3': 1, '4': 1, '5': 13, '10': 'size'},
    {'1': 'sha256', '3': 2, '4': 1, '5': 12, '10': 'sha256'},
    {'1': 'signature', '3': 3, '4': 1, '5': 12, '10': 'signature'},
    {'1': 'version', '3': 4, '4': 1, '5': 9, '10': 'version'},
  ],
};

/// Descriptor for `OtaBegin`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List otaBeginDescriptor =
    $convert.base64Decode('CghPdGFCZWdpbhISCgRzaXplGAEgASgNUgRzaXplEhYKBnNoYTI1NhgCIAEoDFIGc2hhMjU2Eh'
        'wKCXNpZ25hdHVyZRgDIAEoDFIJc2lnbmF0dXJlEhgKB3ZlcnNpb24YBCABKAlSB3ZlcnNpb24=');

@$core.Deprecated('Use logRecordDescriptor instead')
const LogRecord$json = {
  '1': 'LogRecord',
  '2': [
    {'1': 'frame', '3': 1, '4': 1, '5': 11, '6': '.logbox.v1.LiveFrame', '9': 0, '10': 'frame'},
    {'1': 'event', '3': 2, '4': 1, '5': 11, '6': '.logbox.v1.Event', '9': 0, '10': 'event'},
  ],
  '8': [
    {'1': 'kind'},
  ],
};

/// Descriptor for `LogRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List logRecordDescriptor =
    $convert.base64Decode('CglMb2dSZWNvcmQSLAoFZnJhbWUYASABKAsyFC5sb2dib3gudjEuTGl2ZUZyYW1lSABSBWZyYW'
        '1lEigKBWV2ZW50GAIgASgLMhAubG9nYm94LnYxLkV2ZW50SABSBWV2ZW50QgYKBGtpbmQ=');

@$core.Deprecated('Use logChunkDescriptor instead')
const LogChunk$json = {
  '1': 'LogChunk',
  '2': [
    {'1': 'record', '3': 1, '4': 1, '5': 11, '6': '.logbox.v1.LogRecord', '10': 'record'},
    {'1': 'last', '3': 2, '4': 1, '5': 8, '10': 'last'},
  ],
};

/// Descriptor for `LogChunk`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List logChunkDescriptor =
    $convert.base64Decode('CghMb2dDaHVuaxIsCgZyZWNvcmQYASABKAsyFC5sb2dib3gudjEuTG9nUmVjb3JkUgZyZWNvcm'
        'QSEgoEbGFzdBgCIAEoCFIEbGFzdA==');
