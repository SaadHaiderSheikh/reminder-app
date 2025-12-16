import 'package:dio/dio.dart';
import 'package:flutter_app/Auth/login/login_modal.dart';
import 'package:flutter_app/network/api_urls.dart';
import 'package:flutter_app/network/user_provider.dart';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_reposotory.g.dart';

@riverpod
LoginRepository loginRepository(LoginRepositoryRef ref) {
  return LoginRepository();
}

class LoginRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

  Future<LoginResponse> login(LoginRequest request) async {
    try {
      print("📤 Sending Body: ${request.toJson()}");

      final response = await _dio.post(ApiUrls.login, data: request.toJson());

      print("📥 Full Response: ${response.data}");
      print("📥 Status Code: ${response.statusCode}");
      print("📥 Success: ${response.data["success"]}");
      print("📥 Message: ${response.data["message"]}");
      print("📥 Error: ${response.data["error"]}");

      // Parse response
      final loginResponse = LoginResponse.fromJson(response.data);

      // **IMPORTANT: Save user ID if login is successful**
      if (loginResponse.success && loginResponse.data != null) {
        final userId = loginResponse.data!.userID;
        print("📥 Extracted User ID: $userId");

        // **Save user ID to LocalStorage**
        await LocalStorage.saveUserId(userId);
        print("✅ User ID saved to LocalStorage: $userId");

        // Print full name from response
        print("📥 Full Name in data: ${response.data["data"]["fullName"]}");
      }

      return loginResponse;
    } on DioException catch (e) {
      print("❌ Dio Error Type: ${e.type}");
      print("❌ Dio Error Message: ${e.message}");
      print("❌ Dio Response Data: ${e.response?.data}");
      print("❌ Dio Status Code: ${e.response?.statusCode}");

      // Pehle check karo ke kya response hai
      if (e.response != null && e.response!.data != null) {
        print("❌ Backend Response: ${e.response!.data}");
      }

      final backendMessage =
          e.response?.data["message"] ?? e.response?.data["error"];

      print("❌ Extracted Message: $backendMessage");

      final friendlyMessage = _convertToFriendlyError(backendMessage);
      throw friendlyMessage;
    } catch (e) {
      print("❌ Unknown Error: $e");
      print("❌ Stack Trace: ${e.toString()}");
      throw "Something went wrong. Please try again!";
    }
  }

  // --------- MAP BACKEND ERROR TO USER FRIENDLY TEXT ---------
  String _convertToFriendlyError(dynamic msg) {
    if (msg == null) return "Login failed. Please try again.";

    final message = msg.toString().toLowerCase();

    if (message.contains("invalid") || message.contains("credentials")) {
      return "Invalid email or password.";
    }

    if (message.contains("not found")) {
      return "Account not found.";
    }

    if (message.contains("blocked")) {
      return "Your account is blocked. Contact support.";
    }

    return msg.toString();
  }
}
