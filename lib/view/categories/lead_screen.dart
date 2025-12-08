// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import 'package:flutter_app/provider/reminder_provider.dart';
// import 'package:flutter_app/provider/lead_filter_provider.dart';
// import 'package:flutter_app/widgets/utlis/app_ui.dart'; // Contains screenPadding
// import 'package:flutter_app/widgets/utlis/custom_appbar.dart';
// import 'package:flutter_app/widgets/reminder_list.dart';
// import 'package:flutter_app/widgets/filter_card.dart';
// import 'package:flutter_app/model/reminder_model.dart';
//
// class LeadScreen extends StatefulWidget {
//   const LeadScreen({super.key});
//
//   @override
//   State<LeadScreen> createState() => _LeadScreenState();
// }
//
// class _LeadScreenState extends State<LeadScreen> {
//   String searchQuery = "";
//
//   final List<String> industries = const ['IT', 'Finance', 'Healthcare', 'Tech', 'Retail'];
//   final List<String> businesses = const ['Startup', 'SMB', 'Enterprise', 'Freelancer'];
//   final List<String> leadStatuses = const ['Hot', 'Warm', 'Cold'];
//
//   void _showFilterCard(BuildContext context) {
//     // FIX: Access provider with listen: false here, as we only need to call setFilters.
//     final filterSetter = Provider.of<LeadFilterProvider>(context, listen: false);
//
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         contentPadding: EdgeInsets.zero,
//         insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//
//         content: FilterCard(
//           industries: industries,
//           businesses: businesses,
//           leadStatuses: leadStatuses,
//
//           onApply: ({industry, business, leadStatus, fromDate, toDate}) {
//             print('Applying Filters: Industry=$industry, Status=$leadStatus, FromDate=$fromDate');
//
//             filterSetter.setFilters(
//               industry: industry,
//               business: business,
//               leadStatus: leadStatus,
//               fromDate: fromDate,
//               toDate: toDate,
//             );
//             Navigator.of(ctx).pop();
//           },
//
//           onCancel: () {
//             Navigator.of(ctx).pop();
//           },
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // 1. LISTEN to LeadFilterProvider. When setFilters calls notifyListeners, the build method runs again.
//     final leadFilterProvider = Provider.of<LeadFilterProvider>(context);
//
//     // 2. Get UNFILTERED data (no need to listen here)
//     final reminderProvider = Provider.of<ReminderProvider>(context, listen: false);
//
//     // 3. APPLY FILTERS based on the current state of leadFilterProvider
//     List<Reminder> unfilteredReminders = reminderProvider.reminders;
//     List<Reminder> filteredReminders = leadFilterProvider.filterReminders(unfilteredReminders);
//
//     print('Current Filters Applied: Industry=${leadFilterProvider.selectedIndustry}, List Size: ${filteredReminders.length}');
//
//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: PreferredSize(
//           preferredSize: const Size.fromHeight(166),
//           child: CustomAppBar(
//             title: "Leads",
//
//             // 🔥 Back button MUST be enabled
//             showBackButton: true,
//
//             // 🔥 Correct back navigation
//             onBackTap: () => Navigator.pop(context),
//
//             // 🔥 Filter icon
//             showFilterIcon: true,
//
//             // 🔥 Use built-in dialog
//          //   onFilterTapped: () => CustomAppBar._showFilterDialog(context),
//
//             // 🔥 Search callback
//             onSearchChanged: (value) {
//               setState(() {
//                 searchQuery = value;
//               });
//             },
//           ),
//         ),
//
//         body: Padding(
//           padding: const EdgeInsets.all(screenPadding),
//           child:
//           ReminderListWidget(
//             selectedCategoryFilter: 'Lead', // Only show items with category 'Lead'
//             searchQuery: searchQuery,
//             remindersOverride: filteredReminders, // <-- PASS THE FILTERED LIST
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/provider/lead_filter_provider.dart';
import 'package:flutter_app/utlis/app_ui.dart'; // screenPadding
import 'package:flutter_app/utlis/custom_appbar.dart';
import 'package:flutter_app/custom_widgets/reminder_list.dart';
import 'package:flutter_app/custom_widgets/filter_card.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class LeadScreen extends ConsumerStatefulWidget {
  const LeadScreen({super.key});

  @override
  ConsumerState<LeadScreen> createState() => _LeadScreenState();
}

class _LeadScreenState extends ConsumerState<LeadScreen> {
  String searchQuery = "";

  final List<String> industries = const [
    'IT',
    'Finance',
    'Healthcare',
    'Tech',
    'Retail',
  ];
  final List<String> businesses = const [
    'Startup',
    'SMB',
    'Enterprise',
    'Freelancer',
  ];
  final List<String> leadStatuses = const ['Hot', 'Warm', 'Cold'];

  void _showFilterCard(BuildContext context) {
    final filterController = ref.read(leadFilterControllerProvider.notifier);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: FilterCard(
          industries: industries,
          businesses: businesses,
          leadStatuses: leadStatuses,
          onApply: ({industry, business, leadStatus, fromDate, toDate}) {
            filterController.setFilters(
              industry: industry,
              business: business,
              leadStatus: leadStatus,
              fromDate: fromDate,
              toDate: toDate,
            );
            Navigator.of(ctx).pop();
          },
          onCancel: () => Navigator.of(ctx).pop(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final filterState = ref.watch(leadFilterControllerProvider);
    final remindersAsync = ref.watch(reminderControllerProvider);
    final filterController = ref.read(leadFilterControllerProvider.notifier);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(166),
          child: CustomAppBar(
            center: true,
            title: "Leads",
            showBackButton: true,
            onBackTap: () => Navigator.pop(context),
            showFilterIcon: true,
            onFilterTapped: () => _showFilterCard(context),
            onSearchChanged: (value) => setState(() {
              searchQuery = value;
            }),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(screenPadding),
          child: remindersAsync.when(
            data: (reminders) {
              // Apply filters
              final filteredReminders = filterController.filterReminders(
                reminders,
              );

              return ReminderListWidget(
                selectedCategoryFilter: 'Lead',
                searchQuery: searchQuery,
                remindersOverride: filteredReminders,
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(child: Text('Error: $error')),
          ),
        ),
      ),
    );
  }
}
