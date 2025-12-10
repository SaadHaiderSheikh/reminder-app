import 'package:dio/dio.dart';
import 'package:flutter_app/network/api_urls.dart';
import 'package:flutter_app/view/follow_up/recent_activities_modal.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recent_activities_repo.g.dart';

@riverpod
RecentActivityRepository recentActivityRepository(
  RecentActivityRepositoryRef ref,
) {
  return RecentActivityRepository();
}

class RecentActivityRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

  Future<RecentActivityResponse> getRecentActivities() async {
    try {
      final response = await _dio.get(ApiUrls.getFollowUp);

      print("📥 API Response: ${response.data}");

      return RecentActivityResponse.fromJson(response.data);
    } catch (e) {
      throw "Unable to load recent activities";
    }
  }
}
