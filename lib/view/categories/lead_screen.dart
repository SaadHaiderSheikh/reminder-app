
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_app/utlis/app_ui.dart';
// import 'package:flutter_app/utlis/custom_appbar.dart';
// import 'package:flutter_app/custom_widgets/reminder_list.dart';
// import 'package:flutter_app/custom_widgets/filter_card.dart';
// import '../../network/user_provider.dart';
// import '../add Lead/lead_controller.dart';
//
// class LeadScreen extends ConsumerStatefulWidget {
//   const LeadScreen({super.key});
//
//   @override
//   ConsumerState<LeadScreen> createState() => _LeadScreenState();
// }
//
// class _LeadScreenState extends ConsumerState<LeadScreen> {
//   String searchQuery = '';
//   String selectedCategoryFilter = '';
//
//   final List<String> industries = const [
//     'IT',
//     'Finance',
//     'Healthcare',
//     'Tech',
//     'Retail',
//   ];
//   final List<String> businesses = const [
//     'Startup',
//     'SMB',
//     'Enterprise',
//     'Freelancer',
//   ];
//   final List<String> leadStatuses = const ['Hot', 'Warm', 'Cold'];
//
//   void _showFilterCard(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         contentPadding: EdgeInsets.zero,
//         insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         content: FilterCard(
//           industries: industries,
//           businesses: businesses,
//           leadStatuses: leadStatuses,
//           onApply: ({industry, business, leadStatus, fromDate, toDate}) {
//             setState(() {
//               selectedCategoryFilter = industry ?? '';
//             });
//             Navigator.of(ctx).pop();
//           },
//           onCancel: () => Navigator.of(ctx).pop(),
//         ),
//       ),
//     );
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     // Fetch leads for logged-in user when screen opens
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       ref.read(leadControllerProvider.notifier).fetchLeads();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final leadState = ref.watch(leadControllerProvider);
//     final loggedInUserIdAsync = ref.watch(userIdProvider);
//
//     return loggedInUserIdAsync.when(
//       data: (userId) {
//         return Scaffold(
//           backgroundColor: Colors.white,
//           appBar: PreferredSize(
//             preferredSize: const Size.fromHeight(166),
//             child: CustomAppBar(
//               center: true,
//               title: "Leads",
//               showBackButton: true,
//               onBackTap: () => Navigator.pop(context),
//               showFilterIcon: true,
//               onFilterTapped: () => _showFilterCard(context),
//               onSearchChanged: (value) => setState(() {
//                 searchQuery = value;
//               }),
//             ),
//           ),
//           body: leadState.when(
//             loading: () => const Center(child: CircularProgressIndicator()),
//             error: (e, st) => Center(child: Text("Failed to load leads: $e")),
//             data: (leads) {
//               // Remove duplicates by unique key (individualName-email-phone)
//               final uniqueMap = <String, dynamic>{};
//               for (var lead in leads) {
//                 final data = lead.data;
//                 if (data == null) continue;
//                 final key = "${data.individualName}-${data.email}-${data.phoneNumber}";
//                 uniqueMap[key] = lead;
//               }
//               final uniqueLeads = uniqueMap.values.toList();
//
//               // Apply search and category filter
//               final filteredLeads = uniqueLeads.where((lead) {
//                 final data = lead.data!;
//                 final matchesSearch = (data.individualName
//                     ?.toLowerCase()
//                     .contains(searchQuery.toLowerCase()) ??
//                     false) ||
//                     (data.company
//                         ?.toLowerCase()
//                         .contains(searchQuery.toLowerCase()) ??
//                         false) ||
//                     (data.email
//                         ?.toLowerCase()
//                         .contains(searchQuery.toLowerCase()) ??
//                         false);
//
//                 final matchesCategory = selectedCategoryFilter.isEmpty
//                     ? true
//                     : (data.industryType
//                     ?.toLowerCase()
//                     .contains(selectedCategoryFilter.toLowerCase()) ??
//                     false);
//
//                 return matchesSearch && matchesCategory;
//               }).toList();
//
//               return ReminderListWidget(
//                 searchQuery: searchQuery,
//                 selectedCategoryFilter: selectedCategoryFilter,
//                 //remindersOverride: filteredLeads,
//               );
//             },
//           ),
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (e, st) => Center(child: Text("Failed to get logged-in user: $e")),
//     );
//   }
// }
import '../../custom_widgets/reminder_list.dart';
import '../../export.dart';
import '../../network/user_provider.dart';
import '../add Lead/lead_controller.dart';

class LeadScreen extends ConsumerStatefulWidget {
  const LeadScreen({super.key});

  @override
  ConsumerState<LeadScreen> createState() => _LeadScreenState();
}

class _LeadScreenState extends ConsumerState<LeadScreen> {
  String searchQuery = '';
  String selectedCategoryFilter = '';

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
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        insetPadding:
        const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: FilterCard(
          industries: industries,
          businesses: businesses,
          leadStatuses: leadStatuses,
          onApply: ({industry, business, leadStatus, fromDate, toDate}) {
            setState(() {
              selectedCategoryFilter = industry ?? '';
            });
            Navigator.of(ctx).pop();
          },
          onCancel: () => Navigator.of(ctx).pop(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final leadState = ref.watch(leadControllerProvider);
    final loggedInUserIdAsync = ref.watch(userIdProvider);

    return loggedInUserIdAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) =>
          Center(child: Text("Failed to get logged-in user: $e")),
      data: (_) {
        return Scaffold(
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
              onSearchChanged: (value) =>
                  setState(() => searchQuery = value),
            ),
          ),
          body: leadState.when(
            loading: () =>
            const Center(child: CircularProgressIndicator()),
            error: (e, _) =>
                Center(child: Text("Failed to load leads: $e")),
            data: (leads) {
              final q = searchQuery.toLowerCase();

              final filteredLeads = leads.where((lead) {
                final data = lead.data!;
                final matchesSearch =
                    data.individualName?.toLowerCase().contains(q) ==
                        true ||
                        data.company?.toLowerCase().contains(q) == true ||
                        data.email?.toLowerCase().contains(q) == true;

                final matchesCategory = selectedCategoryFilter.isEmpty
                    ? true
                    : data.industryType
                    ?.toLowerCase()
                    .contains(
                    selectedCategoryFilter.toLowerCase()) ==
                    true;

                return matchesSearch && matchesCategory;
              }).toList();

              return ReminderListWidget(
                searchQuery: searchQuery,
                selectedCategoryFilter: selectedCategoryFilter,
                remindersOverride: filteredLeads, // ✅ IMPORTANT
              );
            },
          ),
        );
      },
    );
  }
}
