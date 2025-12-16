import 'package:flutter_app/custom_widgets/category_enums/category_enum_controller.dart';
import 'package:flutter_app/network/user_provider.dart';

import '../../export.dart';

class CustomCategories extends ConsumerWidget {
  const CustomCategories({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ✅ **FutureProvider ko async mein handle karo**
    final userIdAsync = ref.watch(userIdProvider);

    return userIdAsync.when(
      data: (userId) {
        print("✅ User ID in UI: $userId");

        final remindersAsync = ref.watch(categoryEnumControllerProvider);

        return remindersAsync.when(
          data: (reminders) {
            int countByEnum(int? enumValue) {
              if (enumValue == null) return reminders.length;
              return reminders.where((r) => r.leadEnumID == enumValue).length;
            }

            const itemColor = Color(0xFFDBEDFD);

            final categoryItems = [
              {
                'icon': 'assets/icons/lead1.png',
                'title': 'Lead',
                'enum': null,
                'count': countByEnum(null),
              },
              {
                'icon': 'assets/icons/follow1.png',
                'title': 'Follow Up',
                'enum': 4,
                'count': countByEnum(4),
              },
              {
                'icon': 'assets/icons/closed1.png',
                'title': 'Closed',
                'enum': 5,
                'count': countByEnum(5),
              },
              {
                'icon': 'assets/icons/analysis1.png',
                'title': 'Dead',
                'enum': 6,
                'count': countByEnum(6),
              },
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
                      final enumValue = item['enum'] as int?;

                      // ✅ **Correct userId pass karo**
                      ref
                          .read(categoryEnumControllerProvider.notifier)
                          .loadReminders(enumValue, userId, forceRefresh: true);

                      switch (item['title']) {
                        case 'Lead':
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => LeadScreen()),
                          );
                          break;
                        case 'Follow Up':
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => FollowUpScreen()),
                          );
                          break;
                        case 'Closed':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ClosedScreen(userId: userId),
                            ),
                          );
                          break;
                        case 'Dead':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => LeadStatusScreen(userId: userId),
                            ),
                          );
                          break;
                      }
                    },
                  );
                }).toList(),
              ),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stack) => Center(child: Text('Error: $error')),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) =>
          Center(child: Text('Error loading user ID: $error')),
    );
  }
}

// class CustomCategories extends ConsumerWidget {
//   const CustomCategories({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // ✅ Load userId first (one time)
//     ref.watch(loadUserIdProvider);

//     // Get userId from provider
//     final int userId = ref.watch(userIdProvider);

//     final remindersAsync = ref.watch(categoryEnumControllerProvider);

//     return remindersAsync.when(
//       data: (reminders) {
//         int countByEnum(int? enumValue) {
//           if (enumValue == null) return reminders.length;
//           return reminders.where((r) => r.leadEnumID == enumValue).length;
//         }

//         const itemColor = Color(0xFFDBEDFD);

//         final categoryItems = [
//           {
//             'icon': 'assets/icons/lead1.png',
//             'title': 'Lead',
//             'enum': null,
//             'count': countByEnum(null),
//           },
//           {
//             'icon': 'assets/icons/follow1.png',
//             'title': 'Follow Up',
//             'enum': 4,
//             'count': countByEnum(4),
//           },
//           {
//             'icon': 'assets/icons/closed1.png',
//             'title': 'Closed',
//             'enum': 5,
//             'count': countByEnum(5),
//           },
//           {
//             'icon': 'assets/icons/analysis1.png',
//             'title': 'Dead',
//             'enum': 6,
//             'count': countByEnum(6),
//           },
//         ];

//         return Container(
//           width: double.infinity,
//           height: 140,
//           child: GridView.count(
//             crossAxisCount: 2,
//             mainAxisSpacing: 12,
//             crossAxisSpacing: 15,
//             childAspectRatio: 165 / 59,
//             physics: const NeverScrollableScrollPhysics(),
//             children: categoryItems.map((item) {
//               return _CategoryItem(
//                 iconPath: item['icon'] as String,
//                 title: item['title'] as String,
//                 subtitle: "${item['count']} reminders",
//                 backgroundColor: itemColor,
//                 onTap: () {
//                   final enumValue = item['enum'] as int?;

//                   // ✅ Dynamic userId
//                   ref
//                       .read(categoryEnumControllerProvider.notifier)
//                       .loadReminders(enumValue, userId, forceRefresh: true);

//                   switch (item['title']) {
//                     case 'Lead':
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => LeadScreen(),
//                         ),
//                       );
//                       break;
//                     case 'Follow Up':
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => FollowUpScreen(),
//                         ),
//                       );
//                       break;
//                     case 'Closed':
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => ClosedScreen(userId: userId),
//                         ),
//                       );
//                       break;
//                     case 'Dead':
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => LeadStatusScreen(userId: userId),
//                         ),
//                       );
//                       break;
//                   }
//                 },
//               );
//             }).toList(),
//           ),
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stack) => Center(child: Text('Error: $error')),
//     );
//   }
// }
class _CategoryItem extends StatelessWidget {
  final String iconPath;
  final String title;
  final String subtitle;
  final Color backgroundColor;
  final VoidCallback? onTap;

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
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(6),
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
            // Black container icon
            Container(
              width: 29,
              height: 29,
              decoration: BoxDecoration(
                color: const Color(0xFF011640),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Center(
                child: Image.asset(
                  iconPath,
                  width: 14.66,
                  height: 14.63,
                  fit: BoxFit.contain,
                ),
              ),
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

            // Arrow
            Icon(Icons.arrow_forward, size: 12, color: const Color(0xFF011640)),
          ],
        ),
      ),
    );
  }
}
