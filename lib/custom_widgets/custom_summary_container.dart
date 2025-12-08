import '../export.dart';

class CustomSummaryContainer extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final remindersAsync = ref.watch(reminderControllerProvider);

    return remindersAsync.when(
      data: (reminders) {
        final totalLeads = reminders.length;
        final followUps = reminders
            .where((r) => r.category == 'Follow Up')
            .length;
        final closed = reminders.where((r) => r.category == 'Closed').length;
        final leadStatus = reminders
            .where((r) => r.category == 'Lead Status')
            .length;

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
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => FilterDialog(
                          onApply:
                              ({
                                industry,
                                business,
                                leadStatus,
                                fromDate,
                                toDate,
                              }) {
                                print(industry);
                                print(business);
                                print(leadStatus);
                                print(fromDate);
                                print(toDate);
                              },
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(shape: BoxShape.circle),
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

              // Row 2: Icon + summary + avatars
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
                        width: 14.66,
                        height: 14.63,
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
                  const SizedBox(width: 10),
                  _StackedAvatars(avatars: avatars),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 10),

              // Row 3: Stats
              Row(
                children: [
                  _StatColumn(
                    label: 'Total Leads',
                    value: totalLeads.toString(),
                  ),
                  const _VerticalDivider(),
                  _StatColumn(label: 'Follow Ups', value: followUps.toString()),
                  const _VerticalDivider(),
                  _StatColumn(label: 'Closed', value: closed.toString()),
                  const _VerticalDivider(),
                  _StatColumn(
                    label: 'Lead Status',
                    value: leadStatus.toString(),
                  ),
                ],
              ),
            ],
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
    );
  }
}

// class _StatColumn extends StatelessWidget {
//   final String label;
//   final String value;

//   const _StatColumn({
//     required this.label,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: Column(
//         children: [
//           Text(
//             value,
//             style: GoogleFonts.poppins(
//               fontSize: 18,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: GoogleFonts.poppins(
//               fontSize: 11,
//               color: Colors.grey[600],
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _VerticalDivider extends StatelessWidget {
//   const _VerticalDivider();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 1,
//       height: 30,
//       color: Colors.grey[300],
//       margin: const EdgeInsets.symmetric(horizontal: 8),
//     );
//   }
// }

// class _StackedAvatars extends StatelessWidget {
//   final List<ImageProvider>? avatars;

//   const _StackedAvatars({this.avatars});

//   @override
//   Widget build(BuildContext context) {
//     final defaultAvatars = [
//       const AssetImage('assets/images/avatar1.jpg'),
//       const AssetImage('assets/images/avatar2.jpg'),
//       const AssetImage('assets/images/avatar3.jpg'),
//     ];

//     final list = avatars ?? defaultAvatars;
//     const double avatarSize = 32.0;
//     const double overlap = 8.0;

//     return SizedBox(
//       width: avatarSize + (list.length - 1) * (avatarSize - overlap),
//       height: avatarSize,
//       child: Stack(
//         children: List.generate(list.length, (index) {
//           return Positioned(
//             left: index * (avatarSize - overlap),
//             child: CircleAvatar(
//               radius: avatarSize / 2,
//               backgroundImage: list[index],
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }

// filter Dilog box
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
  String? selectedIndustry = "All";
  String? selectedBusiness = "All";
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

            /// Industry
            dropDown(
              label: "Industry",
              value: selectedIndustry!,
              items: ["All", "IT", "Finance", "Health"],
              onChanged: (v) => setState(() => selectedIndustry = v),
            ),

            /// Business
            dropDown(
              label: "Business",
              value: selectedBusiness!,
              items: ["All", "Business A", "Business B", "Business C"],
              onChanged: (v) => setState(() => selectedBusiness = v),
            ),

            dropDown(
              label: "Leads",
              value: selectedLead!,
              items: ["Cold Leads", "Hot Leads", "Warm Leads"],
              onChanged: (v) => setState(() => selectedLead = v),
            ),

            /// Date & Time (two fields row)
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
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            size: 18,
                            color: Colors.blue,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            fromDate == null
                                ? "From"
                                : "${fromDate!.day}/${fromDate!.month}/${fromDate!.year}",
                            style: GoogleFonts.montserrat(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: pickToDate,
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.calendar_today,
                            size: 18,
                            color: Colors.blue,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            toDate == null
                                ? "To"
                                : "${toDate!.day}/${toDate!.month}/${toDate!.year}",
                            style: GoogleFonts.montserrat(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.blue.shade300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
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
                        industry: selectedIndustry,
                        business: selectedBusiness,
                        leadStatus: selectedLead,
                        fromDate: fromDate,
                        toDate: toDate,
                      );
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2F80ED),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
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

              // 🔥 Smooth popup animation + rounded menu + better style
              menuMaxHeight: 260,
              borderRadius: BorderRadius.circular(12),
              elevation: 3,

              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Colors.grey,
                size: 22,
              ),

              // 🔥 Items with Icons ONLY for Leads dropdown
              items: items.map((item) {
                IconData? leadIcon;

                if (item == "Cold Leads") leadIcon = Icons.ac_unit;
                if (item == "Hot Leads") leadIcon = Icons.local_fire_department;
                if (item == "Warm Leads") leadIcon = Icons.wb_sunny;

                return DropdownMenuItem(
                  value: item,
                  child: Row(
                    children: [
                      if (label == "Leads") ...[
                        Icon(leadIcon, size: 18, color: Colors.blue),
                        const SizedBox(width: 10),
                      ],
                      Text(
                        item,
                        style: GoogleFonts.montserrat(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),

              onChanged: (v) => onChanged(v!),
            ),
          ),
        ),

        const SizedBox(height: 12),
      ],
    );
  }
}
// filter Dilog box end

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
