import 'package:dio/dio.dart';
import 'package:flutter_app/custom_widgets/filters/filters_modal.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../network/api_urls.dart';

part 'filters_repo.g.dart';


@Riverpod(keepAlive: true)
LeadStatsRepository leadStatsRepository(LeadStatsRepositoryRef ref) {
  return LeadStatsRepository();
}

class LeadStatsRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

  Future<LeadStatsResponse> getLeadStats(LeadStatsFilterRequest request) async {
    try {
      print("📤 Lead Stats Request URL: ${ApiUrls.filter}");
      print("📤 Lead Stats Request Params: ${request.toJson()}");

      final response = await _dio.get(
        ApiUrls.filter,
        queryParameters: request.toJson(),
      );

      print("📥 Lead Stats Response Status: ${response.statusCode}");
      print("📥 Lead Stats Response Data: ${response.data}");

      return LeadStatsResponse.fromJson(response.data);
    } catch (e) {
      print("❌ Error Lead Stats: $e");
      if (e is DioException) {
        print("❌ Dio Error: ${e.response?.data}");
        print("❌ Dio Error Status: ${e.response?.statusCode}");
      }
      throw "Unable to load lead stats";
    }
  }
}