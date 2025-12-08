import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/custom_widgets/reminder_list.dart';
import 'package:flutter_app/utlis/app_ui.dart';
import 'package:flutter_app/utlis/custom_appbar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class ClosedScreen extends ConsumerStatefulWidget {
  const ClosedScreen({super.key});

  @override
  ConsumerState<ClosedScreen> createState() => _ClosedScreenState();
}

class _ClosedScreenState extends ConsumerState<ClosedScreen> {
  String searchQuery = "";
  final String category = "Closed";

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(166),
          child: CustomAppBar(
            title: "Closed",
            center: true,
            onBackTap: () => Navigator.pop(context),
            showFilterIcon: true,
            showBackButton: true,
            onSearchChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(screenPadding),
          child: Consumer(
            builder: (context, ref, child) {
              final remindersAsync = ref.watch(reminderControllerProvider);
              return remindersAsync.when(
                data: (reminders) {
                  final closedReminders = reminders
                      .where((r) => r.category == category)
                      .toList();
                  return ReminderListWidget(
                    selectedCategoryFilter: category,
                    searchQuery: searchQuery,
                    remindersOverride: closedReminders,
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, stack) => Center(child: Text('Error: $error')),
              );
            },
          ),
        ),
      ),
    );
  }
}