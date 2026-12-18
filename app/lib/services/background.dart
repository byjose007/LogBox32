import 'dart:io';

import 'package:flutter_foreground_task/flutter_foreground_task.dart';

/// Mantiene viva la app en Android mientras hay un equipo vinculado (F-DEV-02): servicio en primer
/// plano de tipo «connectedDevice» y «location». En iOS basta con los modos de fondo bluetooth-central
/// y location del Info.plist.
abstract final class BackgroundKeeper {
  static bool _init = false;

  static void init({required String channelName}) {
    if (!Platform.isAndroid || _init) return;
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(channelId: 'link', channelName: channelName),
      iosNotificationOptions: const IOSNotificationOptions(showNotification: false),
      foregroundTaskOptions: ForegroundTaskOptions(eventAction: ForegroundTaskEventAction.nothing()),
    );
    _init = true;
  }

  static Future<void> start({required String title, required String text}) async {
    if (!Platform.isAndroid || !_init) return;
    if (await FlutterForegroundTask.isRunningService) return;
    await FlutterForegroundTask.startService(
      serviceTypes: [ForegroundServiceTypes.connectedDevice, ForegroundServiceTypes.location],
      notificationTitle: title,
      notificationText: text,
      callback: _startCallback,
    );
  }

  static Future<void> stop() async {
    if (!Platform.isAndroid || !_init) return;
    if (await FlutterForegroundTask.isRunningService) await FlutterForegroundTask.stopService();
  }
}

@pragma('vm:entry-point')
void _startCallback() => FlutterForegroundTask.setTaskHandler(_IdleHandler());

/// El trabajo real sigue en el isolate principal; el servicio solo evita que Android lo detenga.
class _IdleHandler extends TaskHandler {
  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {}

  @override
  void onRepeatEvent(DateTime timestamp) {}

  @override
  Future<void> onDestroy(DateTime timestamp, bool isTimeout) async {}
}
