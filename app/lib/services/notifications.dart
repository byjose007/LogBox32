import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:logbox/session/session.dart';

/// Notificaciones locales de alertas (F-ALERT-02).
class LocalAlertSink implements AlertSink {
  LocalAlertSink(this.channelName);

  final String channelName;
  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  Future<void> init() async {
    if (_ready) return;
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _ready = true;
  }

  Future<bool> requestPermission() async {
    await init();
    final ios = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    if (ios != null) return await ios.requestPermissions(alert: true, sound: true, badge: true) ?? false;
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) return await android.requestNotificationsPermission() ?? false;
    return true;
  }

  @override
  Future<void> notify({
    required String ruleId,
    required int severity,
    required String title,
    required String body,
  }) async {
    await init();
    final critical = severity >= 4;
    await _plugin.show(
      id: ruleId.hashCode & 0x7fffffff,
      title: title,
      body: body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          'alerts',
          channelName,
          importance: critical ? Importance.max : Importance.high,
          priority: critical ? Priority.max : Priority.high,
          category: AndroidNotificationCategory.alarm,
        ),
        iOS: DarwinNotificationDetails(
          interruptionLevel: critical ? InterruptionLevel.timeSensitive : InterruptionLevel.active,
        ),
      ),
      payload: ruleId,
    );
  }
}
