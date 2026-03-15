// // import 'package:riverpod_annotation/riverpod_annotation.dart';
// // import 'package:dio/dio.dart';
// // import '../../export.dart';
// // import '../../network/api_urls.dart';
// // import 'model/create_lead.dart';
// //
// // part 'lead_repository.g.dart';
// //
// // final dioProvider = Provider<Dio>((ref) {
// //   final dio = Dio();
// //   dio.options.baseUrl = ApiUrls.BaseUrl;
// //   dio.options.headers['Content-Type'] = 'application/json';
// //   return dio;
// // });
// //
// // @riverpod
// // class LeadRepository extends _$LeadRepository {
// //   late final Dio dio;
// //
// //   @override
// //   void build() {
// //     dio = ref.read(dioProvider);
// //   }
// //
// //   Future<CreadLead?> addLead(CreadLead lead) async {
// //     try {
// //       final response = await dio.post(ApiUrls.createLead, data: lead.toJson());
// //       return CreadLead.fromJson(response.data);
// //     } catch (e) {
// //       print('Add lead failed: $e');
// //       return null;
// //     }
// //   }
// //
// //   Future<List<CreadLead>> getAllLeads() async {
// //     try {
// //       final response = await dio.get(ApiUrls.getAllLead);
// //       List<dynamic> data = response.data;
// //       return data.map((json) => CreadLead.fromJson(json)).toList();
// //     } catch (e) {
// //       print('Get all leads failed: $e');
// //       return [];
// //     }
// //   }
// //
// //   Future<CreadLead?> updateLead(CreadLead lead) async {
// //     try {
// //       final response =
// //       await dio.put('${ApiUrls.updateLead}/${lead.data}', data: lead.toJson());
// //       return CreadLead.fromJson(response.data);
// //     } catch (e) {
// //       print('Update lead failed: $e');
// //       return null;
// //     }
// //   }
// //
// //   Future<bool> deleteLead(int id) async {
// //     try {
// //       final response = await dio.delete('${ApiUrls.deletLead}/$id');
// //       return response.statusCode == 200;
// //     } catch (e) {
// //       print('Delete lead failed: $e');
// //       return false;
// //     }
// //   }
// // }
// // import 'package:dio/dio.dart';
// // import 'model/create_lead.dart';
// // import '../../network/api_urls.dart';
// //
// // class LeadRepository {
// //   final Dio dio;
// //
// //   LeadRepository({required this.dio}) {
// //     dio.options.headers['Content-Type'] = 'application/json';
// //   }
// //
// //   /// GET all leads
// //   Future<List<CreadLead>> getAllLeads({required int userId}) async {
// //     try {
// //       final response = await dio.get(ApiUrls.getAllLead,
// //           queryParameters: {'userId': userId});
// //
// //       final data = response.data['data'];
// //       if (data == null) return [];
// //
// //       if (data is List) {
// //         return data.map((e) => CreadLead.fromJson(Map<String, dynamic>.from(e))).toList();
// //       } else if (data is Map) {
// //         return [CreadLead.fromJson(Map<String, dynamic>.from(data))];
// //       }
// //
// //       return [];
// //     } catch (e) {
// //       print('[ERROR][GET ALL LEADS] $e');
// //       rethrow;
// //     }
// //   }
// //
// //   /// ADD lead
// //   Future<CreadLead> addLead(CreadLead lead, {required int userId}) async {
// //     try {
// //       final payload = lead.toJson()..remove('leadReminderId');
// //       final response = await dio.post(
// //         ApiUrls.createLead,
// //         data: payload,
// //         queryParameters: {'userId': userId},
// //       );
// //
// //       final data = response.data['data'];
// //       if (data == null) throw Exception('Add lead failed: data null');
// //       return CreadLead.fromJson(Map<String, dynamic>.from(data));
// //     } catch (e) {
// //       print('[ERROR][ADD LEAD] $e');
// //       rethrow;
// //     }
// //   }
// //
// //   /// UPDATE lead
// //   Future<CreadLead> updateLead(CreadLead lead) async {
// //     final leadId = lead.data?.leadReminderId;
// //     if (leadId == null) throw Exception('leadReminderId required');
// //
// //     try {
// //       final response =
// //       await dio.put('${ApiUrls.updateLead}/$leadId', data: lead.toJson());
// //       final data = response.data['data'];
// //       if (data == null) throw Exception('Update lead failed: data null');
// //       return CreadLead.fromJson(Map<String, dynamic>.from(data));
// //     } catch (e) {
// //       print('[ERROR][UPDATE LEAD] $e');
// //       rethrow;
// //     }
// //   }
// //
// //   /// DELETE lead
// //   Future<bool> deleteLead(int leadReminderId) async {
// //     try {
// //       final response = await dio.delete('${ApiUrls.deletLead}/$leadReminderId');
// //       return response.statusCode == 200 || response.statusCode == 204;
// //     } catch (e) {
// //       print('[ERROR][DELETE LEAD] $e');
// //       return false;
// //     }
// //   }
// // }
// //
// //
// // import 'package:dio/dio.dart';
// // import '../../export.dart';
// // import 'model/create_lead.dart';
// // import '../../network/api_urls.dart';
// // // Provide Dio instance
// // final dioProvider = Provider<Dio>((ref) {
// //   final dio = Dio();
// //   dio.options.baseUrl = "https://leadshr.hostinger.bitscollision.net/api"; // replace with your API base URL
// //   dio.options.headers['Content-Type'] = 'application/json';
// //   return dio;
// // });
// //
// // // Provide LeadRepository instance
// // final leadRepositoryProvider = Provider<LeadRepository>((ref) {
// //   final dio = ref.read(dioProvider);
// //   return LeadRepository(dio: dio);
// // });
// //
// // class LeadRepository {
// //   final Dio dio;
// //
// //   LeadRepository({required this.dio}) {
// //     dio.options.headers['Content-Type'] = 'application/json';
// //   }
// //
// //   /// GET all leads
// //   Future<List<CreadLead>> getAllLeads({required int userId}) async {
// //     try {
// //       final response = await dio.get(
// //         ApiUrls.getAllLead,
// //         queryParameters: {'userId': userId},
// //       );
// //
// //       final data = response.data['data'];
// //       if (data == null) return [];
// //
// //       if (data is List) {
// //         return data
// //             .map((e) => CreadLead.fromJson(Map<String, dynamic>.from(e)))
// //             .toList();
// //       } else if (data is Map) {
// //         return [CreadLead.fromJson(Map<String, dynamic>.from(data))];
// //       }
// //
// //       return [];
// //     } catch (e) {
// //       print('[ERROR][GET ALL LEADS] $e');
// //       rethrow;
// //     }
// //   }
// //
// //   /// ADD lead
// //   Future<CreadLead> addLead(CreadLead lead, {required int userId}) async {
// //     try {
// //       final payload = lead.toJson()..remove('leadReminderId');
// //       final response = await dio.post(
// //         ApiUrls.createLead,
// //         data: payload,
// //         queryParameters: {'userId': userId},
// //       );
// //
// //       final data = response.data['data'];
// //       if (data == null) throw Exception('Add lead failed: data null');
// //       return CreadLead.fromJson(Map<String, dynamic>.from(data));
// //     } catch (e) {
// //       print('[ERROR][ADD LEAD] $e');
// //       rethrow;
// //     }
// //   }
// //
// //   /// UPDATE lead
// //   Future<CreadLead> updateLead(CreadLead lead, {required int userId}) async {
// //     final leadId = lead.data?.leadReminderId;
// //     if (leadId == null) throw Exception('leadReminderId required');
// //
// //     try {
// //       final response = await dio.put(
// //         '${ApiUrls.updateLead}/$leadId',
// //         data: lead.toJson(),
// //         queryParameters: {'userId': userId},
// //       );
// //
// //       final data = response.data['data'];
// //       if (data == null) throw Exception('Update lead failed: data null');
// //       return CreadLead.fromJson(Map<String, dynamic>.from(data));
// //     } catch (e) {
// //       print('[ERROR][UPDATE LEAD] $e');
// //       rethrow;
// //     }
// //   }
// //
// //   /// DELETE lead
// //   Future<bool> deleteLead(int leadReminderId, {required int userId}) async {
// //     try {
// //       final response = await dio.delete(
// //         '${ApiUrls.deletLead}/$leadReminderId',
// //         queryParameters: {'userId': userId},
// //       );
// //       return response.statusCode == 200 || response.statusCode == 204;
// //     } catch (e) {
// //       print('[ERROR][DELETE LEAD] $e');
// //       return false;
// //     }
// //   }
// // }
// // import 'package:dio/dio.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import '../../export.dart';
// // import 'model/create_lead.dart';
// // import '../../network/api_urls.dart';
// //
// // // Provide Dio instance
// // final dioProvider = Provider<Dio>((ref) {
// //   final dio = Dio();
// //   dio.options.baseUrl = "https://leadshr.hostinger.bitscollision.net/api"; // replace with your API base URL
// //   dio.options.headers['Content-Type'] = 'application/json';
// //   return dio;
// // });
// //
// // // Provide LeadRepository instance
// // final leadRepositoryProvider = Provider<LeadRepository>((ref) {
// //   final dio = ref.read(dioProvider);
// //   return LeadRepository(dio: dio);
// // });
// //
// // class LeadRepository {
// //   final Dio dio;
// //
// //   LeadRepository({required this.dio}) {
// //     dio.options.headers['Content-Type'] = 'application/json';
// //   }
// //
// //   /// GET all leads by userId or single lead by leadReminderId
// //   Future<List<CreadLead>> getLeads({required int userId, int? leadReminderId}) async {
// //     try {
// //       final response = await dio.get(
// //         leadReminderId != null
// //             ? '${ApiUrls.getAllLead}/$leadReminderId'
// //             : ApiUrls.getAllLead,
// //         queryParameters: {'userId': userId},
// //       );
// //       print('[GET LEADS] success: ${response.data['success']}');
// //       print('[GET LEADS] message: ${response.data['message']}');
// //       final data = response.data['data'];
// //       if (data == null) return [];
// //
// //       if (data is List) {
// //         return data.map((e) => CreadLead.fromJson(Map<String, dynamic>.from(e))).toList();
// //       } else if (data is Map) {
// //         return [CreadLead.fromJson(Map<String, dynamic>.from(data))];
// //       }
// //
// //       return [];
// //     } catch (e) {
// //       print('[ERROR][GET LEADS] $e');
// //       rethrow;
// //     }
// //   }
// //
// //   /// ADD lead
// //   Future<CreadLead> addLead(CreadLead lead, {required int userId}) async {
// //     try {
// //       print('user_id $userId');
// //       final payload = lead.toJson()..remove('leadReminderId');
// //       final response = await dio.post(
// //         ApiUrls.createLead,
// //         data: payload,
// //         queryParameters: {'userId': userId},
// //       );
// //       final success = response.data['success'];
// //       final message = response.data['message'];
// //
// //       print('[ADD LEAD] success: $success');
// //       print('[ADD LEAD] message: $message');
// //
// //       final data = response.data['data'];
// //       if (data == null) throw Exception('Add lead failed: data null');
// //       return CreadLead.fromJson(Map<String, dynamic>.from(data));
// //     } catch (e) {
// //       print('[ERROR][ADD LEAD] $e');
// //       rethrow;
// //     }
// //   }
// //
// //   /// UPDATE lead
// //   Future<CreadLead> updateLead(CreadLead lead, {required int userId}) async {
// //     final leadId = lead.data?.leadReminderId;
// //     if (leadId == null) throw Exception('leadReminderId required');
// //
// //     try {
// //       final response = await dio.put(
// //         '${ApiUrls.updateLead}/$leadId',
// //         data: lead.toJson(),
// //         queryParameters: {'userId': userId},
// //       );
// //
// //       final data = response.data['data'];
// //       if (data == null) throw Exception('Update lead failed: data null');
// //       return CreadLead.fromJson(Map<String, dynamic>.from(data));
// //     } catch (e) {
// //       print('[ERROR][UPDATE LEAD] $e');
// //       rethrow;
// //     }
// //   }
// //
// //   /// DELETE lead
// //   Future<bool> deleteLead(int leadReminderId, {required int userId}) async {
// //     try {
// //       final response = await dio.delete(
// //         '${ApiUrls.deletLead}/$leadReminderId',
// //         queryParameters: {'userId': userId},
// //       );
// //       return response.statusCode == 200 || response.statusCode == 204;
// //     } catch (e) {
// //       print('[ERROR][DELETE LEAD] $e');
// //       return false;
// //     }
// //   }
// // }
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:dio/dio.dart';
// import '../../network/api_urls.dart';
// import '../../network/dio_controller.dart';
// import '../../network/user_provider.dart';
// import 'model/create_lead.dart' hide Data;
// import 'model/get_all_lead_list.dart';
//
// // Lead Repository Provider
// final leadRepositoryProvider = Provider<LeadRepository>((ref) {
//   final dio = ref.read(dioProvider);
//   return LeadRepository(dio);
// });
//
// class LeadRepository {
//   final Dio dio;
//   LeadRepository(this.dio);
//
//   /// Helper to fetch userId from local storage
//   Future<int> _getUserId() async {
//     final userId = await LocalStorage.getUserId();
//     print("ℹ️ Using User ID: $userId");
//     return userId;
//   }
//
//   /// GET ALL LEADS
//   // Future<List<CreadLead>> getLeads({int? leadReminderId}) async {
//   //   try {
//   //     final userId = await _getUserId();
//   //
//   //     final response = await dio.get(
//   //       leadReminderId != null
//   //           ? '${ApiUrls.getAllLead}/$leadReminderId'
//   //           : ApiUrls.getAllLead,
//   //       queryParameters: {'userId': userId},
//   //     );
//   //
//   //     print('[GET LEADS RESPONSE] ${response.data}');
//   //
//   //     final data = response.data['data'];
//   //
//   //     if (data == null) return [];
//   //
//   //     if (data is List) {
//   //       return data
//   //           .map((e) => CreadLead.fromJson(Map<String, dynamic>.from(e)))
//   //           .toList();
//   //     } else if (data is Map) {
//   //       return [CreadLead.fromJson(Map<String, dynamic>.from(data))];
//   //     }
//   //
//   //     return [];
//   //   } catch (e) {
//   //     print('[ERROR][GET LEADS] $e');
//   //     rethrow;
//   //   }
//   // }
//   Future<List<Data>> getLeads({int? leadReminderId,  int? userId}) async {
//     try {
//       // If userId is not passed, get it from local storage
//       final currentUserId = userId ?? await _getUserId();
//
//       final response = await dio.get(
//         leadReminderId != null
//             ? '${ApiUrls.getFollowUp}/$leadReminderId'
//             : ApiUrls.getFollowUp,
//         queryParameters: {'userId': currentUserId}, // ✅ explicitly pass userId
//       );
//
//       print('[GET LEADS RESPONSE] ${response.data}');
//
//       final result = GetAllLeadList.fromJson(
//         Map<String, dynamic>.from(response.data),
//       );
//
//       return result.data ?? [];
//     } catch (e) {
//       print('[ERROR][GET LEADS] $e');
//       rethrow;
//     }
//   }
//
//
//
//   /// ADD LEAD
//   Future<CreadLead> addLead(CreadLead lead) async {
//     try {
//       final userId = await _getUserId();
//
//       final payload = lead.data!.toJson()
//         ..remove('leadReminderId')
//         ..remove('user');
//
//       print('[ADD LEAD PAYLOAD] $payload');
//
//       final response = await dio.post(
//         ApiUrls.createLead,
//         queryParameters: {'userId': userId},
//         data: payload,
//       );
//
//       print('[ADD LEAD RESPONSE] ${response.data}');
//
//       return CreadLead.fromJson(Map<String, dynamic>.from(response.data['data']));
//     } catch (e) {
//       print('[ERROR][ADD LEAD] $e');
//       rethrow;
//     }
//   }
//
//   /// UPDATE LEAD
//   Future<CreadLead> updateLead(CreadLead lead) async {
//     try {
//       final userId = await _getUserId();
//       final leadId = lead.data?.leadReminderId;
//
//       if (leadId == null) throw Exception('leadReminderId required');
//
//       final payload = lead.data!.toJson()..remove('user');
//
//       final response = await dio.put(
//         '${ApiUrls.updateLead}/$leadId',
//         queryParameters: {'userId': userId},
//         data: payload,
//       );
//
//       print('[UPDATE LEAD RESPONSE] ${response.data}');
//
//       return CreadLead.fromJson(Map<String, dynamic>.from(response.data['data']));
//     } catch (e) {
//       print('[ERROR][UPDATE LEAD] $e');
//       rethrow;
//     }
//   }
//
//   /// DELETE LEAD
//   Future<bool> deleteLead(int leadReminderId) async {
//     try {
//       final userId = await _getUserId();
//
//       final response = await dio.delete(
//         '${ApiUrls.deletLead}/$leadReminderId',
//         queryParameters: {'userId': userId},
//       );
//
//       print('[DELETE LEAD RESPONSE] ${response.statusCode}');
//       return response.statusCode == 200 || response.statusCode == 204;
//     } catch (e) {
//       print('[ERROR][DELETE LEAD] $e');
//       return false;
//     }
//   }
// }
//
//
// // final leadRepositoryProvider = Provider<LeadRepository>((ref) {
// //   final dio = ref.read(dioProvider);
// //   return LeadRepository(dio);
// // });
// //
// // class LeadRepository {
// //   final Dio dio;
// //   LeadRepository(this.dio);
// //
// //   /// GET ALL LEADS
// //   Future<List<CreadLead>> getLeads({required int userId, int? leadReminderId}) async {
// //     try {
// //       final response = await dio.get(
// //         leadReminderId != null
// //             ? '${ApiUrls.getAllLead}/$leadReminderId'
// //             : ApiUrls.getAllLead,
// //         queryParameters: {'userId': userId},
// //       );
// //
// //       print('[GET LEADS RESPONSE] ${response.data}');
// //
// //       final data = response.data['data'];
// //
// //       if (data == null) return [];
// //
// //       if (data is List) {
// //         return data.map((e) => CreadLead.fromJson(Map<String, dynamic>.from(e))).toList();
// //       } else if (data is Map) {
// //         return [CreadLead.fromJson(Map<String, dynamic>.from(data))];
// //       }
// //
// //       return [];
// //     } catch (e) {
// //       print('[ERROR][GET LEADS] $e');
// //       rethrow;
// //     }
// //   }
// //
// //   /// ADD LEAD
// //   Future<CreadLead> addLead(CreadLead lead, {required int userId}) async {
// //     try {
// //       final payload = lead.data!.toJson()
// //         ..remove('leadReminderId')
// //         ..remove('user');
// //
// //       print('[ADD LEAD PAYLOAD] $payload');
// //
// //       final response = await dio.post(
// //         ApiUrls.createLead,
// //         queryParameters: {'userId': userId},
// //         data: payload,
// //       );
// //
// //       print('[ADD LEAD RESPONSE] ${response.data}');
// //
// //       return CreadLead.fromJson(Map<String, dynamic>.from(response.data['data']));
// //     } catch (e) {
// //       print('[ERROR][ADD LEAD] $e');
// //       rethrow;
// //     }
// //   }
// //
// //   /// UPDATE LEAD
// //   Future<CreadLead> updateLead(CreadLead lead, {required int userId}) async {
// //     final leadId = lead.data?.leadReminderId;
// //     if (leadId == null) throw Exception('leadReminderId required');
// //
// //     final payload = lead.data!.toJson()..remove('user');
// //
// //     final response = await dio.put(
// //       '${ApiUrls.updateLead}/$leadId',
// //       queryParameters: {'userId': userId},
// //       data: payload,
// //     );
// //
// //     print('[UPDATE LEAD RESPONSE] ${response.data}');
// //
// //     return CreadLead.fromJson(Map<String, dynamic>.from(response.data['data']));
// //   }
// //
// //   /// DELETE LEAD
// //   Future<bool> deleteLead(int leadReminderId, {required int userId}) async {
// //     try {
// //       final response = await dio.delete(
// //         '${ApiUrls.deletLead}/$leadReminderId',
// //         queryParameters: {'userId': userId},
// //       );
// //       return response.statusCode == 200 || response.statusCode == 204;
// //     } catch (e) {
// //       print('[ERROR][DELETE LEAD] $e');
// //       return false;
// //     }
// //   }
// // }
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';

