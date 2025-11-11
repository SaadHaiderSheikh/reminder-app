import 'package:flutter/material.dart';
import 'package:flutter_app/widgets/custom_summary_container.dart';
import 'package:flutter_app/widgets/utlis/app_spacing.dart';
import 'package:flutter_app/widgets/utlis/app_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/custom_categories.dart';
import '../widgets/recent_activities.dart';
import '../widgets/utlis/custom_appbar.dart';
import '../widgets/utlis/custom_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Welcome Muhammad",),
      body: Padding(
        padding: const EdgeInsets.all(screenPadding),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
             // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomSummaryContainer(
                ),
                gapH16,
                Text(
                  "Categories",
                  textAlign: TextAlign.center, // optional
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600, // SemiBold
                    fontStyle: FontStyle.normal,
                    fontSize: 18,                // 18px
                    height: 27 / 18,             // line-height ratio = 27px / 18px
                    letterSpacing: 0,            // 0px
                    color: Colors.black,         // optional
                  ),
                ),
                gapH16,
                CustomCategories(),
                gapH16,
                Text(
                  'Recent Activities',
                  textAlign: TextAlign.left, // or TextAlign.center if needed
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600, // SemiBold
                    fontStyle: FontStyle.normal,
                    fontSize: 20,                // 20px
                    height: 27 / 20,             // line-height ratio = 27px / 20px
                    letterSpacing: 0,            // 0px
                    color: Colors.black,         // optional: set text color
                  ),
                ),
                gapH16,
                RecentActivities()
              ],
            ),
          ),
        ),
      ),
    );
  }
}

