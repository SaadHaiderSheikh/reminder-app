import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/provider/recent_activity_provider.dart';
import 'package:flutter_app/custom_widgets/custom_summary_container.dart';
import 'package:flutter_app/custom_widgets/custom_categories.dart';
import 'package:flutter_app/custom_widgets/recent_activities.dart';
import 'package:flutter_app/utlis/app_spacing.dart';
import 'package:flutter_app/utlis/app_ui.dart';
import 'package:flutter_app/utlis/custom_appbar.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final remindersAsync = ref.watch(reminderControllerProvider);
    final activityController = ref.read(
      recentActivityControllerProvider.notifier,
    );

    // Load activities when reminders are available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (remindersAsync.value != null) {
        activityController.loadFromReminders(remindersAsync.value!);
      }
    });

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: const CustomAppBar(title: "Welcome Muhammad"),
        body: Padding(
          padding: const EdgeInsets.all(screenPadding),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomSummaryContainer(),
                  gapH16,
                  Text(
                    "Categories",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                      height: 27 / 18,
                      color: Color(0XFF262C3D),
                    ),
                  ),
                  gapH16,
                  const CustomCategories(),
                  gapH16,
                  Text(
                    'Recent Activities',
                    textAlign: TextAlign.left,
                    style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                      height: 27 / 20,
                      color: Colors.black,
                    ),
                  ),
                  gapH16,

                  // Recent Activities
                  Consumer(
                    builder: (context, ref, child) {
                      final activities = ref.watch(
                        recentActivityControllerProvider,
                      );
                      return RecentActivities(activities: activities);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
