import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../view/add Lead/lead_controller.dart';
import '../view/add Lead/model/create_lead.dart';
import '../custom_widgets/reminder_form_screen.dart';
import '../custom_widgets/reminder_list.dart';
import '../network/user_provider.dart';
import '../utlis/custom_appbar.dart';


// class AddLeadScreen extends ConsumerStatefulWidget {
//   const AddLeadScreen({super.key});
//
//   @override
//   ConsumerState<AddLeadScreen> createState() => _AddLeadScreenState();
// }
//
// class _AddLeadScreenState extends ConsumerState<AddLeadScreen> {
//   String searchQuery = '';
//   String selectedCategoryFilter = '';
//
//   @override
//   void initState() {
//     super.initState();
//     // Fetch all leads when screen opens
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
//     List<CreadLead> filteredLeads = [];
//
//     // Deduplicate + filter leads
//     leadState.when(
//       data: (leads) {
//         final uniqueMap = <int?, CreadLead>{};
//         for (var lead in leads) {
//           final id = lead.data?.leadReminderId;
//           if (id != null) uniqueMap[id] = lead;
//         }
//         final uniqueLeads = uniqueMap.values.toList();
//
//         filteredLeads = uniqueLeads.where((lead) {
//           final data = lead.data!;
//           final matchesSearch = data.individualName!.toLowerCase().contains(searchQuery.toLowerCase()) ||
//               (data.company?.toLowerCase().contains(searchQuery.toLowerCase()) ?? false) ||
//               (data.email?.toLowerCase().contains(searchQuery.toLowerCase()) ?? false);
//
//           final matchesCategory = selectedCategoryFilter.isEmpty
//               ? true
//               : (data.industryType?.toLowerCase().contains(selectedCategoryFilter.toLowerCase()) ?? false);
//
//           return matchesSearch && matchesCategory;
//         }).toList();
//       },
//       loading: () => filteredLeads = [],
//       error: (e, st) => filteredLeads = [],
//     );
//
//     return loggedInUserIdAsync.when(
//       data: (loggedInUserId) {
//         return Scaffold(
//           backgroundColor: Colors.white,
//           appBar: CustomAppBar(
//             title: "Leads",
//             showFilterIcon: true,
//             center: true,
//             onSearchChanged: (val) => setState(() => searchQuery = val),
//           ),
//           body: leadState.when(
//             loading: () => const Center(child: CircularProgressIndicator()),
//             data: (_) => Column(
//               children: [
//                 Expanded(
//                   child: ReminderListWidget(
//                     searchQuery: searchQuery,
//                     selectedCategoryFilter: selectedCategoryFilter,
//                     remindersOverride: filteredLeads,
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: SizedBox(
//                     width: double.infinity,
//                     height: 50,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => ReminderFormScreen(
//                               existingLead: null,
//                               onSave: (Data? formData) async {
//                                 if (formData == null) return;
//
//                                 final controller = ref.read(leadControllerProvider.notifier);
//
//                                 // ADD NEW LEAD
//                                 await controller.addLead(CreadLead(data: formData));
//
//                                 // FETCH AGAIN to remove duplicates & update list
//                                 await controller.fetchLeads();
//
//                                 if (mounted) {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     const SnackBar(content: Text("Lead added successfully!")),
//                                   );
//                                 }
//                               },
//                             ),
//                           ),
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blueAccent,
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                       ),
//                       child: const Text(
//                         "Add Lead",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.w600,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),
//               ],
//             ),
//             error: (e, st) => Center(child: Text('Failed to load leads: $e')),
//           ),
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (e, st) => Center(child: Text("Failed to get user ID: $e")),
//     );
//   }
// }
class AddLeadScreen extends ConsumerStatefulWidget {
  const AddLeadScreen({super.key});

  @override
  ConsumerState<AddLeadScreen> createState() => _AddLeadScreenState();
}

class _AddLeadScreenState extends ConsumerState<AddLeadScreen> {
  String searchQuery = '';
  String selectedCategoryFilter = '';

  @override
  Widget build(BuildContext context) {
    final leadState = ref.watch(leadControllerProvider);
    final loggedInUserIdAsync = ref.watch(userIdProvider);

    return loggedInUserIdAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text("Failed to get user ID: $e")),
      data: (_) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: CustomAppBar(
            title: "Leads",
            showFilterIcon: true,
            center: true,
            onSearchChanged: (val) => setState(() => searchQuery = val),
          ),
          body: leadState.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Failed to load leads: $e')),
            data: (leads) {
              final filteredLeads = leads.where((lead) {
                final data = lead.data!;
                final q = searchQuery.toLowerCase();

                final matchesSearch =
                    data.individualName?.toLowerCase().contains(q) == true ||
                        data.company?.toLowerCase().contains(q) == true ||
                        data.email?.toLowerCase().contains(q) == true;

                final matchesCategory = selectedCategoryFilter.isEmpty
                    ? true
                    : data.industryType
                    ?.toLowerCase()
                    .contains(selectedCategoryFilter.toLowerCase()) ==
                    true;

                return matchesSearch && matchesCategory;
              }).toList();

              return Column(
                children: [
                  Expanded(
                    child: ReminderListWidget(
                      searchQuery: searchQuery,
                      selectedCategoryFilter: selectedCategoryFilter,
                      remindersOverride: filteredLeads,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ReminderFormScreen(
                                existingLead: null,
                                onSave: (Data? formData) async {
                                  if (formData == null) return;

                                  await ref
                                      .read(leadControllerProvider.notifier)
                                      .addLead(CreadLead(data: formData));

                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content:
                                        Text("Lead added successfully!"),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          "Add Lead",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
