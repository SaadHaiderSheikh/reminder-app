import 'package:flutter_app/custom_widgets/category_enums/category_enum_modal.dart';
import 'package:flutter_app/custom_widgets/category_enums/category_enum_repo.dart';
import 'package:flutter_app/network/user_provider.dart';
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

  Future<void> loadReminders(int? leadEnum, int? userid, {bool forceRefresh = false}) async {
    // ✅ **Pehle final user ID nikal lo**
    final finalUserId = userid ?? await LocalStorage.getUserId();
    print("🔄 Loading enum: $leadEnum for user: $finalUserId");

    // Agar same enum aur same user hai aur force refresh nahi hai to skip karo
    if (!forceRefresh && 
        _lastLoadedEnum == leadEnum && 
        _lastUserId == finalUserId && 
        state.value != null) {
      print("🔄 Same enum ($leadEnum) for user ($finalUserId) already loaded, skipping...");
      return;
    }

    _lastLoadedEnum = leadEnum;
    _lastUserId = finalUserId;

    state = const AsyncLoading();

    try {
      final repo = ref.read(leadReminderRepositoryProvider);
      // ✅ **Repository ko user ID pass karo**
      final response = await repo.getLeadReminders(leadEnum, finalUserId);

      print("✅ Enum $leadEnum for user $finalUserId loaded successfully, count: ${response.length}");
      state = AsyncData(response);
    } catch (e) {
      print("❌ Error loading enum $leadEnum for user $finalUserId: $e");
      state = AsyncError(e, StackTrace.current);
      rethrow;
    }
  }
}