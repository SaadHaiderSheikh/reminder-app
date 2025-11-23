import 'package:dio/dio.dart';

/// Custom network exception for consistent error handling
class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  NetworkException(this.message, {this.statusCode});

  /// Converts DioException to NetworkException
  factory NetworkException.fromDioError(DioException error) {
    String errorMessage = "Something went wrong. Please try again later.";
    int? code;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        errorMessage = "No internet connection. Please check your network.";
        break;

      case DioExceptionType.badResponse:
        code = error.response?.statusCode;
        final data = error.response?.data;

        String? serverMessage;
        if (data is Map<String, dynamic>) {
          serverMessage = data['ResponseMessage'] ??
              data['responseMessage'] ??
              data['message'] ??
              data['error'] ??
              data['errorMessage'];
        }

        switch (code) {
          case 400:
            errorMessage = serverMessage ?? "Bad Request — Please check your input.";
            break;
          case 401:
            errorMessage = serverMessage ?? "Unauthorized — Please log in again.";
            break;
          case 403:
            errorMessage = serverMessage ?? "Forbidden — You don’t have permission.";
            break;
          case 404:
            errorMessage = serverMessage ?? "Not Found — The requested resource doesn’t exist.";
            break;
          case 408:
            errorMessage = serverMessage ?? "Request Timeout — Please try again.";
            break;
          case 422:
            errorMessage = serverMessage ?? "Unprocessable Entity — Some fields are invalid.";
            break;
          case 429:
            errorMessage = serverMessage ?? "Too Many Requests — Please slow down.";
            break;
          case 500:
            errorMessage = serverMessage ?? "Server Error — Please try again later.";
            break;
          case 502:
            errorMessage = serverMessage ?? "Bad Gateway — Server communication failed.";
            break;
          case 503:
            errorMessage = serverMessage ?? "Service Unavailable — Please try again shortly.";
            break;
          default:
            errorMessage = serverMessage ??
                "Unexpected error (${code ?? 'Unknown Code'}). Please try again.";
        }
        break;

      case DioExceptionType.cancel:
        errorMessage = "Request cancelled.";
        break;

      default:
        errorMessage = error.message ?? "Unexpected network error occurred.";
        break;
    }

    // Clean up any "Exception:" text
    errorMessage = errorMessage.replaceAll(RegExp(r'Exception[:]?'), '').trim();

    return NetworkException(errorMessage, statusCode: code);
  }

  @override
  String toString() => message;
}
