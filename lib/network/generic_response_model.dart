/// Generic response model for endpoints that return a simple message
class GenericResponseModel {
  final String message;

  GenericResponseModel({required this.message});

  factory GenericResponseModel.fromJson(Map<String, dynamic> json) {
    return GenericResponseModel(
      message: json['message'] ??
          json['Message'] ??
          'Operation completed', // Fallback message
    );
  }

  Map<String, dynamic> toJson() => {
    'message': message,
  };

  @override
  String toString() => 'GenericResponseModel(message: $message)';
}
