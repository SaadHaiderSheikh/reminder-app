import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/widgets/utlis/app_spacing.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

/// A reusable summary card widget with dynamic counts
class CustomSummaryContainer extends StatelessWidget {
  final String title;
  final String summary;
  final List<ImageProvider>? avatars;

  const CustomSummaryContainer({
    Key? key,
    this.title = 'Summary',
    this.summary = 'Analytical Summary Track your Leads and interaction',
    this.avatars,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ReminderProvider>(
      builder: (_, provider, __) {
        final totalLeads = provider.reminders.length;
        final leads = provider.reminders.where((r) => r.category == 'Lead').length;
        final followUps = provider.reminders.where((r) => r.category == 'Follow Up').length;
        final closed = provider.reminders.where((r) => r.category == 'Closed').length;
        final leadStatus = provider.reminders.where((r) => r.category == 'Lead Status').length;

        return Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF),
            borderRadius: BorderRadius.circular(12.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Row 1: Title + icon
              Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Image.asset(
                    'assets/icons/summary.png',
                    width: 16,
                    height: 16,
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Row 2: Icon + summary + avatars
              Row(
                children: [
                  Image.asset(
                    'assets/icons/analysis.png',
                    width: 29,
                    height: 29,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      summary,
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        height: 1.0,
                        letterSpacing: -0.1,
                        color: Colors.black,
                      ),
                      maxLines: 2,
                    ),
                  ),
                  gapW10,
                  _StackedAvatars(avatars: avatars),
                ],
              ),
              gapH10,
              const Divider(height: 1),
              gapH10,

              // Row 3: 5-column stats
              Row(
                children: [
                  _StatColumn(label: 'Total Lead', value: totalLeads.toString()),
                  const _VerticalDivider(),
                  _StatColumn(label: 'Leads', value: leads.toString()),
                  const _VerticalDivider(),
                  _StatColumn(label: 'Follow Ups', value: followUps.toString()),
                  const _VerticalDivider(),
                  _StatColumn(label: 'Closed', value: closed.toString()),
                  const _VerticalDivider(),
                  _StatColumn(label: 'Lead Status', value: leadStatus.toString()),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatColumn extends StatelessWidget {
  final String label;
  final String value;

  const _StatColumn({Key? key, required this.label, required this.value}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Label
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1, // single line
            overflow: TextOverflow.ellipsis,
            softWrap: false,
            style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w600,
              fontSize: 12, // smaller size
              letterSpacing: 0.1,
            ),
          ),
          const SizedBox(height: 4),
          // Value
          Text(
            value,
            textAlign: TextAlign.center,
            style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w500,
              fontSize: 20, // value size remains readable
              height: 1.0,
              color: Colors.blueAccent,
            ),
          ),
        ],
      ),
    );
  }
}





class _StackedAvatars extends StatelessWidget {
  final List<ImageProvider>? avatars;

  const _StackedAvatars({Key? key, this.avatars}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final pics = avatars ??
        [
          const AssetImage('assets/images/avatar.jpg'),
          const AssetImage('assets/images/blackman.png'),
          const AssetImage('assets/images/avatar.jpg'),
        ];

    const double size = 36;
    const double overlap = 18;

    return SizedBox(
      width: size + (pics.length - 1) * (size - overlap),
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: List.generate(pics.length, (i) {
          return Positioned(
            left: i * (size - overlap),
            child: CircleAvatar(
              radius: size / 2,
              backgroundImage: pics[i],
            ),
          );
        }),
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 42,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: Colors.grey.shade300,
    );
  }
}
