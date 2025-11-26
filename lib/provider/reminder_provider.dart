import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_app/model/reminder_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReminderProvider with ChangeNotifier {
  List<Reminder> _reminders = [];
  List<Reminder> get reminders => _reminders;

  static const String _storageKey = 'reminders';

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_storageKey);

    if (data != null) {
      final decoded = jsonDecode(data) as List;
      _reminders = decoded.map((e) => Reminder.fromJson(e)).toList();
    }
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _storageKey, jsonEncode(_reminders.map((e) => e.toJson()).toList()));
  }

  Future<void> addReminder(Reminder reminder) async {
    _reminders.add(reminder);
    await _save();
    notifyListeners();
  }

  Future<void> updateReminder(Reminder reminder) async {
    final index = _reminders.indexWhere((r) => r.id == reminder.id);
    if (index != -1) {
      _reminders[index] = reminder;
      await _save();
      notifyListeners();
    }
  }
  Future<void> addOrUpdateReminder(Reminder newReminder, {Reminder? old}) async {
    if (old != null) {
      await updateReminder(newReminder);
    } else {
      await addReminder(newReminder);
    }
  }


  Future<void> deleteReminder(Reminder reminder) async {
    _reminders.removeWhere((r) => r.id == reminder.id);
    await _save();
    notifyListeners();
  }
}
