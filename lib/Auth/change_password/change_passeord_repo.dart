import 'package:dio/dio.dart';
import 'package:flutter_app/Auth/change_password/change_passeord_modal.dart';
import 'package:flutter_app/network/api_urls.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'change_passeord_repo.g.dart';

@riverpod
ChangePasswordRepository changePasswordRepository(
  ChangePasswordRepositoryRef ref,
) {
  return ChangePasswordRepository();
}

class ChangePasswordRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

  Future<ChangePasswordResponse> changePassword(
    ChangePasswordRequest request,
  ) async {
    try {
      print(" Sending Change Password Body: ${request.toJson()}");

      final response = await _dio.post(
        ApiUrls.changePassword,
        data: request.toJson(),
      );

      print(" Change Password Response: ${response.data}");

      return ChangePasswordResponse.fromJson(response.data);
    } on DioException catch (e) {
      print(" Dio Error in Change Password: ${e.response?.data}");

      final backendMessage =
          e.response?.data["message"] ?? e.response?.data["error"];

      final friendlyMessage = _convertToFriendlyError(backendMessage);

      throw friendlyMessage;
    } catch (e) {
      print("Unknown Error in Change Password: $e");
      throw "Something went wrong. Please try again!";
    }
  }

  String _convertToFriendlyError(String? msg) {
    if (msg == null) return "Password change failed. Please try again.";

    msg = msg.toLowerCase();

    if (msg.contains("invalid") || msg.contains("wrong")) {
      return "Invalid information provided.";
    }

    if (msg.contains("same") || msg.contains("previous")) {
      return "New password cannot be same as old password.";
    }

    if (msg.contains("not found") || msg.contains("does not exist")) {
      return "Account not found.";
    }

    if (msg.contains("password") && msg.contains("weak")) {
      return "Password is too weak. Please choose a stronger password.";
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

    return "Password change failed. Please try again.";
  }
}

// @riverpod
// ChangePasswordRepository changePasswordRepository(ChangePasswordRepositoryRef ref) {
//   return ChangePasswordRepository();
// }

// class ChangePasswordRepository {
//   final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

//   Future<ChangePasswordResponse> changePassword(ChangePasswordRequest request) async {
//     print(" Sending Change Password Body: ${request.toJson()}");

//     final response = await _dio.post(
//       ApiUrls.changePassword,
//       data: request.toJson(),
//     );

//     print(" Change Password Response: ${response.data}");

//     return ChangePasswordResponse.fromJson(response.data);
//   }
// }
