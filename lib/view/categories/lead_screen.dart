import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/widgets/utlis/app_ui.dart';
import 'package:flutter_app/widgets/utlis/custom_appbar.dart';
import 'package:provider/provider.dart';

import '../../widgets/reminder_list.dart';

class LeadScreen extends StatefulWidget {
  const LeadScreen({super.key});

  @override
  State<LeadScreen> createState() => _LeadScreenState();
}

class _LeadScreenState extends State<LeadScreen> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    // Use the existing ReminderProvider
    final provider = Provider.of<ReminderProvider>(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(166),
          child: CustomAppBar(
            title: "Leads",
            onSearchChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(screenPadding),
          child: ReminderListWidget(
            selectedCategoryFilter: 'Lead',
            searchQuery: searchQuery,
            remindersOverride: provider.reminders, // live data
          ),
        ),
      ),
    );
  }
}
