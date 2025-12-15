class LeadReminderResponse {
  final bool success;
  final String? message;
  final List<LeadReminderModel> data;
  final String? error;

  LeadReminderResponse({
    required this.success,
    this.message,
    required this.data,
    this.error,
  });

  factory LeadReminderResponse.fromJson(Map<String, dynamic> json) {
    return LeadReminderResponse(
      success: json['success'] ?? false,
      message: json['message'],
      data: (json['data'] as List<dynamic>)
          .map((e) => LeadReminderModel.fromJson(e))
          .toList(),
      error: json['error'],
    );
  }
}

class LeadReminderModel {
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

  LeadReminderModel({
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

  factory LeadReminderModel.fromJson(Map<String, dynamic> json) {
    return LeadReminderModel(
      leadReminderId: json['leadReminderId'],
      userid: json['userId'],
      individualName: json['individualName'],
      designation: json['designation'],
      company: json['company'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      businessName: json['businessName'],
      locationAddress: json['locationAddress'],
      industryType: json['industryType'],
      notes: json['notes'],
      reminderDateTime: DateTime.parse(json['reminderDateTime']),
      leadEnumID: json['leadEnumID'],
    );
  }
}
