import 'package:flutter_app/custom_widgets/category_enums/category_enum_modal.dart';
import 'package:flutter_app/custom_widgets/category_enums/category_enum_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'category_enum_controller.g.dart';


@riverpod
class CategoryEnumController extends _$CategoryEnumController {
  // Track last loaded enum to avoid duplicate calls
  int? _lastLoadedEnum;
  int? _lastUserId;

  @override
  Future<List<LeadReminderModel>> build() async {
    return []; // initially empty list
  }

  Future<void> loadReminders(int? leadEnum, int userId, {bool forceRefresh = false}) async {
    // Agar same enum aur same user hai aur force refresh nahi hai to skip karo
    if (!forceRefresh && 
        _lastLoadedEnum == leadEnum && 
        _lastUserId == userId && 
        state.value != null) {
      print("🔄 Same enum ($leadEnum) for user ($userId) already loaded, skipping...");
      return;
    }

    print("🔄 Loading enum: $leadEnum for user: $userId");
    _lastLoadedEnum = leadEnum;
    _lastUserId = userId;

    state = const AsyncLoading();

    try {
      final repo = ref.read(leadReminderRepositoryProvider);
      final response = await repo.getLeadReminders(leadEnum, userId);

      print("✅ Enum $leadEnum for user $userId loaded successfully, count: ${response.length}");
      state = AsyncData(response);
    } catch (e) {
      print("❌ Error loading enum $leadEnum for user $userId: $e");
      state = AsyncError(e, StackTrace.current);
      rethrow;
    }
  }
}

// @riverpod
// class CategoryEnumController extends _$CategoryEnumController {
//   // Track last loaded enum to avoid duplicate calls
//   int? _lastLoadedEnum;

//   @override
//   Future<List<LeadReminderModel>> build() async {
//     return []; // initially empty list
//   }

//   Future<void> loadReminders(int? leadEnum, int userid, {bool forceRefresh = false}) async {
//     // Agar same enum hai aur force refresh nahi hai to skip karo
//     if (!forceRefresh && _lastLoadedEnum == leadEnum && state.value != null) {
//       print("🔄 Same enum ($leadEnum) already loaded, skipping...");
//       return;
//     }

//     print("🔄 Loading enum: $leadEnum");
//     _lastLoadedEnum = leadEnum;

//     state = const AsyncLoading();

//     try {
//       final repo = ref.read(leadReminderRepositoryProvider);
//       final response = await repo.getLeadReminders(leadEnum , userid);

//       print("✅ Enum $leadEnum loaded successfully, count: ${response.length}");
//       state = AsyncData(response);
//     } catch (e) {
//       print("❌ Error loading enum $leadEnum: $e");
//       state = AsyncError(e, StackTrace.current);
//       rethrow;
//     }
//   }
// }

// @riverpod
// class CategoryEnumController extends _$CategoryEnumController {
//   @override
//   Future<List<LeadReminderModel>> build() async {
//     return []; // initially empty list
//   }

//   Future<void> loadReminders(int? leadEnum) async {
//     state = const AsyncLoading();

//     final repo = ref.read(leadReminderRepositoryProvider);

//     final response = await repo.getLeadReminders(leadEnum);

//     state = AsyncData(response); // response is List<LeadReminderModel>
//   }
// }
