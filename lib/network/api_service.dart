import 'dart:convert';
import 'package:dio/dio.dart';
import 'dio_client_generic.dart';
import 'base_model.dart';
import 'execption.dart';

class ApiService {
  final Dio _dio = DioClientGeneric.createDio();

  /// Generic GET request
  Future<BaseModelNew<T>> get<T>(
      String endpoint, {
        Map<String, dynamic>? queryParameters,
        required T Function(dynamic) fromJson,
      }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );

      return BaseModelNew<T>.fromJson(response.data, fromJson);
    } on DioException catch (dioError) {
      throw NetworkException.fromDioError(dioError);
    } catch (e) {
      throw Exception('Failed to GET data: $e');
    }
  }

  /// Generic POST request
  Future<BaseModelNew<T>> post<T>(
      String endpoint, {
        dynamic data,
        required T Function(dynamic) fromJson,
      }) async {
    try {
      final response = await _dio.post(endpoint, data: data);
      return BaseModelNew<T>.fromJson(response.data, fromJson);
    } on DioException catch (dioError) {
      throw NetworkException.fromDioError(dioError);
    } catch (e) {
      throw Exception('Failed to POST data: $e');
    }
  }

  /// Multipart POST for file uploads
  Future<BaseModelNew<T>> postMultipart<T>(
      String endpoint, {
        required Map<String, dynamic> formData,
        required T Function(dynamic) fromJson,
      }) async {
    try {
      final dioFormData = FormData.fromMap(formData);
      final response = await _dio.post(
        endpoint,
        data: dioFormData,
        options: Options(contentType: 'multipart/form-data'),
      );
      return BaseModelNew<T>.fromJson(response.data, fromJson);
    } on DioException catch (dioError) {
      throw NetworkException.fromDioError(dioError);
    } catch (e) {
      throw Exception('Failed to POST multipart data: $e');
    }
  }

  /// GET endpoint returning a simple string or JSON
  Future<BaseStringModel> getString(
      String endpoint, {
        Map<String, dynamic>? queryParameters,
      }) async {
    try {
      final response = await _dio.get(endpoint, queryParameters: queryParameters);

      if (response.data is String) {
        try {
          final parsedJson = jsonDecode(response.data) as Map<String, dynamic>;
          return BaseStringModel.fromJson(parsedJson);
        } catch (_) {
          return BaseStringModel(
            responseCode: 200,
            success: true,
            responseMessage: response.data,
            data: response.data,
          );
        }
      } else if (response.data is Map<String, dynamic>) {
        return BaseStringModel.fromJson(response.data);
      } else {
        throw FormatException('Unexpected response type: ${response.data.runtimeType}');
      }
    } on DioException catch (dioError) {
      throw NetworkException.fromDioError(dioError);
    } catch (e) {
      throw Exception('Failed to GET string data: $e');
    }
  }
}
