import 'package:flutter/material.dart';
import '../model/recent_activity_model.dart';
import '../model/reminder_model.dart';

class RecentActivityProvider with ChangeNotifier {
  List<RecentActivityModel> _activities = [];

  List<RecentActivityModel> get activities => _activities;

  /// Load activities from ReminderProvider
  void loadFromReminders(List<Reminder> reminders) {
    _activities = reminders
        .where((r) => r.category.toLowerCase() == 'follow up') // only follow-ups
        .map((r) => RecentActivityModel(
      id: r.hashCode.toString(), // use hashCode as unique id
      title: r.name,
      type: 'Call',
      dateTime: DateTime(
          r.date.year, r.date.month, r.date.day, r.time.hour, r.time.minute),
      status: 'Scheduled',
    ))
        .toList();

    notifyListeners();
  }

  /// Add a new activity manually
  void addActivity(RecentActivityModel activity) {
    _activities.insert(0, activity); // latest on top
    notifyListeners();
  }

  /// Remove an activity
  void removeActivity(String id) {
    _activities.removeWhere((element) => element.id == id);
    notifyListeners();
  }
}
