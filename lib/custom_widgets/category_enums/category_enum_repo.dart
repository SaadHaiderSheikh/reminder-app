import 'package:dio/dio.dart';
import 'package:flutter_app/custom_widgets/category_enums/category_enum_modal.dart';
import 'package:flutter_app/network/user_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../network/api_urls.dart';

part 'category_enum_repo.g.dart';



@Riverpod(keepAlive: true)
LeadReminderRepository leadReminderRepository(LeadReminderRepositoryRef ref) {
  return LeadReminderRepository();
}

class LeadReminderRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

  // Cache for API responses - ab userId ke saath cache karenge
  final Map<String, List<LeadReminderModel>> _cache = {};

  Future<List<LeadReminderModel>> getLeadReminders(
    int? leadEnum,
    int? userid, // Nullable bana do taki agar na mile to storage se le
  ) async {
    try {
      print("📤 Lead Enum Sent: $leadEnum");
      print("📤 User ID parameter received: $userid");

      // ✅ **Pehle final user ID nikal lo**
      final finalUserId = userid ?? await LocalStorage.getUserId();
      print("📤 Final User ID for API call: $finalUserId");

      // ✅ **Cache key mein dono (enum + userId) include karo**
      final cacheKey = '${leadEnum}_$finalUserId';
      
      // Check cache first
      if (_cache.containsKey(cacheKey) && _cache[cacheKey]!.isNotEmpty) {
        print("📦 Returning cached data for enum $leadEnum, user $finalUserId");
        return _cache[cacheKey]!;
      }

      final response = await _dio.get(
        ApiUrls.leadEnums,
        queryParameters: {
          if (leadEnum != null) "leadsEnum": leadEnum,
          "userId": finalUserId, // ✅ Correct userId use karo
        },
      );

      print("📥 Lead Response: ${response.data}");

      final result = LeadReminderResponse.fromJson(response.data);

      // Store in cache with combined key
      _cache[cacheKey] = result.data;

      return result.data;
    } catch (e) {
      print("❌ Lead Fetch Error: $e");

      // ✅ **Error case mein bhi user ID nikal lo**
      try {
        final finalUserId = userid ?? await LocalStorage.getUserId();
        final cacheKey = '${leadEnum}_$finalUserId';
        
        if (_cache.containsKey(cacheKey)) {
          print("🔄 Returning cached data on error");
          return _cache[cacheKey]!;
        }
      } catch (_) {
        // Ignore error in error case
      }

      throw "Unable to fetch lead reminders";
    }
  }

  // Clear cache method if needed
  void clearCache() {
    _cache.clear();
  }
  
  // Clear cache for specific user
  void clearCacheForUser(int userId) {
    final keysToRemove = _cache.keys.where((key) => key.endsWith('_$userId')).toList();
    for (final key in keysToRemove) {
      _cache.remove(key);
    }
    print("🗑️ Cleared cache for user $userId");
  }
}
// @Riverpod(keepAlive: true)
// LeadReminderRepository leadReminderRepository(LeadReminderRepositoryRef ref) {
//   return LeadReminderRepository();
// }

// class LeadReminderRepository {
//   final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

//   Future<List<LeadReminderModel>> getLeadReminders(int? leadEnum) async {
//     try {
//       print("📤 Lead Enum Sent: $leadEnum");

//       final response = await _dio.get(
//         ApiUrls.leadEnums,   // ← tumhari GET API
//         queryParameters: {
//           if (leadEnum != null) "leadsEnum": leadEnum,
//         },
//       );

//       print("📥 Lead Response: ${response.data}");

//       final result = LeadReminderResponse.fromJson(response.data);
//       return result.data;
//     } catch (e) {
//       print("❌ Lead Fetch Error: $e");
//       throw "Unable to fetch lead reminders";
//     }
//   }
// }
