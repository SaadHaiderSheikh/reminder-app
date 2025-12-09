class RegisterRequest {
  final String email;
  final String password;
  final String fullName;

  RegisterRequest({
    required this.email,
    required this.password,
    required this.fullName,
  });

  Map<String, dynamic> toJson() => {
    "email": email,
    "password": password,
    "fullName": fullName,
  };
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