import '../../network/api_urls.dart';
import '../../network/dio_controller.dart';
import '../../network/user_provider.dart';
import 'model/create_lead.dart' hide Data;
import 'model/get_all_lead_list.dart';

part 'lead_repository.g.dart';

@riverpod
LeadRepository leadRepository(LeadRepositoryRef ref) {
  final dio = ref.read(dioProvider);
  return LeadRepository(dio);
}

class LeadRepository {
  final Dio dio;
  LeadRepository(this.dio);

  /// Helper: get userId from local storage
  Future<int> _getUserId() async {
    final userId = await LocalStorage.getUserId();
    print("ℹ️ Using User ID: $userId");
    return userId;
  }

  /// GET LEADS
  Future<List<Data>> getLeads({
    int? leadReminderId,
    int? userId,
  }) async {
    try {
      final currentUserId = userId ?? await _getUserId();

      final response = await dio.get(
        leadReminderId != null
            ? '${ApiUrls.getFollowUp}/$leadReminderId'
            : ApiUrls.getFollowUp,
        queryParameters: {'userId': currentUserId},
      );

      print('[GET LEADS RESPONSE] ${response.data}');

      final result = GetAllLeadList.fromJson(
        Map<String, dynamic>.from(response.data),
      );

      return result.data ?? [];
    } catch (e) {
      print('[ERROR][GET LEADS] $e');
      rethrow;
    }
  }

