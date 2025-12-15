import 'package:flutter_app/custom_widgets/category_enums/category_enum_modal.dart';

import '../export.dart';

// Import enum models

class ReminderListWidget extends ConsumerWidget {
  final String selectedCategoryFilter;
  final String searchQuery;
  final List<Reminder>? remindersOverride;
  final bool showStatus;

  final List<LeadReminderModel>? enumRemindersOverride;

  const ReminderListWidget({
    super.key,
    required this.selectedCategoryFilter,
    required this.searchQuery,
    this.remindersOverride,
    this.enumRemindersOverride, // Optional enum data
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
        return Colors.green;
      case 'dead':
        return Colors.grey;
      default:
        return Colors.green;
    }
  }

  // Convert enum ID to status string
  String _getLeadStatusFromEnum(int? leadEnumID) {
    switch (leadEnumID) {
      case 1:
        return 'Hot';
      case 2:
        return 'Warm';
      case 3:
        return 'Cold';
      case 4:
        return 'Follow Up';
      case 5:
        return 'Closed';
      case 6:
        return 'Dead';
      default:
        return 'Unknown';
    }
  }

  // Convert DateTime to TimeOfDay
  TimeOfDay _convertDateTimeToTimeOfDay(DateTime dateTime) {
    return TimeOfDay(hour: dateTime.hour, minute: dateTime.minute);
  }

