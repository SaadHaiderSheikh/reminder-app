import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/widgets/reminder_list.dart';
import 'package:flutter_app/widgets/utlis/app_ui.dart';
import 'package:flutter_app/widgets/utlis/custom_appbar.dart';
import 'package:provider/provider.dart';

class LeadStatusScreen extends StatefulWidget {
  const LeadStatusScreen({super.key});

  @override
  State<LeadStatusScreen> createState() => _LeadStatusScreenState();
}

class _LeadStatusScreenState extends State<LeadStatusScreen> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ReminderProvider>(context);
    final reminders = provider.reminders;

    // 🔹 Filter reminders based on search query
    final filteredReminders = reminders.where((r) {
      final q = searchQuery.toLowerCase();
      return r.name.toLowerCase().contains(q) ||
          r.company.toLowerCase().contains(q) ||
          r.email.toLowerCase().contains(q) ||
          r.notes.toLowerCase().contains(q);
    }).toList();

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
          child: filteredReminders.isEmpty
              ? Center(
            child: Text(
              'No leads found.',
              style: TextStyle(color: Colors.grey[700]),
            ),
          )
              : ReminderListWidget(
            selectedCategoryFilter: '',
            searchQuery: searchQuery,
            remindersOverride: filteredReminders,
            showStatus: true, // ✅ Only here status will show
          ),
        ),
      ),
    );
  }
}
