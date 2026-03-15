class RecentActivityResponse {
  final bool success;
  final String? message;
  final List<RecentActivityModel> data;
  final String? error;

  RecentActivityResponse({
    required this.success,
    this.message,
    required this.data,
    this.error,
  });
//
  factory RecentActivityResponse.fromJson(Map<String, dynamic> json) {
    return RecentActivityResponse(
      success: json['success'] ?? false,
      message: json['message'],
      error: json['error'],
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => RecentActivityModel.fromJson(e))
          .toList(),
    );
  }
}

class RecentActivityModel {
  final int leadReminderId;
  final int userid;

  final String individualName;
  final String designation;
  final String company;
  final String email;
  final String phoneNumber;
  final String businessName;
  final String locationAddress;
  final String industryType;
  final String notes;
  final DateTime reminderDateTime;
  final int leadEnumID;

  RecentActivityModel({
    required this.leadReminderId,
    required this.userid,

    required this.individualName,
    required this.designation,
    required this.company,
    required this.email,
    required this.phoneNumber,
    required this.businessName,
    required this.locationAddress,
    required this.industryType,
    required this.notes,
    required this.reminderDateTime,
    required this.leadEnumID,
  });

  factory RecentActivityModel.fromJson(Map<String, dynamic> json) {
    return RecentActivityModel(
      leadReminderId: json["leadReminderId"] ?? 0,
      userid: json["UserId"] ?? json["userid"] ?? json["userId"] ?? 0,

      individualName: json["individualName"] ?? "",
      designation: json["designation"] ?? "",
      company: json["company"] ?? "",
      email: json["email"] ?? "",
      phoneNumber: json["phoneNumber"] ?? "",
      businessName: json["businessName"] ?? "",
      locationAddress: json["locationAddress"] ?? "",
      industryType: json["industryType"] ?? "",
      notes: json["notes"] ?? "",
      reminderDateTime: DateTime.parse(json["reminderDateTime"]),
      leadEnumID: json["leadEnumID"],
    );
  }
}
