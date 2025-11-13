import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/model/reminder_model.dart';
import '../view/add_lead_screen.dart';
import '../view/categories/closed_screen.dart';
import '../view/categories/follow_up_screen.dart';
import '../view/categories/lead_screen.dart';
import '../view/categories/lead_status_screen.dart';
import 'reminder_list.dart'; // optional if you want to reuse

class CustomCategories extends StatelessWidget {
  const CustomCategories({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ReminderProvider>(context);
    final reminders = provider.reminders;

    // Count reminders per category
    int countByCategory(String category) =>
        reminders.where((r) => r.category == category).length;

    // Define item color
    const itemColor = Color(0xFFDBEDFD);

    // Category items with real data
    final categoryItems = [
      {'icon': 'assets/icons/lead.png', 'title': 'Lead', 'count': countByCategory('Lead')},
      {'icon': 'assets/icons/analysis.png', 'title': 'Lead Status', 'count': reminders.length}, // total leads
      {'icon': 'assets/icons/closed.png', 'title': 'Closed', 'count': countByCategory('Closed')},
      {'icon': 'assets/icons/follow.png', 'title': 'Follow Up', 'count': countByCategory('Follow Up')},
    ];


    return Container(
      width: double.infinity,
      height: 140,
      child: GridView.count(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 15,
        childAspectRatio: 165 / 59,
        physics: const NeverScrollableScrollPhysics(),
        children: categoryItems.map((item) {
          return _CategoryItem(
            iconPath: item['icon'] as String,
            title: item['title'] as String,
            subtitle: "${item['count']} reminders",
            backgroundColor: itemColor,
            onTap: () {
              switch (item['title']) {
                case 'Lead':
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const LeadScreen()));
                  break;
                case 'Lead Status':
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const LeadStatusScreen()));
                  break;
                case 'Closed':
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ClosedScreen()));
                  break;
                case 'Follow Up':
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const FollowUpScreen()));
                  break;
              }
            },
          );
        }).toList(),
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String iconPath;
  final String title;
  final String subtitle;
  final Color backgroundColor;
  final VoidCallback? onTap; // Add onTap callback

  const _CategoryItem({
    Key? key,
    required this.iconPath,
    required this.title,
    required this.subtitle,
    required this.backgroundColor,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // Call the callback
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor, // light blue background
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 20,
              offset: Offset(0, 0),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            // Icon
            Image.asset(
              iconPath,
              width: 29,
              height: 29,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),

            // Texts
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      height: 1.0,
                      letterSpacing: -0.33,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w400,
                      fontSize: 10,
                      height: 1.0,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            // Arrow Icon
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 10,
              color: Colors.grey[600],
            ),
          ],
        ),
      ),
    );
  }
}

