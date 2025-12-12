import 'package:flutter_app/custom_widgets/category_enums/category_enum_modal.dart';
import 'package:flutter_app/custom_widgets/category_enums/category_enum_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'category_enum_controller.g.dart';



@riverpod
class CategoryEnumController extends _$CategoryEnumController {
  @override
  Future<List<LeadReminderModel>> build() async {
    return []; // initially empty list
  }

  Future<void> loadReminders(int? leadEnum) async {
    state = const AsyncLoading();

    final repo = ref.read(leadReminderRepositoryProvider);

    final response = await repo.getLeadReminders(leadEnum);

    state = AsyncData(response); // response is List<LeadReminderModel>
  }
}
