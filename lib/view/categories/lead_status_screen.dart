import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/custom_widgets/reminder_list.dart';
import 'package:flutter_app/utlis/app_ui.dart';
import 'package:flutter_app/utlis/custom_appbar.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';


class LeadStatusScreen extends ConsumerStatefulWidget {
  const LeadStatusScreen({super.key});

  @override
  ConsumerState<LeadStatusScreen> createState() => _LeadStatusScreenState();
}

class _LeadStatusScreenState extends ConsumerState<LeadStatusScreen> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final remindersAsync = ref.watch(reminderControllerProvider);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(166),
          child: CustomAppBar(
            title: "Lead Status",
            center: true,
            showBackButton: true,
            showFilterIcon: true,
            onBackTap: () => Navigator.pop(context),
            onSearchChanged: (value) => setState(() => searchQuery = value),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(screenPadding),
          child: remindersAsync.when(
            data: (reminders) {
              // Filter reminders based on search query
              final filteredReminders = reminders.where((r) {
                final q = searchQuery.toLowerCase();
                return r.name.toLowerCase().contains(q) ||
                    r.company.toLowerCase().contains(q) ||
                    r.email.toLowerCase().contains(q) ||
                    r.notes.toLowerCase().contains(q);
              }).toList();

              if (filteredReminders.isEmpty) {
                return Center(
                  child: Text(
                    'No leads found.',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                );
              }

              return ReminderListWidget(
                selectedCategoryFilter: '',
                searchQuery: searchQuery,
                remindersOverride: filteredReminders,
                showStatus: true, // ✅ Only here status will show
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(child: Text('Error: $error')),
          ),
        ),
      ),
    );
  }
}