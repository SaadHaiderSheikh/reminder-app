import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/widgets/utlis/app_icon.dart';
import 'package:flutter_app/widgets/utlis/app_spacing.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'filter_card.dart'; // import your FilterCard here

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
            color: Colors.white,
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
              // Row 1: Title + Filter Icon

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
                  GestureDetector(
                    onTap: () => _showFilterDialog(context),
                    child: Container(
                      padding: const EdgeInsets.all(8), // increases tappable area
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        AppIcons.filter, // your filter icon
                        width: 16,
                        height: 16,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Row 2: Icon + summary + avatars
              Row(
                children: [
                  Container(
                    width: 29,
                    height: 29,
                    decoration: BoxDecoration(
                      color: const Color(0xFF011640), // background color #011640
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Center(
                      child: Image.asset(
                        AppIcons.analysis,
                        width: 14.66,   // icon width
                        height: 14.63,  // icon height
                        fit: BoxFit.contain,
                      ),
                    ),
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
              gapH16,
              const Divider(height: 1),
              gapH10,

              // Row 3: Stats
              Row(
                children: [
                  _StatColumn(label: 'Total Leads', value: totalLeads.toString()),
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

  /// Show filter card dialog centered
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
          Text(
            label.toUpperCase(), // text-transform: uppercase
            maxLines: 1,
            softWrap: false,
            overflow: TextOverflow.visible,
            textAlign: TextAlign.center,
            style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w700,      // font-weight: 700 (Bold)
              fontSize: 9,                      // font-size: 9px
              height: 24 / 9,                   // line-height: 24px
              letterSpacing: 0.15,              // letter-spacing: 0.15px
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: GoogleFonts.montserrat(
              fontWeight: FontWeight.w500,
              fontSize: 20,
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

    const double size = 30;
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
