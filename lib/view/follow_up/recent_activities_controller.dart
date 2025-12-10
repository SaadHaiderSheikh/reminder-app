import 'dart:async';

import 'package:flutter_app/view/follow_up/recent_activities_modal.dart';
import 'package:flutter_app/view/follow_up/recent_activities_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recent_activities_controller.g.dart';

@riverpod
class RecentActivityController extends _$RecentActivityController {
  @override
  Future<List<RecentActivityModel>> build() async {
    return await loadActivities();
  }

  Future<List<RecentActivityModel>> loadActivities() async {
    final repo = ref.read(recentActivityRepositoryProvider);
    final response = await repo.getRecentActivities();
    return response.data;
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = AsyncData(await loadActivities());
  }
}
