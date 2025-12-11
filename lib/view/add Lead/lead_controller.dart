// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'lead_repository.dart';
// import 'model/create_lead.dart';

// part 'lead_controller.g.dart';

// @riverpod
// class LeadController extends _$LeadController {
//   @override
//   AsyncValue<List<CreadLead>> build() {
//     fetchLeads(); // automatically fetch on init
//     return const AsyncValue.loading();
//   }

//   Future<void> fetchLeads() async {
//     try {
//       final leads = await ref.read(leadRepositoryProvider).getAllLeads();
//       state = AsyncValue.data(leads);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }

//   Future<void> addLead(CreadLead lead) async {
//     try {
//       final newLead = await ref.read(leadRepositoryProvider).addLead(lead);
//       if (newLead != null) {
//         final currentLeads = state.value ?? [];
//         state = AsyncValue.data([...currentLeads, newLead]);
//       }
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }

//   Future<void> updateLead(CreadLead lead) async {
//     try {
//       final updatedLead = await ref.read(leadRepositoryProvider).updateLead(lead);
//       if (updatedLead != null) {
//         final updatedList = state.value
//             ?.map((e) => e.leadReminderId == lead.leadReminderId ? updatedLead : e)
//             .toList();
//         state = AsyncValue.data(updatedList ?? []);
//       }
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }

//   Future<void> deleteLead(int id) async {
//     try {
//       final success = await ref.read(leadRepositoryProvider).deleteLead(id);
//       if (success) {
//         final filteredList = state.value?.where((e) => e.leadReminderId != id).toList();
//         state = AsyncValue.data(filteredList ?? []);
//       }
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
// }
