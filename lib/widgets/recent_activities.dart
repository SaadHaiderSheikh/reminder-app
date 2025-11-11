import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RecentActivities extends StatelessWidget {
  const RecentActivities({super.key});

  final List<Map<String, String>> activities = const [
    {
      'icon': 'assets/icons/call.png',
      'title': 'Call with John Doe',
      'time': '4hr',
    },
    {
      'icon': 'assets/icons/call.png',
      'title': 'Follow-up Call',
      'time': '2hr',
    },
    {
      'icon': 'assets/icons/call.png',
      'title': 'Call with Client',
      'time': '1hr',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: activities.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = activities[index];
        return _ActivityCard(
          iconPath: item['icon']!,
          title: item['title']!,
          time: item['time']!,
        );
      },
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String time;

  const _ActivityCard({
    Key? key,
    required this.iconPath,
    required this.title,
    required this.time,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70, // increased height for title + time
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
          // Icon
          Image.asset(
            iconPath,
            width: 30,
            height: 30,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 12),

          // Title and time stacked vertically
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

          Text(
            'Scheduled',
            style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w400,
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}