  // Convert LeadReminderModel to Reminder (for compatibility)
  Reminder _convertToReminder(LeadReminderModel enumReminder) {
    // Format date properly - direct DateTime use karo
    final dateTime = enumReminder.reminderDateTime;
    final timeOfDay = _convertDateTimeToTimeOfDay(dateTime);

    return Reminder(
      id: enumReminder.leadReminderId, // ✅ String me convert
      name: enumReminder.individualName,
      designation: enumReminder.designation,
      company: enumReminder.company,
      phone: enumReminder.phoneNumber,
      email: enumReminder.email,
      location: enumReminder.locationAddress,
      notes: enumReminder.notes,
      date: dateTime, // ✅ DateTime direct use karo
      time: timeOfDay, // ✅ TimeOfDay me convert kiya
      category: _getLeadStatusFromEnum(enumReminder.leadEnumID),
      industry: enumReminder.industryType,
      leadType: _getLeadStatusFromEnum(enumReminder.leadEnumID),
      business: enumReminder.businessName,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Check if we have enum data
    final hasEnumData =
        enumRemindersOverride != null && enumRemindersOverride!.isNotEmpty;

    if (hasEnumData) {
      // Handle enum API data
      final reminders = enumRemindersOverride!.map(_convertToReminder).toList();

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
          // Get original enum model for extra info
          final originalEnum = enumRemindersOverride![index];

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
                  // STATUS show karo (always show for enum data)
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _getStatusColor(r.leadType),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        r.leadType,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: _getStatusColor(r.leadType),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      // Business name show karo
                      if (originalEnum.businessName.isNotEmpty) ...[
                        const SizedBox(width: 10),
                        Text(
                          '• ${originalEnum.businessName}',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ],
                  ),
                  // Industry show karo
                  if (originalEnum.industryType.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      'Industry: ${originalEnum.industryType}',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                  // ignore: unnecessary_null_comparison
                  if (originalEnum.reminderDateTime != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      'Reminder: ${_formatDateTime(originalEnum.reminderDateTime)}',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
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
                                // WhatsApp logic for enum data
                                // TODO: Implement WhatsApp functionality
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
                                // Call logic for enum data
                                // TODO: Implement call functionality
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
                                // Edit enum reminder
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ReminderFormScreen(
                                      reminder: r,
                                      onSave: (updated) {
                                        // Since this is from API, you might not want to edit
                                        // or you need to call update API
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Update functionality for API data coming soon',
                                            ),
                                          ),
                                        );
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
                                // Delete confirmation for enum data
                                _showDeleteDialog(context, originalEnum, ref);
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

              onTap: () => showReminderDetailsDialog(context, r, originalEnum),
            ),
          );
        },
      );
    }

    // Original logic for regular reminders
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

  // DateTime ko readable format me convert karne ke liye
  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} ${dateTime.hour}:${dateTime.minute}';
  }

  // Enum data ke liye delete dialog
  void _showDeleteDialog(
    BuildContext context,
    LeadReminderModel reminder,
    WidgetRef ref,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Lead'),
        content: const Text('Are you sure you want to delete this lead?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // TODO: Implement delete API call for enum data
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Delete API call for enum data coming soon'),
                ),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // Enhanced dialog for enum data
  void showReminderDetailsDialog(
    BuildContext context,
    Reminder reminder, [
    LeadReminderModel? enumReminder,
  ]) {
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
            if (enumReminder != null) ...[
              Text('Business: ${enumReminder.businessName}'),
              Text('Industry: ${enumReminder.industryType}'),
              Text('Designation: ${enumReminder.designation}'),
              Text('Address: ${enumReminder.locationAddress}'),
              Text(
                'Reminder: ${_formatDateTime(enumReminder.reminderDateTime)}',
              ),
            ],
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

// class ReminderListWidget extends ConsumerWidget {
//   final String selectedCategoryFilter;
//   final String searchQuery;
//   final List<Reminder>? remindersOverride;
//   final bool showStatus;

//   const ReminderListWidget({
//     super.key,
//     required this.selectedCategoryFilter,
//     required this.searchQuery,
//     this.remindersOverride,
//     this.showStatus = false,
//   });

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
//         return Colors.green;
//     }
//   }

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final remindersAsync = ref.watch(reminderControllerProvider);

//     return remindersAsync.when(
//       data: (allReminders) {
//         final reminders = remindersOverride ?? allReminders;

//         if (reminders.isEmpty) {
//           return Center(
//             child: Text(
//               'No leads found.',
//               style: GoogleFonts.poppins(color: Colors.grey[700]),
//             ),
//           );
//         }

//         return ListView.builder(
//           padding: const EdgeInsets.all(12),
//           itemCount: reminders.length,
//           itemBuilder: (_, index) {
//             final r = reminders[index];

//             return Card(
//               color: Colors.white,
//               margin: const EdgeInsets.symmetric(vertical: 6),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               elevation: 2,
//               child: ListTile(
//                 contentPadding: const EdgeInsets.symmetric(
//                   horizontal: 12,
//                   vertical: 8,
//                 ),
//                 leading: const CircleAvatar(
//                   radius: 25,
//                   backgroundImage: AssetImage('assets/images/avatar.jpg'),
//                 ),
//                 title: Text(
//                   r.name,
//                   style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//                 ),
//                 subtitle: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       r.company,
//                       style: GoogleFonts.poppins(
//                         fontSize: 13,
//                         color: Colors.grey[700],
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     // STATUS ONLY IF showStatus = true
//                     if (showStatus && r.leadStatus.trim().isNotEmpty)
//                       Row(
//                         children: [
//                           Container(
//                             width: 8,
//                             height: 8,
//                             decoration: BoxDecoration(
//                               color: _getStatusColor(r.leadStatus),
//                               shape: BoxShape.circle,
//                             ),
//                           ),
//                           const SizedBox(width: 6),
//                           Text(
//                             r.leadStatus,
//                             style: GoogleFonts.poppins(
//                               fontSize: 12,
//                               color: _getStatusColor(r.leadStatus),
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ],
//                       ),
//                   ],
//                 ),

//                 trailing: GestureDetector(
//                   onTap: () {
//                     showModalBottomSheet(
//                       context: context,
//                       shape: const RoundedRectangleBorder(
//                         borderRadius: BorderRadius.vertical(
//                           top: Radius.circular(16),
//                         ),
//                       ),
//                       builder: (_) {
//                         return Padding(
//                           padding: const EdgeInsets.all(16),
//                           child: Column(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               _bottomSheetButton(
//                                 iconWidget: Image.asset(
//                                   'assets/icons/whatsapp.png',
//                                   width: 27,
//                                   height: 27,
//                                 ),
//                                 label: "WhatsApp",
//                                 onTap: () {
//                                   Navigator.pop(context);
//                                 },
//                               ),

//                               _bottomSheetButton(
//                                 iconWidget: Image.asset(
//                                   'assets/icons/call.png',
//                                   width: 27,
//                                   height: 27,
//                                 ),
//                                 label: "Call",
//                                 onTap: () {
//                                   Navigator.pop(context);
//                                 },
//                               ),

//                               _bottomSheetButton(
//                                 iconWidget: Image.asset(
//                                   'assets/icons/edit.png',
//                                   width: 22,
//                                   height: 22,
//                                 ),
//                                 label: "Edit",
//                                 onTap: () {
//                                   Navigator.pop(context);
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (_) => ReminderFormScreen(
//                                         reminder: r,
//                                         onSave: (updated) {
//                                           final updatedReminder = Reminder(
//                                             id: r.id,
//                                             name: updated.name,
//                                             designation: updated.designation,
//                                             company: updated.company,
//                                             phone: updated.phone,
//                                             email: updated.email,
//                                             location: updated.location,
//                                             notes: updated.notes,
//                                             date: updated.date,
//                                             time: updated.time,
//                                             category: r.category,
//                                             industry: updated.industry,
//                                             leadType: updated.leadType,
//                                             business: updated.business,
//                                           );

//                                           ref
//                                               .read(
//                                                 reminderControllerProvider
//                                                     .notifier,
//                                               )
//                                               .updateReminder(updatedReminder);
//                                         },
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               ),

//                               _bottomSheetButton(
//                                 iconWidget: Image.asset(
//                                   'assets/icons/delet.png',
//                                   width: 22,
//                                   height: 22,
//                                 ),
//                                 label: "Delete",
//                                 onTap: () {
//                                   Navigator.pop(context);
//                                   ref
//                                       .read(reminderControllerProvider.notifier)
//                                       .deleteReminder(r);
//                                 },
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                     );
//                   },
//                   child: const Icon(Icons.more_vert),
//                 ),

//                 onTap: () => showReminderDetailsDialog(context, r),
//               ),
//             );
//           },
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stack) => Center(child: Text('Error: $error')),
//     );
//   }

//   Widget _bottomSheetButton({
//     required Widget iconWidget,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: SizedBox(width: 30, height: 30, child: iconWidget),
//       title: Text(
//         label,
//         style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
//       ),
//       onTap: onTap,
//     );
//   }
// }

// // Dialog function (unchanged)
// void showReminderDetailsDialog(BuildContext context, Reminder reminder) {
//   showDialog(
//     context: context,
//     builder: (context) => AlertDialog(
//       title: Text(reminder.name),
//       content: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text('Company: ${reminder.company}'),
//           Text('Phone: ${reminder.phone}'),
//           Text('Email: ${reminder.email}'),
//           Text('Category: ${reminder.category}'),
//         ],
//       ),
//       actions: [
//         TextButton(
//           onPressed: () => Navigator.pop(context),
//           child: const Text('Close'),
//         ),
//       ],
//     ),
//   );
// }
