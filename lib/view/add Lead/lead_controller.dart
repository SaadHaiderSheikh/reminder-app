// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'lead_repository.dart';
// import 'model/create_lead.dart';
//
// /// LeadController Provider
// final leadControllerProvider =
// StateNotifierProvider<LeadController, AsyncValue<List<CreadLead>>>(
//         (ref) {
//       final repository = ref.read(leadRepositoryProvider);
//       return LeadController(repository);
//     });
//
// class LeadController extends StateNotifier<AsyncValue<List<CreadLead>>> {
//   final LeadRepository repository;
//
//   LeadController(this.repository) : super(const AsyncValue.loading()) {
//     fetchLeads(); // Automatically fetch on init
//   }
//
//   /// Fetch leads from backend
//   /// Fetch leads from backend (DEDUPLICATED & SAFE)
//   Future<void> fetchLeads() async {
//     try {
//       state = const AsyncValue.loading();
//
//       final apiLeads = await repository.getLeads();
//
//       final Map<int, CreadLead> uniqueMap = {};
//
//       for (final apiData in apiLeads) {
//         final id = apiData.leadReminderId;
//         if (id == null) continue;
//
//         uniqueMap[id] = CreadLead(
//           data: Data(
//             leadReminderId: apiData.leadReminderId,
//             individualName: apiData.individualName,
//             designation: apiData.designation,
//             company: apiData.company,
//             email: apiData.email,
//             phoneNumber: apiData.phoneNumber,
//             businessName: apiData.businessName,
//             locationAddress: apiData.locationAddress,
//             industryType: apiData.industryType,
//             notes: apiData.notes,
//             reminderDateTime: apiData.reminderDateTime,
//             leadEnumID: apiData.leadEnumID,
//             userId: apiData.userId,
//           ),
//         );
//       }
//
//       // Convert map → list (unique only)
//       state = AsyncValue.data(uniqueMap.values.toList());
//
//       print("✅ Fetched ${uniqueMap.length} unique leads");
//     } catch (e, st) {
//       print('[ERROR][FETCH LEADS] $e');
//       state = AsyncValue.error(e, st);
//     }
//   }
//
//
//   /// Add a new lead
//   Future<void> addLead(CreadLead lead) async {
//     try {
//       print("ℹ️ Adding lead: ${lead.data?.individualName}");
//       final newLead = await repository.addLead(lead);
//
//       // Refresh the list from backend to avoid duplicates
//       await fetchLeads();
//       print("✅ Lead added: ${newLead.data?.leadReminderId}");
//     } catch (e, st) {
//       print('[ERROR][ADD LEAD] $e');
//       state = AsyncValue.error(e, st);
//     }
//   }
//
// // Update lead, return true if success
// //   Future<bool> updateLead(CreadLead lead) async {
// //     try {
// //       await repository.updateLead(lead);
// //       await fetchLeads(); // refresh list
// //       return true;
// //     } catch (e) {
// //       print('[ERROR][UPDATE LEAD CONTROLLER] $e');
// //       return false;
// //     }
// //   }
// //
// //   // Delete lead, return true if success
// //   Future<bool> deleteLead(int leadReminderId) async {
// //     try {
// //       final success = await repository.deleteLead(leadReminderId);
// //       if (success) await fetchLeads(); // refresh list
// //       return success;
// //     } catch (e) {
// //       print('[ERROR][DELETE LEAD CONTROLLER] $e');
// //       return false;
// //     }
// //   }
//   /// Update lead (requires userId and leadReminderId)
//   Future<bool> updateLead(CreadLead lead) async {
//     try {
//       if (lead.data?.userId == null || lead.data?.leadReminderId == null) {
//         print('[ERROR][UPDATE LEAD] Missing userId or leadReminderId');
//         return false;
//       }
//
//       await repository.updateLead(
//         lead,
//         userId: lead.data!.userId!,
//         leadReminderId: lead.data!.leadReminderId!,
//       );
//
//       // Refresh the list after update
//       await fetchLeads();
//       print("✅ Lead updated: ${lead.data!.leadReminderId}");
//       return true;
//     } catch (e) {
//       print('[ERROR][UPDATE LEAD CONTROLLER] $e');
//       return false;
//     }
//   }
//
//   /// Delete lead (requires userId and leadReminderId)
//   // Future<bool> deleteLead(CreadLead lead) async {
//   //   try {
//   //     if (lead.data?.userId == null || lead.data?.leadReminderId == null) {
//   //       print('[ERROR][DELETE LEAD] Missing userId or leadReminderId');
//   //       return false;
//   //     }
//   //
//   //     final success = await repository.deleteLead(
//   //       userId: lead.data!.userId!,
//   //       leadReminderId: lead.data!.leadReminderId!,
//   //     );
//   //
//   //     if (success) await fetchLeads(); // refresh list
//   //     print(success
//   //         ? "✅ Lead deleted: ${lead.data!.leadReminderId}"
//   //         : "❌ Failed to delete lead: ${lead.data!.leadReminderId}");
//   //     return success;
//   //   } catch (e) {
//   //     print('[ERROR][DELETE LEAD CONTROLLER] $e');
//   //     return false;
//   //   }
//   // }
// // LeadController.dart
//
// // Delete lead with userId
//   Future<bool> deleteLeadWithUserId({
//     required int userId,
//     required int leadReminderId,
//   }) async {
//     try {
//       final success = await repository.deleteLead(
//         userId: userId,
//         leadReminderId: leadReminderId,
//       );
//       if (success) await fetchLeads();
//       return success;
//     } catch (e) {
//       print('[ERROR][DELETE LEAD] $e');
//       return false;
//     }
//   }
//
// }
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../export.dart';
import 'lead_repository.dart';
import 'model/create_lead.dart';

