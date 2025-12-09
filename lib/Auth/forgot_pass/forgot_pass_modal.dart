class VerifyEmailResponse {
  final bool success;
  final String? message;
  final VerifyEmailData data;
  final String? error;

  VerifyEmailResponse({
    required this.success,
    this.message,
    required this.data,
    this.error,
  });

  factory VerifyEmailResponse.fromJson(Map<String, dynamic> json) {
    return VerifyEmailResponse(
      success: json['success'] ?? false,
      message: json['message'],
      error: json['error'],
      data: VerifyEmailData.fromJson(json['data']),
    );
  }
}

class VerifyEmailData {
  final bool exists;

  VerifyEmailData({required this.exists});

  factory VerifyEmailData.fromJson(Map<String, dynamic> json) =>
      VerifyEmailData(exists: json['exists'] ?? false);
}
