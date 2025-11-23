import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'execption.dart'; // Your custom NetworkException file

/// Interceptor to handle Dio errors globally
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Convert Dio error to a custom NetworkException
    final networkError = NetworkException.fromDioError(err);

    // Display error toast
    Fluttertoast.showToast(
      msg: networkError.toString(),
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
    );

    // Pass error to the next interceptor
    handler.next(err);
  }
}
