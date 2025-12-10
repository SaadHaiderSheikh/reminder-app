// import '../model/recent_activity_model.dart';
// import '../model/reminder_model.dart';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// part 'recent_activity_provider.g.dart';

// @riverpod
// class RecentActivityController extends _$RecentActivityController {
//   @override
//   List<RecentActivityModel> build() {
//     return [];
//   }

//   /// Load activities from ReminderProvider
//   void loadFromReminders(List<Reminder> reminders) {
//     final activities = reminders
//         .where((r) => r.category.toLowerCase() == 'follow up')
//         .map(
//           (r) => RecentActivityModel(
//             id: r.hashCode.toString(),
//             title: r.name,
//             type: 'Call',
//             dateTime: DateTime(
//               r.date.year,
//               r.date.month,
//               r.date.day,
//               r.time.hour,
//               r.time.minute,
//             ),
//             status: 'Scheduled',
//           ),
//         )
//         .toList();

//     state = activities;
//   }

//   /// Add a new activity manually
//   void addActivity(RecentActivityModel activity) {
//     state = [activity, ...state];
//   }

//   /// Remove an activity
//   void removeActivity(String id) {
//     state = state.where((element) => element.id != id).toList();
//   }
// }
