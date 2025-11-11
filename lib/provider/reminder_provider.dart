import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_app/model/reminder_model.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

class ReminderProvider with ChangeNotifier {
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
  FlutterLocalNotificationsPlugin();

  List<Reminder> _reminders = [];
  List<Reminder> get reminders => _reminders;

  static const String _storageKey = 'reminders';

  /// Initialize provider and load saved reminders
  Future<void> initialize() async {
    log('[ReminderProvider] Initializing provider...');
    try {
      await _loadReminders();
      log('[ReminderProvider] ✅ Loaded ${_reminders.length} reminders');
    } catch (e, stack) {
      log('[ReminderProvider] ❌ Initialization failed: $e', stackTrace: stack);
    }
  }

  /// Load reminders from SharedPreferences
  Future<void> _loadReminders() async {
    log('[ReminderProvider] Loading reminders from storage...');
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_storageKey);

    if (data != null) {
      try {
        final decoded = jsonDecode(data) as List;
        _reminders = decoded.map((e) => Reminder.fromJson(e)).toList();
        log('[ReminderProvider] ✅ Loaded ${_reminders.length} reminders successfully');
      } catch (e, stack) {
        log('[ReminderProvider] ❌ Error parsing reminders: $e', stackTrace: stack);
      }
    } else {
      log('[ReminderProvider] ⚠️ No reminders found in storage');
    }

    notifyListeners();
  }

  /// Save reminders to SharedPreferences
  Future<void> _saveReminders() async {
    log('[ReminderProvider] Saving reminders to storage...');
    final prefs = await SharedPreferences.getInstance();
    try {
      await prefs.setString(
        _storageKey,
        jsonEncode(_reminders.map((e) => e.toJson()).toList()),
      );
      log('[ReminderProvider] ✅ Saved ${_reminders.length} reminders');
    } catch (e, stack) {
      log('[ReminderProvider] ❌ Failed to save reminders: $e', stackTrace: stack);
    }
  }

  /// Add new reminder or update existing one
  Future<void> addOrUpdateReminder(Reminder reminder, {Reminder? old}) async {
    try {
      if (old != null) {
        final index = _reminders.indexOf(old);
        if (index != -1) {
          _reminders[index] = reminder;
          log('[ReminderProvider] 📝 Updated reminder "${reminder.name}"');
        }
      } else {
        _reminders.add(reminder);
        log('[ReminderProvider] ➕ Added new reminder "${reminder.name}"');
      }

      await _saveReminders();
      await _scheduleNotification(reminder);
      notifyListeners();
    } catch (e, stack) {
      log('[ReminderProvider] ❌ Failed to add/update reminder: $e', stackTrace: stack);
    }
  }

  /// Delete reminder and cancel notification
  Future<void> deleteReminder(Reminder reminder) async {
    log('[ReminderProvider] 🗑 Deleting reminder "${reminder.name}"...');
    try {
      await _notificationsPlugin.cancel(reminder.hashCode);
      _reminders.remove(reminder);
      await _saveReminders();
      notifyListeners();
      log('[ReminderProvider] ✅ Deleted reminder "${reminder.name}" and cancelled notification');
    } catch (e, stack) {
      log('[ReminderProvider] ❌ Failed to delete reminder: $e', stackTrace: stack);
    }
  }

  /// Schedule local notification
  Future<void> _scheduleNotification(Reminder reminder) async {
    final scheduledDate = tz.TZDateTime.from(
      DateTime(
        reminder.date.year,
        reminder.date.month,
        reminder.date.day,
        reminder.time.hour,
        reminder.time.minute,
      ),
      tz.local,
    );

    log('[ReminderProvider] Scheduling "${reminder.name}" at $scheduledDate (${scheduledDate.timeZoneName})');

    final now = tz.TZDateTime.now(tz.local);
    if (scheduledDate.isBefore(now)) {
      log('[ReminderProvider] ⚠️ Skipping schedule for "${reminder.name}" because time is in the past');
      return;
    }

    try {
      const android = AndroidNotificationDetails(
        'reminder_channel',
        'Reminders',
        channelDescription: 'Reminder notifications',
        importance: Importance.max,
        priority: Priority.high,
      );
      const iOS = DarwinNotificationDetails();

      await _notificationsPlugin.zonedSchedule(
        reminder.hashCode,
        reminder.name,
        'Scheduled for ${DateFormat('MMM dd, yyyy – hh:mm a').format(scheduledDate)}',
        scheduledDate,
        const NotificationDetails(android: android, iOS: iOS),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        payload: reminder.name,
      );

      log('[ReminderProvider] ✅ Notification scheduled successfully for "${reminder.name}" at $scheduledDate');
    } catch (e, stack) {
      log('[ReminderProvider] ❌ Failed to schedule notification: $e', stackTrace: stack);
    }
  }
}
