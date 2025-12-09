import 'package:dio/dio.dart';
import 'package:flutter_app/Auth/change_password/change_passeord_modal.dart';
import 'package:flutter_app/network/api_urls.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'change_passeord_repo.g.dart';

@riverpod
ChangePasswordRepository changePasswordRepository(ChangePasswordRepositoryRef ref) {
  return ChangePasswordRepository();
}

class ChangePasswordRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

  Future<ChangePasswordResponse> changePassword(ChangePasswordRequest request) async {
    print("📤 Sending Change Password Body: ${request.toJson()}");

    final response = await _dio.post(
      ApiUrls.changePassword,
      data: request.toJson(),
    );

    print("📥 Change Password Response: ${response.data}");

    return ChangePasswordResponse.fromJson(response.data);
  }
}
