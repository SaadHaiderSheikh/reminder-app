class LoginRequest {
  final String email;
  final String password;

  LoginRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() => {"email": email, "password": password};
}

class LoginResponse {
  final bool success;
  final String? message;
  final LoginData data;
  final String? error;

  LoginResponse({
    required this.success,
    required this.message,
    required this.data,
    required this.error,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json["success"],
      message: json["message"],
      error: json["error"],
      data: LoginData.fromJson(json["data"]),
    );
  }
}

class LoginData {
  final int userID;
  final int employeeID;
  final int roleID;
  final String fullName;

  LoginData({
    required this.userID,
    required this.employeeID,
    required this.roleID,
    required this.fullName,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) {
    return LoginData(
      userID: json["userID"],
      employeeID: json["employeeID"],
      roleID: json["roleID"],
      fullName: json["fullName"] ?? "",
    );
  }
}
