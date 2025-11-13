import 'package:flutter/material.dart';
import 'package:flutter_app/widgets/filter_card.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_spacing.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double width;
  final double height;
  final String title; // required title
  final ValueChanged<String>? onSearchChanged; // ✅ callback for search

  const CustomAppBar({
    super.key,
    required this.title,
    this.width = 375,
    this.height = 166,
    this.onSearchChanged,
  });

  @override
  Size get preferredSize => Size(width, height);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: const BoxDecoration(
        color: Color(0xFF2F80ED),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          gapH32,

          // Row: Title & Bell
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Center(
                  child: Text(
                    title,
                    style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                      height: 28 / 20,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => _showFilterDialog(context),
                child: Image.asset(
                  "assets/icons/summary.png",
                  width: 25,
                  height: 25,
                  color: Colors.white,

                ),
              ),
              Image.asset(
                "assets/icons/bell.png",
                width: 24,
                height: 24,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Row 2: Search field + search icon
          SizedBox(
            width: width * 0.9,
            height: 48,
            child: Row(
              children: [
                // Expanded search input
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextField(
                      onChanged: onSearchChanged, // ✅ forward changes to parent
                      decoration: const InputDecoration(
                        hintText: "Search Leads",
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Separate search icon
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Image.asset(
                    "assets/icons/search.png",
                    width: 20,
                    height: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
void _showFilterDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (_) => Dialog(
      backgroundColor: Colors.transparent,
      child: Center(
        child: FilterCard(
          industries: ['IT', 'Finance', 'Health'],
          businesses: ['Business A', 'Business B', 'Business C'],
          leadStatuses: ['Hot', 'Warm', 'Cold'],
          onCancel: () => Navigator.pop(context),
          onApply: ({
            industry,
            business,
            leadStatus,
            fromDate,
            fromTime,
            toDate,
            toTime,
          }) {
            // handle filtered values here
            print('Selected Industry: $industry');
            print('Selected Business: $business');
            print('Selected Lead Status: $leadStatus');
            print('From: $fromDate $fromTime');
            print('To: $toDate $toTime');
            Navigator.pop(context);
          },
        ),
      ),
    ),
  );
}