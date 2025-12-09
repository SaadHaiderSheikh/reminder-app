class ChangePasswordRequest {
  final String? email;
  final String? newPassword;

  ChangePasswordRequest({required this.email, required this.newPassword});

  Map<String, dynamic> toJson() => {"email": email, "newPassword": newPassword};
}

class ChangePasswordResponse {
  final bool success;
  final String? message;
  final ChangePasswordData data;
  final String? error;

  ChangePasswordResponse({
    required this.success,
    this.message,
    required this.data,
    this.error,
  });

  factory ChangePasswordResponse.fromJson(Map<String, dynamic> json) {
    return ChangePasswordResponse(
      success: json["success"] ?? false,
      message: json["message"],
      error: json["error"],
      data: ChangePasswordData.fromJson(json["data"]),
    );
  }
}

class ChangePasswordData {
  final String message;

  ChangePasswordData({required this.message});

  factory ChangePasswordData.fromJson(Map<String, dynamic> json) =>
      ChangePasswordData(message: json["message"] ?? "");
}
