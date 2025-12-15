import 'package:dio/dio.dart';
import 'package:flutter_app/custom_widgets/category_enums/category_enum_modal.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../network/api_urls.dart';

part 'category_enum_repo.g.dart';

@Riverpod(keepAlive: true)
LeadReminderRepository leadReminderRepository(LeadReminderRepositoryRef ref) {
  return LeadReminderRepository();
}

class LeadReminderRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: ApiUrls.BaseUrl));

  // Cache for API responses
  final Map<int?, List<LeadReminderModel>> _cache = {};

  Future<List<LeadReminderModel>> getLeadReminders(
    int? leadEnum,
    int userid,
  ) async {
    try {
      print("📤 Lead Enum Sent: $leadEnum");

      // Check cache first
      if (_cache.containsKey(leadEnum) && _cache[leadEnum]!.isNotEmpty) {
        print("📦 Returning cached data for enum $leadEnum");
        return _cache[leadEnum]!;
      }

      final response = await _dio.get(
        ApiUrls.leadEnums,
        queryParameters: {
          if (leadEnum != null) "leadsEnum": leadEnum,
          "userId": userid,
        },
      );

      print("📥 Lead Response: ${response.data}");

      final result = LeadReminderResponse.fromJson(response.data);

      // Store in cache
      _cache[leadEnum] = result.data;

      return result.data;
    } catch (e) {
      print("❌ Lead Fetch Error: $e");

      // Agar cache me data hai to woh return karo
      if (_cache.containsKey(leadEnum)) {
        print("🔄 Returning cached data on error");
        return _cache[leadEnum]!;
      }

      throw "Unable to fetch lead reminders";
    }
  }

  // Clear cache method if needed
  void clearCache() {
    _cache.clear();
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
