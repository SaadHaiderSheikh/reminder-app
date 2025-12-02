// import 'package:flutter/material.dart';
// import 'package:flutter_app/widgets/filter_card.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import 'app_spacing.dart';
//
// class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final double width;
//   final double height;
//   final String title; // required title
//   final ValueChanged<String>? onSearchChanged; // ✅ callback for search
//
//   const CustomAppBar({
//     super.key,
//     required this.title,
//     this.width = 375,
//     this.height = 166,
//     this.onSearchChanged,
//   });
//
//   @override
//   Size get preferredSize => Size(width, height);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: width,
//       height: height,
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//       decoration: const BoxDecoration(
//         color: Color(0xFF2F80ED),
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           gapH32,
//
//           // Row: Title & Bell
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 child: Center(
//                   child: Text(
//                     title,
//                     style: GoogleFonts.montserrat(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 20,
//                       height: 28 / 20,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//               GestureDetector(
//                 onTap: () => _showFilterDialog(context),
//                 child: Image.asset(
//                   "assets/icons/summary.png",
//                   width: 25,
//                   height: 25,
//                   color: Colors.white,
//
//                 ),
//               ),
//               Image.asset(
//                 "assets/icons/bell.png",
//                 width: 24,
//                 height: 24,
//               ),
//             ],
//           ),
//           gapH20,
//
//           // Row 2: Search field + search icon
//           SizedBox(
//             width: width * 0.9,
//             height: 48,
//             child: Row(
//               children: [
//                 // Expanded search input
//                 Expanded(
//                   child:AnimatedPositioned(
//                     duration: const Duration(milliseconds: 300),
//                     curve: Curves.easeOut,
//                     left: 15,
//                     top: 113,
//                     child: Container(
//                       width: 302,
//                       height: 38,
//                       decoration: BoxDecoration(
//                         color: const Color(0xFFEDF6F9),
//                         borderRadius: BorderRadius.circular(4),
//                       ),
//                       child: AnimatedPositioned(
//                         duration: const Duration(milliseconds: 300),
//                         curve: Curves.easeOut,
//                         left: 15,
//                         top: 113,
//                         child: Container(
//                           width: 302,
//                           height: 38,
//                           decoration: BoxDecoration(
//                             color: const Color(0xFFEDF6F9),
//                             borderRadius: BorderRadius.circular(4),
//                           ),
//                           child: TextField(
//                             onChanged: onSearchChanged,
//                             style: GoogleFonts.montserrat(
//                               fontSize: 12,
//                               fontWeight: FontWeight.w400,
//                               height: 1.2,          // 🔥 Fix vertical alignment
//                               letterSpacing: 0.12,
//                             ),
//                             decoration: InputDecoration(
//                               hintText: "Search Leads",
//                               border: InputBorder.none,
//                               isDense: true,
//                               contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 10,
//                                 vertical: 10,        // 🔥 Fix text not centered
//                               ),
//                               hintStyle: GoogleFonts.montserrat(
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w400,
//                                 height: 1.2,         // 🔥 Match line height
//                                 letterSpacing: 0.12,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                           ),
//                         ),
//                       )
//                     ),
//                     ),
//                   ),
//
//                 const SizedBox(width: 8),
//                 Positioned(
//                   left: 325,
//                   top: 113,
//                   child: Container(
//                     width: 34,               // design width
//                     height: 38,              // design height
//                     padding: const EdgeInsets.all(8), // padding inside the box
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFEDF6F9),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                     child: Image.asset(
//                       "assets/icons/search.png",
//                       width: 15.75,            // exact icon width
//                       height: 15.75,           // exact icon height
//                       fit: BoxFit.contain,
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// void _showFilterDialog(BuildContext context) {
//   showDialog(
//     context: context,
//     builder: (_) => Dialog(
//       backgroundColor: Colors.transparent,
//       child: Center(
//         child: FilterCard(
//           industries: ['IT', 'Finance', 'Health'],
//           businesses: ['Business A', 'Business B', 'Business C'],
//           leadStatuses: ['Hot', 'Warm', 'Cold'],
//           onCancel: () => Navigator.pop(context),
//           onApply: ({
//             industry,
//             business,
//             leadStatus,
//             fromDate,
//             fromTime,
//             toDate,
//             toTime,
//           }) {
//             // handle filtered values here
//             print('Selected Industry: $industry');
//             print('Selected Business: $business');
//             print('Selected Lead Status: $leadStatus');
//             print('From: $fromDate $fromTime');
//             print('To: $toDate $toTime');
//             Navigator.pop(context);
//           },
//         ),
//       ),
//     ),
//   );
// }
import 'package:flutter/material.dart';
import 'package:flutter_app/widgets/filter_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_spacing.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double width;
  final double height;
  final bool center; // true = center, false = start
  final String title; // required title
  final ValueChanged<String>? onSearchChanged; // callback for search
  final bool showFilterIcon; // optional filter icon
  final VoidCallback? onFilterTapped; // It can be nullable if the icon isn't always shown
  final bool showBackButton;      // 🔥 NEW
  final VoidCallback? onBackTap;  // 🔥 NEW for custom back action
  const CustomAppBar({
    super.key,
    required this.title,
    this.center = false,
    this.width = 375,
    this.height = 166,
    this.onSearchChanged,
    this.showFilterIcon = false,
    this.showBackButton = false,  // 🔥 default false
    this.onBackTap,
    this.onFilterTapped,
  });

  @override
  Size get preferredSize => Size(width, height);

  @override
  Widget build(BuildContext context) {
    gapH20;
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: const BoxDecoration(
        color: Color(0xFF2F80ED),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          gapH20,

          // Row: Title & Icons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // ⬅️ Optional Back Button
              if (showBackButton)
                GestureDetector(
                  onTap: onBackTap ?? () => Navigator.pop(context),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white
                      // border: Border.all(color: Colors.white, width: 1),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: const Icon(
                      Icons.arrow_back,
                      size: 18,
                      color: Colors.black,
                    ),
                  ),
                ),
              Expanded(
                  child: Align(
                    alignment: center ? Alignment.center : Alignment.centerLeft,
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

              // 🔹 Filter Icon (optional)
              if (showFilterIcon)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () => _showFilterDialog(context),
                    child: Image.asset(
                      "assets/icons/summary.png",
                      width: 20,
                      height: 20,
                      color: Colors.white,
                    ),
                  ),
                ),

              Image.asset(
                "assets/icons/bell.png",
                width: 20,
                height: 20,
                color: Colors.white, // optional
              ),
            ],
          ),

          gapH16,
          // Search Field
          SizedBox(
            width: width * 0.9,
            height: 48,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    width: 302,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDF6F9),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: TextField(
                      onChanged: onSearchChanged,
                      style: GoogleFonts.montserrat(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.2,
                        letterSpacing: 0.12,
                      ),
                      decoration: InputDecoration(
                        hintText: "Search Leads",
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                        hintStyle: GoogleFonts.montserrat(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          height: 1.2,
                          letterSpacing: 0.12,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 34,
                  height: 38,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDF6F9),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Image.asset(
                    "assets/icons/search.png",
                    width: 15.75,
                    height: 15.75,
                    fit: BoxFit.contain,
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

// 🔹 Filter Dialog (reusable)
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
            String? industry,
            String? business,
            String? leadStatus,
            DateTime? fromDate,
            TimeOfDay? fromTime,
            DateTime? toDate,
            TimeOfDay? toTime,
          }) {
            // Handle filtered values here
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
