import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'api_urls.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiUrls.BaseUrl, // ✅ base URL added here // ✅ base URL added here// <-- ADD YOUR SERVER HOST
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  // Optional: Add interceptors
  dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));

  return dio;
});
