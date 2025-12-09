import 'package:dio/dio.dart';
import 'package:flutter_app/Auth/forgot_pass/forgot_pass_modal.dart';
import 'package:flutter_app/network/api_urls.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'forgot_pass_repo.g.dart';

@riverpod
VerifyEmailRepository verifyEmailRepository(VerifyEmailRepositoryRef ref) {
  return VerifyEmailRepository();
}

class VerifyEmailRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

  Future<VerifyEmailResponse> verifyEmail(String email) async {
    print(" Sending email verify request: $email");

    final response = await _dio.post(
      ApiUrls.verifyEmail,
      queryParameters: {"Email": email},
    );

    print(" Verify Email Response: ${response.data}");

    return VerifyEmailResponse.fromJson(response.data);
  }
}
