class GetAllLeadList {
  bool? success;
  Null? message;
  List<Data>? data;
  Null? error;

  GetAllLeadList({this.success, this.message, this.data, this.error});

  GetAllLeadList.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['error'] = this.error;
    return data;
  }
}

class Data {
  int? leadReminderId;
  String? individualName;
  String? designation;
  String? company;
  String? email;
  String? phoneNumber;
  String? businessName;
  String? locationAddress;
  String? industryType;
  String? notes;
  String? reminderDateTime;
  int? leadEnumID;
  int? userId;
  Null? user;

  Data(
      {this.leadReminderId,
        this.individualName,
        this.designation,
        this.company,
        this.email,
        this.phoneNumber,
        this.businessName,
        this.locationAddress,
        this.industryType,
        this.notes,
        this.reminderDateTime,
        this.leadEnumID,
        this.userId,
        this.user});

  Data.fromJson(Map<String, dynamic> json) {
    leadReminderId = json['leadReminderId'];
    individualName = json['individualName'];
    designation = json['designation'];
    company = json['company'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    businessName = json['businessName'];
    locationAddress = json['locationAddress'];
    industryType = json['industryType'];
    notes = json['notes'];
    reminderDateTime = json['reminderDateTime'];
    leadEnumID = json['leadEnumID'];
    userId = json['userId'];
    user = json['user'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['leadReminderId'] = this.leadReminderId;
    data['individualName'] = this.individualName;
    data['designation'] = this.designation;
    data['company'] = this.company;
    data['email'] = this.email;
    data['phoneNumber'] = this.phoneNumber;
    data['businessName'] = this.businessName;
    data['locationAddress'] = this.locationAddress;
    data['industryType'] = this.industryType;
    data['notes'] = this.notes;
    data['reminderDateTime'] = this.reminderDateTime;
    data['leadEnumID'] = this.leadEnumID;
    data['userId'] = this.userId;
    data['user'] = this.user;
    return data;
  }
}
