import 'package:flutter_app/custom_widgets/filters/filters_controller.dart';
import 'package:flutter_app/custom_widgets/filters/filters_modal.dart';

import '../../export.dart';

class CustomSummaryContainer extends ConsumerStatefulWidget {
  final String title;
  final String summary;
  final List<ImageProvider>? avatars;
  final int userId;

  const CustomSummaryContainer({
    Key? key,
    this.title = 'Summary',
    this.summary = 'Analytical Summary Track your Leads and interaction',
    this.avatars,
    required this.userId,
  }) : super(key: key);

  @override
  ConsumerState<CustomSummaryContainer> createState() =>
      _CustomSummaryContainerState();
}

class _CustomSummaryContainerState
    extends ConsumerState<CustomSummaryContainer> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = ref.read(leadStatsControllerProvider);
      if (state.value == null) {
        // ✅ Pass userId with empty request
        ref
            .read(leadStatsControllerProvider.notifier)
            .loadStats(LeadStatsFilterRequest(userId: widget.userId));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final statsAsync = ref.watch(leadStatsControllerProvider);

    return statsAsync.when(
      data: (stats) {
        /// ✅ DEFAULT STATS WHEN NULL
        final safeStats = stats;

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
              /// HEADER WITH TITLE + FILTER BUTTON
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => FilterDialog(
                          onApply:
                              ({
                                String? industry,
                                String? business,
                                String? leadStatus,
                                DateTime? fromDate,
                                DateTime? toDate,
                              }) {
                                print("✅ Applying filter...");
                                ref
                                    .read(leadStatsControllerProvider.notifier)
                                    .loadStats(
                                      LeadStatsFilterRequest(
                                        industryName: industry,
                                        businessName: business,
                                        leadStatus: _mapLeadStatusEnum(
                                          leadStatus,
                                        ),
                                        fromDate: fromDate,
                                        toDate: toDate,
                                        userId: widget.userId,
                                      ),
                                    );
                              },
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      child: Image.asset(
                        AppIcons.filter,
                        width: 16,
                        height: 16,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              /// SUMMARY ROW
              Row(
                children: [
                  Container(
                    width: 29,
                    height: 29,
                    decoration: BoxDecoration(
                      color: const Color(0xFF011640),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Center(
                      child: Image.asset(
                        AppIcons.analysis,
                        width: 14,
                        height: 14,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.summary,
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        height: 1.0,
                      ),
                      maxLines: 2,
                    ),
                  ),
                  const SizedBox(width: 10),
                  _StackedAvatars(avatars: widget.avatars),
                ],
              ),

              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 10),

              /// STATS ROW (USING safeStats)
              Row(
                children: [
                  _StatColumn(
                    label: 'Total Leads',
                    value: safeStats.totalLeads.toString(),
                  ),
                  _StatColumn(
                    label: 'Follow Ups',
                    value: safeStats.followUpsLeads.toString(),
                  ),
                  _StatColumn(
                    label: 'Closed',
                    value: safeStats.closedLeased.toString(),
                  ),
                  _StatColumn(
                    label: 'Dead',
                    value: safeStats.deadLeads.toString(),
                  ),
                ],
              ),
            ],
          ),
        );
      },
      loading: () => Container(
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
        child: Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
        ),
      ),
      error: (error, stack) => Container(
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
          children: [
            Text(
              'Error loading data',
              style: GoogleFonts.poppins(color: Colors.red),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                // ✅ Pass userId on retry
                ref
                    .read(leadStatsControllerProvider.notifier)
                    .loadStats(LeadStatsFilterRequest(userId: widget.userId));
              },
              child: Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  /// Lead Status Converter
  int? _mapLeadStatusEnum(String? value) {
    if (value == null) return null;

    switch (value) {
      case "Hot Leads":
        return 1;
      case "Warm Leads":
        return 2;
      case "Cold Leads":
        return 3;
      case "Follow Up":
        return 4;
      case "Closed":
        return 5;
      case "Dead":
        return 6;
      default:
        return null;
    }
  }
}

// Filter Dialog box
class FilterDialog extends StatefulWidget {
  final Function({
    String? industry,
    String? business,
    String? leadStatus,
    DateTime? fromDate,
    DateTime? toDate,
  })
  onApply;

  const FilterDialog({super.key, required this.onApply});

  @override
  State<FilterDialog> createState() => _FilterDialogState();
}

class _FilterDialogState extends State<FilterDialog> {
  TextEditingController industryName = TextEditingController();
  TextEditingController businessName = TextEditingController();

  String? selectedLead = "Cold Leads";
  DateTime? fromDate;
  DateTime? toDate;

  Future<void> pickFromDate() async {
    final pick = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
    );
    if (pick != null) setState(() => fromDate = pick);
  }

  Future<void> pickToDate() async {
    final pick = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1990),
      lastDate: DateTime(2100),
    );
    if (pick != null) setState(() => toDate = pick);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 400,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Filters",
              style: GoogleFonts.montserrat(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),

            /// INDUSTRY FIELD
            CustomTextField(
              placeholder: "Industry Name",
              controller: industryName,
            ),
            const SizedBox(height: 16),

            /// BUSINESS FIELD
            CustomTextField(
              placeholder: "Business Name",
              controller: businessName,
            ),
            const SizedBox(height: 16),

            /// LEADS DROPDOWN
            dropDown(
              label: "Leads",
              value: selectedLead!,
              items: ["Cold Leads", "Hot Leads", "Warm Leads"],
              onChanged: (v) => setState(() => selectedLead = v),
            ),

            const SizedBox(height: 16),

            /// DATE PICKERS (From - To)
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Date & Time",
                style: GoogleFonts.montserrat(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 6),

            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: pickFromDate,
                    child: _dateBox(
                      fromDate == null
                          ? "From"
                          : "${fromDate!.day}/${fromDate!.month}/${fromDate!.year}",
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: pickToDate,
                    child: _dateBox(
                      toDate == null
                          ? "To"
                          : "${toDate!.day}/${toDate!.month}/${toDate!.year}",
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// BUTTONS (Cancel + Apply)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.blue.shade300),
                    ),
                    child: Text(
                      "Cancel",
                      style: GoogleFonts.montserrat(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onApply(
                        industry: industryName.text.trim().isEmpty
                            ? null
                            : industryName.text.trim(),
                        business: businessName.text.trim().isEmpty
                            ? null
                            : businessName.text.trim(),
                        leadStatus: selectedLead,
                        fromDate: fromDate,
                        toDate: toDate,
                      );
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2F80ED),
                    ),
                    child: Text(
                      "Apply",
                      style: GoogleFonts.montserrat(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _dateBox(String text) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_today, size: 18, color: Colors.blue),
          const SizedBox(width: 8),
          Text(text, style: GoogleFonts.montserrat()),
        ],
      ),
    );
  }

  Widget dropDown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.montserrat(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              items: items
                  .map(
                    (item) => DropdownMenuItem(
                      value: item,
                      child: Text(
                        item,
                        style: GoogleFonts.montserrat(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) => onChanged(v!),
            ),
          ),
        ),
      ],
    );
  }
}

