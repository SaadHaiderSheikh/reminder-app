import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/widgets/reminder_list.dart';
import 'package:flutter_app/widgets/utlis/app_ui.dart';
import 'package:flutter_app/widgets/utlis/custom_appbar.dart';
import 'package:provider/provider.dart';

class FollowUpScreen extends StatefulWidget {
  const FollowUpScreen({super.key});

  @override
  State<FollowUpScreen> createState() => _FollowUpScreenState();
}

class _FollowUpScreenState extends State<FollowUpScreen> {
  String searchQuery = "";
  final String category = "Follow Up";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ReminderProvider>(context);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(166),
        child: CustomAppBar(
          title: "Follow Up",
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
          selectedCategoryFilter: category,
          searchQuery: searchQuery,
          remindersOverride: provider.reminders, // live data
        ),
      ),
    );
  }
}
