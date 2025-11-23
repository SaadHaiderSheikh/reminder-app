/// Serializable interface for any model
abstract class Serializable {
  Map<String, dynamic> toJson();
}

/// Generic base model for structured API responses
class BaseModel<T extends Serializable> {
  int? responseCode;
  String? responseMessage;
  bool? success;
  T? data;

  BaseModel({this.responseCode, this.responseMessage, this.success, this.data});

  factory BaseModel.fromJson(Map<String, dynamic> json, T Function(Map<String, dynamic>) create) {
    return BaseModel<T>(
      responseCode: json["ResponseCode"],
      responseMessage: json["ResponseMessage"],
      success: json["Success"],
      data: create(json["Data"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "ResponseCode": responseCode,
    "ResponseMessage": responseMessage,
    "Data": data?.toJson(),
    "Success": success,
  };
}

/// Generic base model without Serializable constraint
class BaseModelNew<T> {
  final int? responseCode;
  final bool? success;
  final String? responseMessage;
  final T? data;

  BaseModelNew({this.responseCode, this.success, this.responseMessage, this.data});

  factory BaseModelNew.fromJson(Map<String, dynamic> json, T Function(dynamic) fromJson) {
    return BaseModelNew<T>(
      responseCode: json['ResponseCode'] as int? ?? 0,
      success: json['Success'] as bool? ?? false,
      responseMessage: json['ResponseMessage'] as String? ?? '',
      data: fromJson(json['Data']),
    );
  }
}

/// Base model for API responses that return string/plain data
class BaseStringModel {
  final int? responseCode;
  final bool? success;
  final String? responseMessage;
  final String? data;

  BaseStringModel({this.responseCode, this.success, this.responseMessage, this.data});

  factory BaseStringModel.fromJson(Map<String, dynamic> json) {
    return BaseStringModel(
      responseCode: json['ResponseCode'] as int? ?? 0,
      success: json['Success'] as bool? ?? false,
      responseMessage: json['ResponseMessage'] as String? ?? '',
      data: _parseData(json['Data']),
    );
  }

  static String? _parseData(dynamic data) {
    if (data is String) return data;
    if (data is Map<String, dynamic> || data is List) return data.toString();
    if (data != null) return data.toString();
    return null;
  }

  Map<String, dynamic> toJson() => {
    'ResponseCode': responseCode,
    'Success': success,
    'ResponseMessage': responseMessage,
    'Data': data,
  };

  @override
  String toString() {
    return 'BaseStringModel(responseCode: $responseCode, success: $success, responseMessage: $responseMessage, data: $data)';
  }
}
