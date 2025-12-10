import 'package:flutter_app/Auth/register/register_modal.dart';
import 'package:flutter_app/network/api_urls.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';

part 'register_reposotory.g.dart';

@riverpod
SignupRepository signupRepository(SignupRepositoryRef ref) {
  return SignupRepository();
}

class SignupRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

  Future<RegisterResponse> signup(RegisterRequest request) async {
    try {
      print(" Signup Request: ${request.toJson()}");

      final response = await _dio.post(
        ApiUrls.register,
        data: request.toJson(),
      );

      print(" Signup Response: ${response.data}");

      return RegisterResponse.fromJson(response.data);
    } on DioException catch (e) {
      print(" Dio Error in Signup: ${e.response?.data}");

      final backendMessage =
          e.response?.data["message"] ?? e.response?.data["error"];

      final friendlyMessage = _convertToFriendlyError(backendMessage);

      throw friendlyMessage;
    } catch (e) {
      print(" Unknown Error in Signup: $e");
      throw "Something went wrong. Please try again!";
    }
  }

  String _convertToFriendlyError(String? msg) {
    if (msg == null) return "Registration failed. Please try again.";

    msg = msg.toLowerCase();

    if (msg.contains("already") ||
        msg.contains("exist") ||
        msg.contains("duplicate")) {
      return "This email is already registered. Please use a different email or login.";
    }

    if (msg.contains("invalid")) {
      return "Invalid information provided.";
    }

    if (msg.contains("password")) {
      return "Password requirements not met.";
    }

    if (msg.contains("network") || msg.contains("connection")) {
      return "Network error. Please check your internet connection.";
    }

    if (msg.contains("server") || msg.contains("500")) {
      return "Server error. Please try again later.";
    }

    if (msg.contains("timeout")) {
      return "Request timeout. Please try again.";
    }

    return "Registration failed. Please try again.";
  }
}

///////

class EmployeeRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

  Future<bool> registerEmployee(EmployeeRegisterRequest request) async {
    try {
      print(" Employee Request: ${request.toJson()}");

      final response = await _dio.post(
        ApiUrls.registerEmployee,
        data: request.toJson(),
      );

      print(" Employee Response: ${response.data}");

      return response.data["success"] == true;
    } catch (e) {
      throw "Employee registration failed!";
    }
  }
}
