// class RecentActivityModel {
//   final String id; // unique identifier
//   final String title; // e.g., "Call with John Doe"
//   final String type; // "Call", "Meeting", etc.
//   final DateTime dateTime; // date & time of activity
//   final String status; // "Scheduled", "Completed", "Missed"
//   final String? notes; // optional notes

//   RecentActivityModel({
//     required this.id,
//     required this.title,
//     required this.type,
//     required this.dateTime,
//     required this.status,
//     this.notes,
//   });

//   // Factory constructor to create from JSON
//   factory RecentActivityModel.fromJson(Map<String, dynamic> json) {
//     return RecentActivityModel(
//       id: json['id'] as String,
//       title: json['title'] as String,
//       type: json['type'] as String,
//       dateTime: DateTime.parse(json['dateTime'] as String),
//       status: json['status'] as String,
//       notes: json['notes'] as String?,
//     );
//   }

//   // Convert to JSON for storage
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'title': title,
//       'type': type,
//       'dateTime': dateTime.toIso8601String(),
//       'status': status,
//       'notes': notes,
//     };
//   }
// }
