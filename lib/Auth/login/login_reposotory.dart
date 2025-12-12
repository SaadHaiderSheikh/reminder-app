import 'package:dio/dio.dart';
import 'package:flutter_app/Auth/login/login_modal.dart';
import 'package:flutter_app/network/api_urls.dart';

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

    final response = await _dio.post(
      ApiUrls.login,
      data: request.toJson(),
    );

    print("📥 Full Response: ${response.data}");
    print("📥 Status Code: ${response.statusCode}");
    print("📥 Success: ${response.data["success"]}");
    print("📥 Message: ${response.data["message"]}");
    print("📥 Error: ${response.data["error"]}");
    print("📥 Full Name in data: ${response.data["data"]["fullName"]}");

    return LoginResponse.fromJson(response.data);
  }
  on DioException catch (e) {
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
  }
  catch (e) {
    print("❌ Unknown Error: $e");
    print("❌ Stack Trace: ${e.toString()}");
    throw "Something went wrong. Please try again!";
  }
}

  // Future<LoginResponse> login(LoginRequest request) async {
  //   try {
  //     print("📤 Sending Body: ${request.toJson()}");

  //     final response = await _dio.post(
  //       ApiUrls.login,
  //       data: request.toJson(),
  //     );

  //     print("📥 Response: ${response.data}");

  //     return LoginResponse.fromJson(response.data);
  //   }

  //   // ---------------- ERROR HANDLING ----------------
  //   on DioException catch (e) {
  //     print("❌ Dio Error: ${e.response?.data}");

  //     final backendMessage =
  //         e.response?.data["message"] ?? e.response?.data["error"];

  //     // ---- Convert Backend Message → User Friendly ----
  //     final friendlyMessage = _convertToFriendlyError(backendMessage);

  //     throw friendlyMessage;
  //   }

  //   catch (e) {
  //     print("❌ Unknown Error: $e");
  //     throw "Something went wrong. Please try again!";
  //   }
  // }

  // --------- MAP BACKEND ERROR TO USER FRIENDLY TEXT ---------
  String _convertToFriendlyError(String? msg) {
    if (msg == null) return "Login failed. Please try again.";

    msg = msg.toLowerCase();

    if (msg.contains("invalid") || msg.contains("cerdentials")) {
      return "Invalid email or password.";
    }

    if (msg.contains("not found")) {
      return "Account not found.";
    }

    if (msg.contains("blocked")) {
      return "Your account is blocked. Contact support.";
    }

    return "Login failed. Please try again.";
  }
}


// part 'login_reposotory.g.dart';

// @riverpod
// LoginRepository loginRepository(LoginRepositoryRef ref) {
//   return LoginRepository();
// }

// class LoginRepository {
//   final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

//   Future<LoginResponse> login(LoginRequest request) async {
//     try {
//       print(" Sending Body: ${request.toJson()}");

//       final response = await _dio.post(ApiUrls.login, data: request.toJson());

//       print(" Response: ${response.data}");

//       return LoginResponse.fromJson(response.data);
//     }
//     // ------------- ERROR HANDLING HERE -------------
//     on DioException catch (e) {
//       print(" Dio Error: ${e.response?.data}");

//       // Backend message extract
//       final backendMessage =
//           e.response?.data["message"] ?? e.response?.data["error"];

//       if (backendMessage != null) {
//         throw backendMessage; // readable message
//       }

//       // Fallback message
//       throw "Login failed. Please try again.";
//     } catch (e) {
//       print(" Unknown Error: $e");
//       throw "Something went wrong!";
//     }
//   }
// }

// part 'login_reposotory.g.dart';

// @riverpod
// LoginRepository loginRepository(LoginRepositoryRef ref) {
//   return LoginRepository();
// }

// class LoginRepository {
//   final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

//   Future<LoginResponse> login(LoginRequest request) async {
//     print("Sending Body: ${request.toJson()}");

//     final response = await _dio.post(ApiUrls.login, data: request.toJson());

//     print("Response: ${response.data}");

//     return LoginResponse.fromJson(response.data);
//   }
// }
