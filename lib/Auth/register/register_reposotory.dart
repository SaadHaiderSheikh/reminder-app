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
    print("SIGNUP REQUEST  ${request.toJson()}");

    final response = await _dio.post(ApiUrls.register, data: request.toJson());

    print("SIGNUP RESPONSE  ${response.data}");

    return RegisterResponse.fromJson(response.data);
  }
}
