import 'package:flutter_app/custom_widgets/filters/filters_modal.dart';
import 'package:flutter_app/custom_widgets/filters/filters_repo.dart';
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
      final response = await repo.getLeadStats(LeadStatsFilterRequest());
      print("✅ Initial data loaded: ${response.data?.totalLeads ?? 0} leads");
      return response.data ?? LeadStatsData(
        totalLeads: 0,
        followUpsLeads: 0,
        closedLeased: 0,
        deadLeads: 0,
      );
    } catch (e) {
      print("❌ Error loading initial stats: $e");
      return LeadStatsData(
        totalLeads: 0,
        followUpsLeads: 0,
        closedLeased: 0,
        deadLeads: 0,
      );
    }
  }

  Future<void> loadStats(LeadStatsFilterRequest request) async {
    print("🔄 Loading filtered lead stats...");
    state = const AsyncLoading();
    
    try {
      final repo = ref.read(leadStatsRepositoryProvider);
      final response = await repo.getLeadStats(request);
      
      print("✅ Filtered data loaded successfully");
      state = AsyncValue.data(
        response.data ?? LeadStatsData(
          totalLeads: 0,
          followUpsLeads: 0,
          closedLeased: 0,
          deadLeads: 0,
        ),
      );
    } catch (e) {
      print("❌ Error in loadStats: $e");
      state = AsyncValue.error(e, StackTrace.current);
    }
  }
}

  // Future<void> loadStats(LeadStatsFilterRequest request) async {
  //   state = const AsyncLoading();

  //   final repo = ref.read(leadStatsRepositoryProvider);

  //   final response = await repo.getLeadStats(request);

  //   state = AsyncData(response.data);
  // }