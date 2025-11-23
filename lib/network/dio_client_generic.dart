import 'package:dio/dio.dart';
import 'api_urls.dart';
import 'header_interceptor.dart';
import 'error_interceptor.dart';

/// Dio client with interceptors for Lead Management API
class DioClientGeneric {
  static Dio createDio() {
    final String baseUrl = ApiUrls.BaseUrl;

    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );

    // Add authorization headers, content-type, etc.
    dio.interceptors.add(HeaderInterceptor());

    // Logs requests & responses for debugging
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        requestHeader: true,
        responseHeader: false,
      ),
    );

    // Handles network errors globally
    dio.interceptors.add(ErrorInterceptor());

    return dio;
  }
}
