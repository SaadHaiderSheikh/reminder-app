import 'dart:async';

import 'package:flutter_app/network/user_provider.dart';
import 'package:flutter_app/view/follow_up/recent_activities_modal.dart';
import 'package:flutter_app/view/follow_up/recent_activities_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recent_activities_controller.g.dart';

@riverpod
class RecentActivityController extends _$RecentActivityController {
  int? _currentUserId;

  @override
  Future<List<RecentActivityModel>> build() async {
    print("🔄 Building RecentActivityController...");
    return await loadActivities();
  }

  Future<List<RecentActivityModel>> loadActivities({int? userId}) async {
    print("🔄 Loading activities...");
    try {
      final repo = ref.read(recentActivityRepositoryProvider);

      // ✅ **Get user ID (parameter > stored)**
      final finalUserId = userId ?? await LocalStorage.getUserId();
      _currentUserId = finalUserId;

      print("📤 Loading activities for user ID: $finalUserId");

      final response = await repo.getRecentActivities(userId: finalUserId);

      // ✅ **Filter by current user if backend doesn't filter**
      var filteredData = response.data;

      // Agar backend filter nahi karta to frontend mein filter karo
      if (response.data.isNotEmpty &&
          response.data.first.userid != finalUserId) {
        print("⚠️ Backend didn't filter by user, filtering locally...");
        filteredData = response.data
            .where((activity) => activity.userid == finalUserId)
            .toList();
      }

      print("✅ Loaded ${filteredData.length} activities for user $finalUserId");
      return filteredData;
    } catch (e) {
      print("❌ Error loading activities: $e");
      rethrow;
    }
  }

  Future<void> refresh({int? userId}) async {
    print("🔄 Refreshing activities...");
    state = const AsyncLoading();
    try {
      state = AsyncData(await loadActivities(userId: userId));
    } catch (e) {
      print("❌ Error refreshing activities: $e");
      state = AsyncError(e, StackTrace.current);
    }
  }

  // ✅ **Get current user ID**
  int? get currentUserId => _currentUserId;
}
