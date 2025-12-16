import 'package:flutter_app/custom_widgets/filters/filters_modal.dart';
import 'package:flutter_app/custom_widgets/filters/filters_repo.dart';
import 'package:flutter_app/export.dart';
import 'package:flutter_app/network/user_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'filters_controller.g.dart';

@riverpod
class LeadStatsController extends _$LeadStatsController {
  @override
  Future<LeadStatsData> build() async {
    // Pehle se hi initial data load karo
    print("🔄 Loading initial lead stats...");
    final repo = ref.read(leadStatsRepositoryProvider);

    try {
      // ✅ **Correct way to get userId from LocalStorage**
      final userId = await LocalStorage.getUserId();
      print("✅ User ID from LocalStorage in build(): $userId");

      final response = await repo.getLeadStats(
        LeadStatsFilterRequest(userId: userId),
      );

      print("✅ Initial data loaded: ${response.data?.totalLeads ?? 0} leads");
      return response.data ??
          LeadStatsData(
            totalLeads: 0,
            followUpsLeads: 0,
            closedLeased: 0,
            deadLeads: 0,
            userId: userId,
          );
    } catch (e) {
      print("❌ Error loading initial stats: $e");

      // Even in error, get userId
      final userId = await LocalStorage.getUserId();
      return LeadStatsData(
        totalLeads: 0,
        followUpsLeads: 0,
        closedLeased: 0,
        deadLeads: 0,
        userId: userId,
      );
    }
  }

  Future<void> loadStats(LeadStatsFilterRequest request) async {
    print("🔄 Loading filtered lead stats...");
    state = const AsyncLoading();

    try {
      final repo = ref.read(leadStatsRepositoryProvider);

      // ✅ **Always get fresh userId from LocalStorage**
      final userId = await LocalStorage.getUserId();
      print("✅ User ID for filtered request: $userId");

      // ✅ Ensure userId is ALWAYS included in request
      final finalRequest = LeadStatsFilterRequest(
        industryName: request.industryName,
        businessName: request.businessName,
        leadStatus: request.leadStatus,
        fromDate: request.fromDate,
        toDate: request.toDate,
        // ✅ **Priority: request userId > LocalStorage userId**
        userId: request.userId ?? userId,
      );

      print("📤 Final Request with userId: ${finalRequest.userId}");
      final response = await repo.getLeadStats(finalRequest);

      print("✅ Filtered data loaded successfully");
      state = AsyncValue.data(
        response.data ??
            LeadStatsData(
              totalLeads: 0,
              followUpsLeads: 0,
              closedLeased: 0,
              deadLeads: 0,
              userId: finalRequest.userId,
            ),
      );
    } catch (e) {
      print("❌ Error in loadStats: $e");
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}