part 'lead_controller.g.dart';

@riverpod
class LeadController extends _$LeadController {
  late final LeadRepository repository;

  @override
  AsyncValue<List<CreadLead>> build() {
    repository = ref.read(leadRepositoryProvider);
    _fetchLeads();
    return const AsyncValue.loading();
  }

  /// Fetch leads (DEDUPLICATED)
  Future<void> _fetchLeads() async {
    try {
      state = const AsyncValue.loading();

      final apiLeads = await repository.getLeads();
      final Map<int, CreadLead> uniqueMap = {};

      for (final apiData in apiLeads) {
        final id = apiData.leadReminderId;
        if (id == null) continue;

        uniqueMap[id] = CreadLead(
          data: Data(
            leadReminderId: apiData.leadReminderId,
            individualName: apiData.individualName,
            designation: apiData.designation,
            company: apiData.company,
            email: apiData.email,
            phoneNumber: apiData.phoneNumber,
            businessName: apiData.businessName,
            locationAddress: apiData.locationAddress,
            industryType: apiData.industryType,
            notes: apiData.notes,
            reminderDateTime: apiData.reminderDateTime,
            leadEnumID: apiData.leadEnumID,
            userId: apiData.userId,
          ),
        );
      }

      state = AsyncValue.data(uniqueMap.values.toList());
      print("✅ Fetched ${uniqueMap.length} unique leads");
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Public refresh
  Future<void> refreshLeads() => _fetchLeads();

  /// Add lead
  Future<void> addLead(CreadLead lead) async {
    try {
      await repository.addLead(lead);
      await _fetchLeads();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Update lead
  Future<bool> updateLead(CreadLead lead) async {
    final data = lead.data;

    if (data?.userId == null || data?.leadReminderId == null) {
      return false;
    }

    try {
      await repository.updateLead(
        lead,
        userId: data!.userId!,
        leadReminderId: data.leadReminderId!,
      );

      await _fetchLeads();
      return true;
    } catch (e) {
      debugPrint('Update failed: $e');
      return false;
    }
  }

  // Future<bool> updateLead(CreadLead lead) async {
  //   if (lead.data?.userId == null || lead.data?.leadReminderId == null) {
  //     return false;
  //   }
  //
  //   try {
  //     await repository.updateLead(
  //       lead,
  //       userId: lead.data!.userId!,
  //       leadReminderId: lead.data!.leadReminderId!,
  //     );
  //     await _fetchLeads();
  //     return true;
  //   } catch (e) {
  //     return false;
  //   }
  // }

  /// Delete lead
  Future<bool> deleteLead({
    required int userId,
    required int leadReminderId,
  }) async {
    try {
      final success = await repository.deleteLead(
        userId: userId,
        leadReminderId: leadReminderId,
      );

      if (success) {
        await _fetchLeads();
      }

      return success;
    } catch (e) {
      debugPrint('Delete failed: $e');
      return false;
    }
  }

// Future<bool> deleteLead({
  //   required int userId,
  //   required int leadReminderId,
  // }) async {
  //   try {
  //     final success = await repository.deleteLead(
  //       userId: userId,
  //       leadReminderId: leadReminderId,
  //     );
  //     if (success) await _fetchLeads();
  //     return success;
  //   } catch (e) {
  //     return false;
  //   }
  // }
}
