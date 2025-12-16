import 'package:flutter/material.dart';

import 'package:flutter_app/custom_widgets/filters/custom_summary_container.dart';
import 'package:flutter_app/custom_widgets/category_enums/custom_categories.dart';
import 'package:flutter_app/network/user_provider.dart';
import 'package:flutter_app/view/follow_up/recent_activities.dart';
import 'package:flutter_app/utlis/app_spacing.dart';
import 'package:flutter_app/utlis/app_ui.dart';
import 'package:flutter_app/utlis/custom_appbar.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userIdAsync = ref.watch(userIdProvider);

    return userIdAsync.when(
      data: (userId) {
        // ✅ **Yahan userId is int**
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(title: "Welcome Muhammad"),
            body: Padding(
              padding: const EdgeInsets.all(screenPadding),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomSummaryContainer(userId: userId), // ✅ Works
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
                      CustomCategories(), // ✅ Pass userId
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
                      RecentActivities(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
      loading: () => Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stack) =>
          Scaffold(body: Center(child: Text('Error: $error'))),
    );
  }
}
