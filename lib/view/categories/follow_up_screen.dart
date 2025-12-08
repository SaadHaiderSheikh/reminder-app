import 'package:flutter/material.dart';
import 'package:flutter_app/custom_widgets/recent_activities.dart';
import 'package:flutter_app/utlis/app_ui.dart';
import 'package:flutter_app/utlis/custom_appbar.dart';

import '../../provider/recent_activity_provider.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';


class FollowUpScreen extends ConsumerStatefulWidget {
  const FollowUpScreen({super.key});

  @override
  ConsumerState<FollowUpScreen> createState() => _FollowUpScreenState();
}

class _FollowUpScreenState extends ConsumerState<FollowUpScreen> {
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final activities = ref.watch(recentActivityControllerProvider);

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
          child: RecentActivities(activities: activities),
        ),
      ),
    );
  }
}