// filter Dialog box end

class _StatColumn extends StatelessWidget {
  final String label;
  final String value;

  const _StatColumn({Key? key, required this.label, required this.value})
    : super(key: key);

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
              fontWeight: FontWeight.w700, // font-weight: 700 (Bold)
              fontSize: 9, // font-size: 9px
              height: 24 / 9, // line-height: 24px
              letterSpacing: 0.15, // letter-spacing: 0.15px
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
    final pics =
        avatars ??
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
            child: CircleAvatar(radius: size / 2, backgroundImage: pics[i]),
          );
        }),
      ),
    );
  }
}

// class _VerticalDivider extends StatelessWidget {
//   const _VerticalDivider({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 1,
//       height: 42,
//       margin: const EdgeInsets.symmetric(horizontal: 8),
//       color: Colors.grey.shade300,
//     );
//   }
// }

/////////////////////////////
// class CustomSummaryContainer extends ConsumerWidget {
//   final String title;
//   final String summary;
//   final List<ImageProvider>? avatars;

//   const CustomSummaryContainer({
//     Key? key,
//     this.title = 'Summary',
//     this.summary = 'Analytical Summary Track your Leads and interaction',
//     this.avatars,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final statsAsync = ref.watch(leadStatsControllerProvider);

//     // final remindersAsync = ref.watch(reminderControllerProvider);

