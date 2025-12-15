import 'package:flutter_app/custom_widgets/filters/filters_modal.dart';
import 'package:flutter_app/custom_widgets/filters/filters_repo.dart';
import 'package:flutter_app/export.dart';
import 'package:flutter_app/network/user_provider';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'filters_controller.g.dart';

@riverpod
class LeadStatsController extends _$LeadStatsController {
  // Store userId for initial load
  int? _currentUserId;

  @override
  Future<LeadStatsData> build() async {
    // Pehle se hi initial data load karo
    print("🔄 Loading initial lead stats...");
    final repo = ref.read(leadStatsRepositoryProvider);

    try {
      // ✅ Get userId from auth/provider - FIX CASTING ISSUE
      final userId = await _getUserId(ref);
      _currentUserId = userId;

      final response = await repo.getLeadStats(
        LeadStatsFilterRequest(userId: userId), // ✅ Pass userId
      );

      print("✅ Initial data loaded: ${response.data?.totalLeads ?? 0} leads");
      return response.data ??
          LeadStatsData(
            totalLeads: 0,
            followUpsLeads: 0,
            closedLeased: 0,
            deadLeads: 0,
            userId: userId, // ✅ Add userId
          );
    } catch (e) {
      print("❌ Error loading initial stats: $e");
      return LeadStatsData(
        totalLeads: 0,
        followUpsLeads: 0,
        closedLeased: 0,
        deadLeads: 0,
        userId: _currentUserId ?? 1, // ✅ Add userId
      );
    }
  }

  Future<void> loadStats(LeadStatsFilterRequest request) async {
    print("🔄 Loading filtered lead stats...");
    state = const AsyncLoading();

    try {
      final repo = ref.read(leadStatsRepositoryProvider);

      // ✅ Ensure userId is ALWAYS included in request
      final finalRequest = LeadStatsFilterRequest(
        industryName: request.industryName,
        businessName: request.businessName,
        leadStatus: request.leadStatus,
        fromDate: request.fromDate,
        toDate: request.toDate,
        // ✅ Always include userId (priority: request > stored > default)
        userId: request.userId ?? _currentUserId ?? 1,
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

  // ✅ Helper method to get userId - FIXED
  Future<int> _getUserId(Ref ref) async {
    // ✅ Change WidgetRef to Ref
    // Method 1: From your userId provider
    try {
      // Agar aapke paas userIdProvider hai
      final userId = ref.read(userIdProvider);
      if (userId != null && userId > 0) {
        return userId;
      }
    } catch (e) {
      print("⚠️ Could not get userId from provider: $e");
    }

    // Method 2: From shared preferences
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedUserId = prefs.getInt('user_id');
      if (savedUserId != null && savedUserId > 0) {
        return savedUserId;
      }
    } catch (e) {
      print("⚠️ Could not get userId from SharedPreferences: $e");
    }

    // Method 3: Default (testing)
    print("⚠️ Using default userId: 1");
    return 1;
  }
}
// @riverpod
// class LeadStatsController extends _$LeadStatsController {
//   @override
//   Future<LeadStatsData> build() async {
//     // Pehle se hi initial data load karo
//     print("🔄 Loading initial lead stats...");
//     final repo = ref.read(leadStatsRepositoryProvider);
//     try {
//       final response = await repo.getLeadStats(LeadStatsFilterRequest());
//       print("✅ Initial data loaded: ${response.data?.totalLeads ?? 0} leads");
//       return response.data ?? LeadStatsData(
//         totalLeads: 0,
//         followUpsLeads: 0,
//         closedLeased: 0,
//         deadLeads: 0,
//       );
//     } catch (e) {
//       print("❌ Error loading initial stats: $e");
//       return LeadStatsData(
//         totalLeads: 0,
//         followUpsLeads: 0,
//         closedLeased: 0,
//         deadLeads: 0,
//       );
//     }
//   }

//   Future<void> loadStats(LeadStatsFilterRequest request) async {
//     print("🔄 Loading filtered lead stats...");
//     state = const AsyncLoading();
    
//     try {
//       final repo = ref.read(leadStatsRepositoryProvider);
//       final response = await repo.getLeadStats(request);
      
//       print("✅ Filtered data loaded successfully");
//       state = AsyncValue.data(
//         response.data ?? LeadStatsData(
//           totalLeads: 0,
//           followUpsLeads: 0,
//           closedLeased: 0,
//           deadLeads: 0,
//         ),
//       );
//     } catch (e) {
//       print("❌ Error in loadStats: $e");
//       state = AsyncValue.error(e, StackTrace.current);
//     }
//   }
// }
