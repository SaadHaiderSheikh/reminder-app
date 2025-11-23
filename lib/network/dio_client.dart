import 'package:dio/dio.dart';
import 'header_interceptor.dart';
import 'error_interceptor.dart';
import 'api_urls.dart';

/// Dio client setup for network requests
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

    // Add interceptors
    dio.interceptors.add(HeaderInterceptor()); // Add custom headers like token
    dio.interceptors.add(ErrorInterceptor()); // Handle network errors globally

    // Optional: Log requests/responses (uncomment if needed)
    // dio.interceptors.add(LogInterceptor(
    //   requestBody: true,
    //   responseBody: true,
    //   requestHeader: true,
    // ));

    return dio;
  }
}