  /// ADD LEAD
  Future<CreadLead> addLead(CreadLead lead) async {
    try {
      final userId = await _getUserId();

      final payload = lead.data!.toJson()
        ..remove('leadReminderId')
        ..remove('user');

      print('[ADD LEAD PAYLOAD] $payload');

      final response = await dio.post(
        ApiUrls.createLead,
        queryParameters: {'userId': userId},
        data: payload,
      );

      print('[ADD LEAD RESPONSE] ${response.data}');

      return CreadLead.fromJson(
        Map<String, dynamic>.from(response.data['data']),
      );
    } catch (e) {
      print('[ERROR][ADD LEAD] $e');
      rethrow;
    }
  }
  /// UPDATE LEAD
  Future<CreadLead> updateLead(
      CreadLead lead, {
        required int userId,
        required int leadReminderId,
      }) async {
    if (leadReminderId == 0) {
      throw Exception('leadReminderId required');
    }

    final payload = lead.data!.toJson()..remove('user');

    final response = await dio.put(
      '${ApiUrls.updateLead}/$leadReminderId',
      queryParameters: {'userId': userId},
      data: payload,
      options: Options(validateStatus: (s) => s! < 500),
    );

    return CreadLead.fromJson(
      Map<String, dynamic>.from(response.data['data']),
    );
  }

