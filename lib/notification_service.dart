import 'dart:developer';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class LocalPush {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static FlutterLocalNotificationsPlugin get plugin => _plugin;

  static Future<void> ensureInitialized() async {
    if (_initialized) {
      log('[LocalPush] Already initialized');
      return;
    }

    log('[LocalPush] Initializing local notifications...');
    try {
  
      tz.initializeTimeZones();
      tz.setLocalLocation(tz.getLocation('Asia/Karachi')); 

      const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosInit = DarwinInitializationSettings();

      const init = InitializationSettings(
        android: androidInit,
        iOS: iosInit,
      );

      await _plugin.initialize(
        init,
        onDidReceiveNotificationResponse: (NotificationResponse response) async {
          log('[LocalPush] 🔔 Notification tapped → payload: ${response.payload}');
        },
      );

      
      await _requestPermissions();

      _initialized = true;
      log('[LocalPush] ✅ Initialization successful');
    } catch (e, stack) {
      log('[LocalPush] ❌ Initialization failed: $e', stackTrace: stack);
    }
  }

  static Future<void> _requestPermissions() async {
    try {
      final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await androidPlugin?.requestNotificationsPermission();

      final iosPlugin = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      await iosPlugin?.requestPermissions(alert: true, badge: true, sound: true);

      log('[LocalPush] ✅ Permissions requested successfully');
    } catch (e) {
      log('[LocalPush] ⚠️ Permission request failed: $e');
    }
  }

  
  static Future<void> showSimple({
    required String title,
    required String body,
    String? payload,
  }) async {
    await ensureInitialized();

    log('[LocalPush] Showing immediate notification → title: "$title", body: "$body"');

    try {
      const android = AndroidNotificationDetails(
        'default_channel',
        'General Notifications',
        channelDescription: 'Instant notifications',
        importance: Importance.max,
        priority: Priority.high,
      );
      const iOS = DarwinNotificationDetails();

      final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

      await _plugin.show(
        id,
        title,
        body,
        const NotificationDetails(android: android, iOS: iOS),
        payload: payload,
      );

      log('[LocalPush] ✅ Notification shown successfully (ID: $id)');
    } catch (e, stack) {
      log('[LocalPush] ❌ Failed to show notification: $e', stackTrace: stack);
    }
  }

  static Future<void> scheduleNotification({
    required String title,
    required String body,
    required DateTime scheduleDate,
    String? payload,
  }) async {
    await ensureInitialized();

    final scheduledTime = tz.TZDateTime.from(scheduleDate, tz.local);

    log('[LocalPush] Scheduling notification → '
        'title: "$title", time: $scheduledTime (${scheduledTime.timeZoneName})');

    final now = tz.TZDateTime.now(tz.local);
    if (scheduledTime.isBefore(now)) {
      log('[LocalPush] ⚠️ Not scheduling because time is in the past');
      return;
    }

    try {
      const android = AndroidNotificationDetails(
        'scheduled_channel',
        'Scheduled Notifications',
        channelDescription: 'Reminders and scheduled alerts',
        importance: Importance.max,
        priority: Priority.high,
      );
      const iOS = DarwinNotificationDetails();

      await _plugin.zonedSchedule(
        scheduleDate.hashCode,
        title,
        body,
        scheduledTime,
        const NotificationDetails(android: android, iOS: iOS),

        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: payload,
      );

      log('[LocalPush] ✅ Scheduled successfully for $scheduledTime');
    } catch (e, stack) {
      log('[LocalPush] ❌ Scheduling failed: $e', stackTrace: stack);
    }
  }
}
