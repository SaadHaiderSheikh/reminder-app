
class CreadLead {
  bool? success;
  Null? message;
  Data? data; // individualName is here
  Null? error;

  CreadLead({this.success, this.message, this.data, this.error});

  CreadLead.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    error = json['error'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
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
  User? user;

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
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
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
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  int? userID;
  String? email;
  String? passwordHash;

  User({this.userID, this.email, this.passwordHash});

  User.fromJson(Map<String, dynamic> json) {
    userID = json['userID'];
    email = json['email'];
    passwordHash = json['passwordHash'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userID'] = this.userID;
    data['email'] = this.email;
    data['passwordHash'] = this.passwordHash;
    return data;
  }
}