  /// DELETE LEAD
  Future<bool> deleteLead({
    required int userId,
    required int leadReminderId,
  }) async {
    final response = await dio.delete(
      '${ApiUrls.deletLead}/$leadReminderId',
      queryParameters: {'userId': userId},
      options: Options(validateStatus: (s) => s! < 500),
    );

    return response.statusCode == 200 || response.statusCode == 204;
  }


// /// UPDATE LEAD
  // Future<CreadLead> updateLead(
  //     CreadLead lead, {
  //       required int userId,
  //       required int leadReminderId,
  //     }) async {
  //   try {
  //     if (leadReminderId == 0) {
  //       throw Exception('❌ leadReminderId required for update');
  //     }
  //
  //     final payload = lead.data!.toJson()..remove('user');
  //
  //     print('[UPDATE LEAD PAYLOAD] $payload');
  //
  //     final response = await dio.put(
  //       '${ApiUrls.updateLead}/$leadReminderId',
  //       queryParameters: {'userId': userId},
  //       data: payload,
  //       options: Options(validateStatus: (status) => status! < 500),
  //     );
  //
  //     print('[UPDATE LEAD RESPONSE] ${response.data}');
  //
  //     return CreadLead.fromJson(
  //       Map<String, dynamic>.from(response.data['data']),
  //     );
  //   } catch (e) {
  //     print('[ERROR][UPDATE LEAD] $e');
  //     rethrow;
  //   }
  // }
  //
  // /// DELETE LEAD
  // Future<bool> deleteLead({
  //   required int leadReminderId,
  //   required int userId,
  // }) async {
  //   try {
  //     print('🗑️ Deleting lead $leadReminderId for user $userId');
  //
  //     final response = await dio.delete(
  //       '${ApiUrls.deletLead}/$leadReminderId',
  //       queryParameters: {'userId': userId},
  //       options: Options(validateStatus: (status) => status! < 500),
  //     );
  //
  //     print('[DELETE LEAD RESPONSE] ${response.statusCode}');
  //
  //     if (response.statusCode == 404) {
  //       print('[WARN][DELETE LEAD] Lead $leadReminderId not found');
  //       return false;
  //     }
  //
  //     return response.statusCode == 200 ||
  //         response.statusCode == 204;
  //   } catch (e) {
  //     print('[ERROR][DELETE LEAD] $e');
  //     return false;
  //   }
  // }
}
