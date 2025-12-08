import '../export.dart';

class CustomCategories extends ConsumerWidget {
  const CustomCategories({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final remindersAsync = ref.watch(reminderControllerProvider);

    return remindersAsync.when(
      data: (reminders) {
        int countByCategory(String category) =>
            reminders.where((r) => r.category == category).length;

        const itemColor = Color(0xFFDBEDFD);

        final categoryItems = [
          {
            'icon': 'assets/icons/lead1.png',
            'title': 'Lead',
            'count': countByCategory('Lead'),
          },
          {
            'icon': 'assets/icons/analysis1.png',
            'title': 'Lead Status',
            'count': reminders.length,
          },
          {
            'icon': 'assets/icons/closed1.png',
            'title': 'Closed',
            'count': countByCategory('Closed'),
          },
          {
            'icon': 'assets/icons/follow1.png',
            'title': 'Follow Up',
            'count': countByCategory('Follow Up'),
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
                  switch (item['title']) {
                    case 'Lead':
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LeadScreen()),
                      );
                      break;
                    case 'Lead Status':
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LeadStatusScreen(),
                        ),
                      );
                      break;
                    case 'Closed':
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ClosedScreen()),
                      );
                      break;
                    case 'Follow Up':
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FollowUpScreen(),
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
  }
}

// class _CategoryItem extends StatelessWidget {
//   final String iconPath;
//   final String title;
//   final String subtitle;
//   final Color backgroundColor;
//   final VoidCallback onTap;

//   const _CategoryItem({
//     required this.iconPath,
//     required this.title,
//     required this.subtitle,
//     required this.backgroundColor,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         decoration: BoxDecoration(
//           color: backgroundColor,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Row(
//           children: [
//             Image.asset(
//               iconPath,
//               width: 32,
//               height: 32,
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   const SizedBox(height: 2),
//                   Text(
//                     subtitle,
//                     style: const TextStyle(
//                       fontSize: 12,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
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
