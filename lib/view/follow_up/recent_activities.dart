import 'package:flutter_app/view/follow_up/recent_activities_controller.dart';

import '../../export.dart';

class RecentActivities extends ConsumerWidget {
  const RecentActivities({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(recentActivityControllerProvider);

    return state.when(
      loading: () => const Center(child: CircularProgressIndicator()),

      error: (e, st) => Center(child: Text("Error: $e")),

      data: (activities) {
        if (activities.isEmpty) {
          return const Center(child: Text("No recent activities found"));
        }

        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: activities.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = activities[index];

            return _ActivityCard(
              title: item.individualName,
              time:
                  "${item.reminderDateTime.hour}:${item.reminderDateTime.minute.toString().padLeft(2, "0")}",
              status: item.notes,
            );
          },
        );
      },
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final String title;
  final String time;
  final String status;

  const _ActivityCard({
    Key? key,
    required this.title,
    required this.time,
    required this.status,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(
            'assets/icons/call.png',
            width: 30,
            height: 30,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 12),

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
                    fontSize: 14,
                  ),
                ),
                Text(
                  time,
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          

          // Status
          // Text(
          //   status,
          //   style: GoogleFonts.montserrat(
          //     fontWeight: FontWeight.w400,
          //     fontSize: 12,
          //     color: Colors.grey[600],
          //   ),
          // ),
        ],
      ),
    );
  }
}

// class RecentActivities extends StatelessWidget {
//   final List<RecentActivityModel> activities;

//   const RecentActivities({Key? key, required this.activities})
//     : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     if (activities.isEmpty) {
//       return const Text("No recent activities found");
//     }

//     return ListView.separated(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       itemCount: activities.length,
//       separatorBuilder: (_, __) => const SizedBox(height: 12),
//       itemBuilder: (context, index) {
//         final item = activities[index];
//         return _ActivityCard(
//           title: item.title,
//           time:
//               "${item.dateTime.hour}:${item.dateTime.minute.toString().padLeft(2, '0')}",
//           status: item.status,
//         );
//       },
//     );
//   }
// }

// class _ActivityCard extends StatelessWidget {
//   final String title;
//   final String time;
//   final String status;

//   const _ActivityCard({
//     Key? key,
//     required this.title,
//     required this.time,
//     required this.status,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 70,
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: const [
//           BoxShadow(
//             color: Color(0x0D000000),
//             blurRadius: 10,
//             offset: Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Image.asset(
//             'assets/icons/call.png', // you can make dynamic based on type
//             width: 30,
//             height: 30,
//             fit: BoxFit.contain,
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: GoogleFonts.montserrat(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 14,
//                   ),
//                 ),
//                 Text(
//                   time,
//                   style: GoogleFonts.montserrat(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 12,
//                     color: Colors.grey[600],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Text(
//             status,
//             style: GoogleFonts.montserrat(
//               fontWeight: FontWeight.w400,
//               fontSize: 12,
//               color: Colors.grey[600],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
