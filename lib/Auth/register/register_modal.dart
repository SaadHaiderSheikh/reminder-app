class RegisterRequest {
  final String email;
  final String password;

  RegisterRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() => {"email": email, "password": password};
}

class RegisterResponse {
  final bool success;
  final String? message;
  final int id;
  final String? error;

  RegisterResponse({
    required this.success,
    required this.message,
    required this.id,
    required this.error,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      success: json["success"],
      message: json["message"],
      id: json["data"]["id"],
      error: json["error"],
    );
  }
}

/////
class EmployeeRegisterRequest {
  final int employeeID;
  final int userID;
  final String fullName;
  final String email;
  final String phoneNumber;
  final int roleID;
  final int statusID;

  EmployeeRegisterRequest({
    required this.employeeID,
    required this.userID,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.roleID,
    required this.statusID,
  });

  Map<String, dynamic> toJson() {
    return {
      "employeeID": employeeID,
      "userID": userID,
      "fullName": fullName,
      "email": email,
      "phoneNumber": phoneNumber,
      "roleID": roleID,
      "statusID": statusID,
    };
  }
}
