import 'package:dio/dio.dart';

/// Dummy HeaderInterceptor
/// You can replace the logic later with actual user/token headers
class HeaderInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Add dummy headers for now
    options.headers.addAll({
      "USER_ID": 0,
      "GUEST_ID": "DUMMY_GUEST",
      "SELLER_ID": 0,
      "Content-Type": "application/json",
      "CURR_ID": "1",
      "LANG_ID": "1",
    });

    // Continue request
    handler.next(options);
  }
}
