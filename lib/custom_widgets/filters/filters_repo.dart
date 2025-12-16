import 'package:dio/dio.dart';
import 'package:flutter_app/custom_widgets/filters/filters_modal.dart';
import 'package:flutter_app/network/user_provider.dart';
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
      // ✅ **First, verify we have the correct user ID**
      final storageUserId = await LocalStorage.getUserId();
      print("📦 User ID from LocalStorage in repo: $storageUserId");

      // ✅ **Create final request with correct user ID**
      // If request has userId, use it, otherwise use from storage
      final finalRequest = LeadStatsFilterRequest(
        userId: request.userId ?? storageUserId,
        industryName: request.industryName,
        businessName: request.businessName,
        leadStatus: request.leadStatus,
        fromDate: request.fromDate,
        toDate: request.toDate,
      );

      print("📤 Lead Stats Request URL: ${ApiUrls.filter}");
      print("📤 Final Request Params: ${finalRequest.toJson()}");

      final response = await _dio.get(
        ApiUrls.filter,
        queryParameters: finalRequest.toJson(),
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
