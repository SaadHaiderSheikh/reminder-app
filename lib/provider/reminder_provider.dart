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
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_storageKey);

    if (data != null) {
      try {
        final decoded = jsonDecode(data) as List;
        _reminders = decoded.map((e) => Reminder.fromJson(e)).toList();
      } catch (e, stack) {
        log('[ReminderProvider] ❌ Error parsing reminders: $e', stackTrace: stack);
      }
    }

    notifyListeners();
  }

  /// Save reminders to SharedPreferences
  Future<void> _saveReminders() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(_reminders.map((e) => e.toJson()).toList()),
    );
  }

  /// Add new or update existing reminder
  Future<void> addOrUpdateReminder(Reminder reminder, {Reminder? old}) async {
    try {
      if (old != null) {
        final index = _reminders.indexOf(old);
        if (index != -1) _reminders[index] = reminder;
      } else {
        _reminders.add(reminder);
      }

      await _saveReminders();
      await _scheduleNotification(reminder);
      notifyListeners();
    } catch (e) {
      log('[ReminderProvider] ❌ Failed to add/update reminder: $e');
    }
  }

  /// Update existing reminder (Method needed by ReminderListWidget)
  Future<void> updateReminder(Reminder updatedReminder) async {
    try {
      // Find the index of the reminder to update using the unique notification ID (hashCode)
      final index = _reminders.indexWhere((r) => r.hashCode == updatedReminder.hashCode);

      if (index != -1) {
        // 1. Cancel the old scheduled notification
        await _notificationsPlugin.cancel(_reminders[index].hashCode);

        // 2. Replace the old reminder with the updated one
        _reminders[index] = updatedReminder;

        // 3. Save, schedule new notification, and notify listeners
        await _saveReminders();
        await _scheduleNotification(updatedReminder);
        notifyListeners();
      } else {
        log('[ReminderProvider] ⚠️ Reminder not found for update (hashCode: ${updatedReminder.hashCode})');
      }
    } catch (e) {
      log('[ReminderProvider] ❌ Failed to update reminder: $e');
    }
  }
  /// Delete reminder
  Future<void> deleteReminder(Reminder reminder) async {
    try {
      await _notificationsPlugin.cancel(reminder.hashCode);
      _reminders.remove(reminder);
      await _saveReminders();
      notifyListeners();
    } catch (e) {
      log('[ReminderProvider] ❌ Failed to delete reminder: $e');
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

    final now = tz.TZDateTime.now(tz.local);
    if (scheduledDate.isBefore(now)) return;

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
  }
}
