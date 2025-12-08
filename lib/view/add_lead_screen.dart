// import 'package:flutter/material.dart';
// import 'package:flutter_app/provider/reminder_provider.dart';
// import 'package:flutter_app/widgets/reminder_form_screen.dart';
// import 'package:flutter_app/widgets/utlis/app_spacing.dart';
// import 'package:flutter_app/widgets/utlis/custom_appbar.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import '../widgets/reminder_list.dart';
//
// class AddLeadScreen extends StatefulWidget {
//   const AddLeadScreen({super.key});
//
//   @override
//   State<AddLeadScreen> createState() => _AddLeadScreenState();
// }
//
// class _AddLeadScreenState extends State<AddLeadScreen> {
//   String searchQuery = '';
//   final timeFormat = "MMM dd, yyyy – hh:mm a";
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: CustomAppBar(
//           title: "Leads Details",
//          // showBackButton: true,
//           showFilterIcon: true,
//           onSearchChanged: (val) => setState(() => searchQuery = val),
//
//         ),
//         body: Column(
//           children: [
//             // 🗂 Reminder List (show all categories, filtered by search)
//             Expanded(
//               child: Consumer<ReminderProvider>(
//                 builder: (context, provider, _) {
//                   // Show all reminders matching searchQuery
//                   final filteredReminders = provider.reminders
//                       .where((r) =>
//                   r.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
//                       r.company.toLowerCase().contains(searchQuery.toLowerCase()) ||
//                       r.email.toLowerCase().contains(searchQuery.toLowerCase()) ||
//                       r.notes.toLowerCase().contains(searchQuery.toLowerCase()))
//                       .toList();
//
//                   return ReminderListWidget(
//                     selectedCategoryFilter: '', // empty string to show all
//                     searchQuery: searchQuery,
//                    // timeFormat: timeFormat,
//                     remindersOverride: filteredReminders, // pass filtered list
//                   );
//                 },
//               ),
//             ),
//
//             // ➕ Add Button
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () => showReminderFormDialog(context, onSave: (_) {}),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blueAccent,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: Text(
//                     "Add Lead",
//                     style: GoogleFonts.poppins(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w600,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             gapH16,
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/custom_widgets/reminder_form_screen.dart';
import '../custom_widgets/reminder_list.dart';
import '../utlis/app_spacing.dart';
import '../utlis/custom_appbar.dart';
import '../model/reminder_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddLeadScreen extends ConsumerStatefulWidget {
  const AddLeadScreen({super.key});

  @override
  ConsumerState<AddLeadScreen> createState() => _AddLeadScreenState();
}

class _AddLeadScreenState extends ConsumerState<AddLeadScreen> {
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final remindersAsync = ref.watch(reminderControllerProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: "Leads",
        showFilterIcon: true,
        center: true,
        onSearchChanged: (val) => setState(() => searchQuery = val),
      ),
      body: Column(
        children: [
          Expanded(
            child: remindersAsync.when(
              data: (reminders) {
                final filtered = reminders
                    .where((r) =>
                        r.category == "Lead" &&
                        (r.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
                            r.company.toLowerCase().contains(searchQuery.toLowerCase())))
                    .toList();

                return ReminderListWidget(
                  selectedCategoryFilter: "Lead",
                  searchQuery: searchQuery,
                  remindersOverride: filtered,
                  showStatus: false,
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(child: Text('Error: $error')),
            ),
          ),

          // Add Button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ReminderFormScreen(
                        onSave: (newLead) {
                          final id = DateTime.now().millisecondsSinceEpoch;

                          final reminder = Reminder(
                            id: id,
                            name: newLead.name,
                            designation: newLead.designation,
                            company: newLead.company,
                            phone: newLead.phone,
                            email: newLead.email,
                            location: newLead.location,
                            notes: newLead.notes,
                            date: newLead.date,
                            time: newLead.time,
                            category: "Lead",
                            industry: newLead.industry,
                            leadType: newLead.leadType,
                            business: newLead.business,
                          );

                          ref.read(reminderControllerProvider.notifier).addReminder(reminder);
                        },
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  "Add Leads",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
          gapH16,
        ],
      ),
    );
  }
}