//     return statsAsync.when(
//       data: (stats) {
//         if (stats == null) {
//           return const Text("Apply filter to load stats");
//         }

//         // final totalLeads = reminders.length;
//         // final followUps = reminders
//         //     .where((r) => r.category == 'Follow Up')
//         //     .length;
//         // final closed = reminders.where((r) => r.category == 'Closed').length;
//         // final leadStatus = reminders.where((r) => r.category == 'Dead').length;

//         return Container(
//           padding: const EdgeInsets.all(16.0),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12.0),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.08),
//                 blurRadius: 8,
//                 offset: const Offset(0, 3),
//               ),
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Row 1: Title + Filter Icon
//               Row(
//                 children: [
//                   Expanded(
//                     child: Text(
//                       title,
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                       ),
//                     ),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       showDialog(
//                         context: context,
//                         builder: (_) => FilterDialog(
//                           onApply:
//                               ({
//                                 ref.read(leadStatsControllerProvider.notifier).loadStats(
//   LeadStatsFilterRequest(
//     industryName: industry,
//     businessName: business,
//     leadStatus: _mapLeadStatusEnum(leadStatus),  // enum mapping
//     fromDate: fromDate,
//     toDate: toDate,
//   ),
// );

//                                 // industry,
//                                 // business,
//                                 // leadStatus,
//                                 // fromDate,
//                                 // toDate,
//                               }) {
//                                 print(industry);
//                                 print(business);
//                                 print(leadStatus);
//                                 print(fromDate);
//                                 print(toDate);
//                               },
//                         ),
//                       );
//                     },
//                     child: Container(
//                       padding: const EdgeInsets.all(8),
//                       decoration: const BoxDecoration(shape: BoxShape.circle),
//                       child: Image.asset(
//                         AppIcons.filter,
//                         width: 16,
//                         height: 16,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),

//               // Row 2: Icon + summary + avatars
//               Row(
//                 children: [
//                   Container(
//                     width: 29,
//                     height: 29,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF011640),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                     child: Center(
//                       child: Image.asset(
//                         AppIcons.analysis,
//                         width: 14.66,
//                         height: 14.63,
//                         fit: BoxFit.contain,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   Expanded(
//                     child: Text(
//                       summary,
//                       style: GoogleFonts.montserrat(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 12,
//                         height: 1.0,
//                         letterSpacing: -0.1,
//                         color: Colors.black,
//                       ),
//                       maxLines: 2,
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   _StackedAvatars(avatars: avatars),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               const Divider(height: 1),
//               const SizedBox(height: 10),

//               // Row 3: Stats
//               Row(
//                 children: [
//                   _StatColumn(
//                     label: 'Total Leads',
//                     value: stats.totalLeads.toString(),
//                   ),
//                   _VerticalDivider(),
//                   _StatColumn(
//                     label: 'Follow Ups',
//                     value: stats.followUpsLeads.toString(),
//                   ),
//                   _VerticalDivider(),
//                   _StatColumn(
//                     label: 'Closed',
//                     value: stats.closedLeased.toString(),
//                   ),
//                   _VerticalDivider(),
//                   _StatColumn(label: 'Dead', value: stats.deadLeads.toString()),
//                 ],
//               ),
//               // Row(
//               //   children: [
//               //     _StatColumn(
//               //       label: 'Total Leads',
//               //       value: totalLeads.toString(),
//               //     ),
//               //     const _VerticalDivider(),
//               //     _StatColumn(label: 'Follow Ups', value: followUps.toString()),
//               //     const _VerticalDivider(),
//               //     _StatColumn(label: 'Closed', value: closed.toString()),
//               //     const _VerticalDivider(),
//               //     _StatColumn(label: 'Dead', value: leadStatus.toString()),
//               //   ],
//               // ),
//             ],
//           ),
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stack) => Center(child: Text('Error: $error')),
//     );
//   }
// }
