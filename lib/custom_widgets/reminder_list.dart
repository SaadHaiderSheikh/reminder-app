// import 'package:flutter/material.dart';
// import 'package:flutter_app/model/reminder_model.dart';
// import 'package:flutter_app/widgets/reminder_detail_dialogue.dart';
// import 'package:flutter_app/widgets/reminder_form_screen.dart';
// import 'package:flutter_app/widgets/utlis/app_spacing.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:flutter_app/provider/reminder_provider.dart';
//
// class ReminderListWidget extends StatelessWidget {
//   final String selectedCategoryFilter;
//   final String searchQuery;
//   final List<Reminder>? remindersOverride; // This list comes ALREADY filtered by LeadFilterProvider
//
//   const ReminderListWidget({
//     super.key,
//     required this.selectedCategoryFilter,
//     required this.searchQuery,
//     this.remindersOverride,
//   });
//   List<Reminder> _filtered(List<Reminder> list) {
//     var filtered = list
//         .where((r) =>
//     // 1. Search Filter (Case-insensitive)
//     r.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
//         r.company.toLowerCase().contains(searchQuery.toLowerCase()) ||
//         // Assuming r.email is defined in your Reminder model
//         (r.email?.toLowerCase().contains(searchQuery.toLowerCase()) ?? false))
//         .toList();
//
//     // 2. Category Filter (Agar LeadScreen se koi category filter aata hai)
//     // 'Lead' screen par 'Lead' category filter hoga
//     if (selectedCategoryFilter.isNotEmpty && selectedCategoryFilter != 'All') {
//       filtered =
//           filtered.where((r) => r.category == selectedCategoryFilter).toList();
//     }
//
//     return filtered;
//   }
//
//   /// 🔹 Map lead status to colors dynamically
//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'hot':
//         return Colors.redAccent;
//       case 'warm':
//         return Colors.orangeAccent;
//       case 'cold':
//         return Colors.blueAccent;
//       case 'closed':
//         return Colors.grey;
//       default:
//         return Colors.green; // Default color
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<ReminderProvider>(context, listen: remindersOverride == null);
//
//     final reminders = remindersOverride ?? provider.reminders;
//
//     final filteredReminders = _filtered(reminders);
//
//     if (filteredReminders.isEmpty) {
//       return Center(
//         child: Text(
//           'No leads found matching current filters.',
//           textAlign: TextAlign.center,
//           style: GoogleFonts.poppins(color: Colors.grey[700]),
//         ),
//       );
//     }
//
//     return ListView.builder(
//       padding: const EdgeInsets.all(12),
//       itemCount: filteredReminders.length,
//       itemBuilder: (_, index) {
//         final r = filteredReminders[index];
//
//         return Card(
//           color: Colors.white,
//           margin: const EdgeInsets.symmetric(vertical: 6),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           elevation: 2,
//           child: ListTile(
//             contentPadding:
//             const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//             leading: const CircleAvatar( // Removed hardcoded AssetImage path, use const
//               radius: 25,
//               backgroundImage: AssetImage('assets/images/avatar.jpg',),
//             ),
//             title: Text(
//               r.name,
//               style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//             ),
//             subtitle: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   r.company,
//                   style: GoogleFonts.poppins(
//                     fontSize: 13,
//                     color: Colors.grey[700],
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Row(
//                   children: [
//                     // 🔹 Small colored dot for lead status
//                     Container(
//                       width: 8,
//                       height: 8,
//                       decoration: BoxDecoration(
//                         color: _getStatusColor(r.leadStatus ?? ''),
//                         shape: BoxShape.circle,
//                       ),
//                     ),
//                     const SizedBox(width: 6),
//                     Text(
//                       r.leadStatus?.isNotEmpty == true
//                           ? r.leadStatus!
//                           : 'Unknown',
//                       style: GoogleFonts.poppins(
//                         fontSize: 12,
//                         color: _getStatusColor(r.leadStatus ?? ''),
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             trailing: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // WhatsApp
//                   GestureDetector(
//                     onTap: () { /* Handle WhatsApp */ },
//                     child: Image.asset(
//                       'assets/icons/whatsapp.png',
//                       width: 20,
//                       height: 20,
//                     ),
//                   ),
//                   gapW16,
//                   // Call (Assuming it opens dialer or form)
//                   GestureDetector(
//                     onTap: () { /* Handle Call */ },
//                     child: Image.asset(
//                       'assets/icons/call.png',
//                       width: 20,
//                       height: 20,
//                     ),
//                   ),
//                   gapW16,
//                   // Edit / Form Dialog
//                   GestureDetector(
//                     onTap: () => showReminderFormDialog(
//                       context,
//                       reminder: r,
//                       // 2. IMPROVEMENT: onSave logic added to update provider
//                       onSave: (updatedReminder) {
//                         provider.updateReminder(updatedReminder);
//                       },
//                     ),
//                     child: Image.asset(
//                       'assets/icons/edit.png',
//                       width: 20,
//                       height: 20,
//                     ),
//                   ),
//                   gapW16,
//                   // Delete
//                   GestureDetector(
//                     onTap: () => provider.deleteReminder(r),
//                     child: Image.asset(
//                       'assets/icons/delet.png',
//                       width: 20,
//                       height: 20,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             onTap: () => showReminderDetailsDialog(context, r),
//           ),
//         );
//       },
//     );
//   }
// }
// // Widget _buildIcon(String asset, VoidCallback onTap) {
// //   return GestureDetector(
// //     behavior: HitTestBehavior.opaque,
// //     onTap: onTap,
// //     child: SizedBox(
// //       width: 36,
// //       height: 36,
// //       child: Center(
// //         child: Image.asset(asset, width: 28, height: 28),
// //       ),
// //     ),
// //   );
// // }

import '../export.dart';

class ReminderListWidget extends ConsumerWidget {
  final String selectedCategoryFilter;
  final String searchQuery;
  final List<Reminder>? remindersOverride;
  final bool showStatus;

  const ReminderListWidget({
    super.key,
    required this.selectedCategoryFilter,
    required this.searchQuery,
    this.remindersOverride,
    this.showStatus = false,
  });

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'hot':
        return Colors.redAccent;
      case 'warm':
        return Colors.orangeAccent;
      case 'cold':
        return Colors.blueAccent;
      case 'closed':
        return Colors.grey;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final remindersAsync = ref.watch(reminderControllerProvider);

    return remindersAsync.when(
      data: (allReminders) {
        final reminders = remindersOverride ?? allReminders;

        if (reminders.isEmpty) {
          return Center(
            child: Text(
              'No leads found.',
              style: GoogleFonts.poppins(color: Colors.grey[700]),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: reminders.length,
          itemBuilder: (_, index) {
            final r = reminders[index];

            return Card(
              color: Colors.white,
              margin: const EdgeInsets.symmetric(vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                leading: const CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage('assets/images/avatar.jpg'),
                ),
                title: Text(
                  r.name,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r.company,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 4),
                    // STATUS ONLY IF showStatus = true
                    if (showStatus && r.leadStatus.trim().isNotEmpty)
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _getStatusColor(r.leadStatus),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            r.leadStatus,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: _getStatusColor(r.leadStatus),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),

                trailing: GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                      ),
                      builder: (_) {
                        return Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _bottomSheetButton(
                                iconWidget: Image.asset(
                                  'assets/icons/whatsapp.png',
                                  width: 27,
                                  height: 27,
                                ),
                                label: "WhatsApp",
                                onTap: () {
                                  Navigator.pop(context);
                                },
                              ),

                              _bottomSheetButton(
                                iconWidget: Image.asset(
                                  'assets/icons/call.png',
                                  width: 27,
                                  height: 27,
                                ),
                                label: "Call",
                                onTap: () {
                                  Navigator.pop(context);
                                },
                              ),

                              _bottomSheetButton(
                                iconWidget: Image.asset(
                                  'assets/icons/edit.png',
                                  width: 22,
                                  height: 22,
                                ),
                                label: "Edit",
                                onTap: () {
                                  Navigator.pop(context);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ReminderFormScreen(
                                        reminder: r,
                                        onSave: (updated) {
                                          final updatedReminder = Reminder(
                                            id: r.id,
                                            name: updated.name,
                                            designation: updated.designation,
                                            company: updated.company,
                                            phone: updated.phone,
                                            email: updated.email,
                                            location: updated.location,
                                            notes: updated.notes,
                                            date: updated.date,
                                            time: updated.time,
                                            category: r.category,
                                            industry: updated.industry,
                                            leadType: updated.leadType,
                                            business: updated.business,
                                          );

                                          ref
                                              .read(
                                                reminderControllerProvider
                                                    .notifier,
                                              )
                                              .updateReminder(updatedReminder);
                                        },
                                      ),
                                    ),
                                  );
                                },
                              ),

                              _bottomSheetButton(
                                iconWidget: Image.asset(
                                  'assets/icons/delet.png',
                                  width: 22,
                                  height: 22,
                                ),
                                label: "Delete",
                                onTap: () {
                                  Navigator.pop(context);
                                  ref
                                      .read(reminderControllerProvider.notifier)
                                      .deleteReminder(r);
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                  child: const Icon(Icons.more_vert),
                ),

                // trailing: Row(
                //   mainAxisSize: MainAxisSize.min,
                //   children: [
                //     GestureDetector(
                //       onTap: () {},
                //       behavior: HitTestBehavior.translucent,
                //       child: Image.asset(
                //         'assets/icons/whatsapp.png',
                //         width: 29,
                //         height: 27,
                //         fit: BoxFit.contain,
                //       ),
                //     ),
                //     gapW10,
                //     GestureDetector(
                //       onTap: () {},
                //       behavior: HitTestBehavior.translucent,
                //       child: Image.asset(
                //         'assets/icons/call.png',
                //         width: 29,
                //         height: 27,
                //         fit: BoxFit.contain,
                //       ),
                //     ),
                //     gapW10,
                //     GestureDetector(
                //       onTap: () {
                //         Navigator.push(
                //           context,
                //           MaterialPageRoute(
                //             builder: (_) => ReminderFormScreen(
                //               reminder: r,
                //               onSave: (updated) {
                //                 final updatedReminder = Reminder(
                //                   id: r.id,
                //                   name: updated.name,
                //                   designation: updated.designation,
                //                   company: updated.company,
                //                   phone: updated.phone,
                //                   email: updated.email,
                //                   location: updated.location,
                //                   notes: updated.notes,
                //                   date: updated.date,
                //                   time: updated.time,
                //                   category: r.category,
                //                   industry: updated.industry,
                //                   leadType: updated.leadType,
                //                   business: updated.business,
                //                 );

                //                 ref
                //                     .read(reminderControllerProvider.notifier)
                //                     .updateReminder(updatedReminder);
                //               },
                //             ),
                //           ),
                //         );
                //       },
                //       behavior: HitTestBehavior.translucent,
                //       child: Image.asset(
                //         'assets/icons/edit.png',
                //         width: 20,
                //         height: 20,
                //         fit: BoxFit.contain,
                //       ),
                //     ),
                //     gapW10,
                //     GestureDetector(
                //       onTap: () => ref
                //           .read(reminderControllerProvider.notifier)
                //           .deleteReminder(r),
                //       behavior: HitTestBehavior.translucent,
                //       child: Image.asset(
                //         'assets/icons/delet.png',
                //         width: 20,
                //         height: 20,
                //         fit: BoxFit.contain,
                //       ),
                //     ),

                //   ],
                // ),
                onTap: () => showReminderDetailsDialog(context, r),
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
    );
  }

  Widget _bottomSheetButton({
    required Widget iconWidget,
    required String label,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: SizedBox(width: 30, height: 30, child: iconWidget),
      title: Text(
        label,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
    );
  }
}

// Dialog function (unchanged)
void showReminderDetailsDialog(BuildContext context, Reminder reminder) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(reminder.name),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Company: ${reminder.company}'),
          Text('Phone: ${reminder.phone}'),
          Text('Email: ${reminder.email}'),
          Text('Category: ${reminder.category}'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    ),
  );
}
