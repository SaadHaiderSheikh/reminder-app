import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/widgets/recent_activities.dart';
import 'package:flutter_app/widgets/utlis/app_ui.dart';
import 'package:flutter_app/widgets/utlis/custom_appbar.dart';
import 'package:provider/provider.dart';

import '../../provider/recent_activity_provider.dart';

class FollowUpScreen extends StatefulWidget {
  const FollowUpScreen({super.key});

  @override
  State<FollowUpScreen> createState() => _FollowUpScreenState();
}

class _FollowUpScreenState extends State<FollowUpScreen> {
  String searchQuery = "";
  final String category = "Follow Up";
  // Access providers here
  late final reminderProvider = Provider.of<ReminderProvider>(context);
  late final activityProvider = Provider.of<RecentActivityProvider>(context);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ReminderProvider>(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(166),
          child: CustomAppBar(
            title: "Follow Up",
            center: true,
            showBackButton: true,
            showFilterIcon: true,
            onBackTap: () => Navigator.pop(context),
            onSearchChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(screenPadding),
          child:
          RecentActivities(activities: activityProvider.activities),
        ),
      ),
    );
  }
}
