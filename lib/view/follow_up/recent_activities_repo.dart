import 'package:dio/dio.dart';
import 'package:flutter_app/network/api_urls.dart';
import 'package:flutter_app/network/user_provider.dart';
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

  Future<RecentActivityResponse> getRecentActivities({int? userId}) async {
    try {
      // ✅ **Get user ID from LocalStorage if not provided**
      final finalUserId = userId ?? await LocalStorage.getUserId();
      
      print("📤 Getting recent activities for user ID: $finalUserId");
      
      final response = await _dio.get(
        ApiUrls.getFollowUp,
        queryParameters: {
          'userId': finalUserId, // ✅ Add userId parameter
        },
      );

      print("📥 API Response: ${response.data}");
      print("📥 User ID in request: $finalUserId");

      return RecentActivityResponse.fromJson(response.data);
    } catch (e) {
      print("❌ Error loading recent activities: $e");
      if (e is DioException) {
        print("❌ Dio Error Response: ${e.response?.data}");
        print("❌ Dio Error Status: ${e.response?.statusCode}");
      }
      throw "Unable to load recent activities";
    }
  }
  
  // ✅ **Optional: Get activities by specific user**
  Future<RecentActivityResponse> getUserActivities(int userId) async {
    return getRecentActivities(userId: userId);
  }
}

// @riverpod
// RecentActivityRepository recentActivityRepository(
//   RecentActivityRepositoryRef ref,
// ) {
//   return RecentActivityRepository();
// }

// class RecentActivityRepository {
//   final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

//   Future<RecentActivityResponse> getRecentActivities() async {
//     try {
//       final response = await _dio.get(ApiUrls.getFollowUp);

//       print("📥 API Response: ${response.data}");

//       return RecentActivityResponse.fromJson(response.data);
//     } catch (e) {
//       throw "Unable to load recent activities";
//     }
//   }
// }
