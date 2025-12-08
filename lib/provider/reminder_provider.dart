import 'dart:convert';

import 'package:flutter_app/model/reminder_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reminder_provider.g.dart';

@riverpod
class ReminderController extends _$ReminderController {
  static const String _storageKey = 'reminders';

  @override
  Future<List<Reminder>> build() async {
    return await _loadReminders();
  }

  Future<List<Reminder>> _loadReminders() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_storageKey);

    if (data != null) {
      final decoded = jsonDecode(data) as List;
      return decoded.map((e) => Reminder.fromJson(e)).toList();
    }
    return [];
  }

  Future<void> _saveReminders(List<Reminder> reminders) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode(reminders.map((e) => e.toJson()).toList()),
    );
  }

  Future<void> addReminder(Reminder reminder) async {
    final List<Reminder> currentReminders = [...state.value!];
    currentReminders.add(reminder);
    await _saveReminders(currentReminders);
    state = AsyncValue.data(currentReminders);
  }

  Future<void> updateReminder(Reminder reminder) async {
    final List<Reminder> currentReminders = [...state.value!];
    final index = currentReminders.indexWhere((r) => r.id == reminder.id);

    if (index != -1) {
      currentReminders[index] = reminder;
      await _saveReminders(currentReminders);
      state = AsyncValue.data(currentReminders);
    }
  }

  Future<void> addOrUpdateReminder(
    Reminder newReminder, {
    Reminder? old,
  }) async {
    if (old != null) {
      await updateReminder(newReminder);
    } else {
      await addReminder(newReminder);
    }
  }

  Future<void> deleteReminder(Reminder reminder) async {
    final List<Reminder> currentReminders = [...state.value!];
    currentReminders.removeWhere((r) => r.id == reminder.id);
    await _saveReminders(currentReminders);
    state = AsyncValue.data(currentReminders);
  }

  // Get reminders by category
  List<Reminder> getRemindersByCategory(String category) {
    return state.value?.where((r) => r.category == category).toList() ?? [];
  }

  // Count by category
  int countByCategory(String category) {
    return state.value?.where((r) => r.category == category).length ?? 0;
  }
}
