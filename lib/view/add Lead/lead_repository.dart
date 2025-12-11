import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';
import '../../export.dart';
import '../../network/api_urls.dart';
import 'model/create_lead.dart';

part 'lead_repository.g.dart';

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio();
  dio.options.baseUrl = ApiUrls.BaseUrl;
  dio.options.headers['Content-Type'] = 'application/json';
  return dio;
});

@riverpod
class LeadRepository extends _$LeadRepository {
  late final Dio dio;

  @override
  void build() {
    dio = ref.read(dioProvider);
  }

  Future<CreadLead?> addLead(CreadLead lead) async {
    try {
      final response = await dio.post(ApiUrls.createLead, data: lead.toJson());
      return CreadLead.fromJson(response.data);
    } catch (e) {
      print('Add lead failed: $e');
      return null;
    }
  }

  Future<List<CreadLead>> getAllLeads() async {
    try {
      final response = await dio.get(ApiUrls.getAllLead);
      List<dynamic> data = response.data;
      return data.map((json) => CreadLead.fromJson(json)).toList();
    } catch (e) {
      print('Get all leads failed: $e');
      return [];
    }
  }

  Future<CreadLead?> updateLead(CreadLead lead) async {
    try {
      final response =
      await dio.put('${ApiUrls.updateLead}/${lead.leadReminderId}', data: lead.toJson());
      return CreadLead.fromJson(response.data);
    } catch (e) {
      print('Update lead failed: $e');
      return null;
    }
  }

  Future<bool> deleteLead(int id) async {
    try {
      final response = await dio.delete('${ApiUrls.deletLead}/$id');
      return response.statusCode == 200;
    } catch (e) {
      print('Delete lead failed: $e');
      return false;
    }
  }
}
