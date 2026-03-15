// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:google_fonts/google_fonts.dart';
// // import '../view/add Lead/lead_controller.dart';
// // import '../view/add Lead/model/create_lead.dart';
// // import '../custom_widgets/reminder_form_screen.dart';
// //
// // class ReminderListWidget extends ConsumerWidget {
// //   final String searchQuery;
// //   final String selectedCategoryFilter;
// //   final List<CreadLead>? remindersOverride;
// //   final List<CreadLead>? enumRemindersOverride;
// //
// //   const ReminderListWidget({
// //     super.key,
// //     this.searchQuery = '',
// //     this.selectedCategoryFilter = '',
// //     this.remindersOverride,
// //     this.enumRemindersOverride,
// //   });
// //
// //   // Convert enum ID to status string
// //   String _getLeadStatusFromEnum(int? leadEnumID) {
// //     switch (leadEnumID) {
// //       case 1:
// //         return 'Cold';
// //       case 2:
// //         return 'Warm';
// //       case 3:
// //         return 'Hot';
// //       case 4:
// //         return 'Follow Up';
// //       case 5:
// //         return 'Closed';
// //       case 6:
// //         return 'Dead';
// //       default:
// //         return 'Unknown';
// //     }
// //   }
// //
// //   Color _getStatusColor(String status) {
// //     switch (status.toLowerCase()) {
// //       case 'hot':
// //         return Colors.redAccent;
// //       case 'warm':
// //         return Colors.orangeAccent;
// //       case 'cold':
// //         return Colors.blueAccent;
// //       case 'follow up':
// //         return Colors.purpleAccent;
// //       case 'closed':
// //         return Colors.green;
// //       case 'dead':
// //         return Colors.grey;
// //       default:
// //         return Colors.black;
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     // Use overrides if provided, else default to provider
// //     final leadsAsync = remindersOverride != null
// //         ? AsyncValue.data(remindersOverride!)
// //         : ref.watch(leadControllerProvider);
// //
// //     return leadsAsync.when(
// //       data: (leads) {
// //         final filteredLeads = leads
// //             .where((lead) {
// //           final nameMatch = lead.data?.individualName
// //               ?.toLowerCase()
// //               .contains(searchQuery.toLowerCase()) ??
// //               false;
// //           final categoryMatch = selectedCategoryFilter.isEmpty
// //               ? true
// //               : (lead.data?.industryType
// //               ?.toLowerCase()
// //               .contains(selectedCategoryFilter.toLowerCase()) ??
// //               false);
// //           return nameMatch && categoryMatch;
// //         })
// //             .toList();
// //
// //         if (filteredLeads.isEmpty) {
// //           return Center(
// //             child: Text(
// //               'No leads found.',
// //               style: GoogleFonts.poppins(color: Colors.grey[700]),
// //             ),
// //           );
// //         }
// //
// //         return ListView.builder(
// //           padding: const EdgeInsets.all(12),
// //           itemCount: filteredLeads.length,
// //           itemBuilder: (_, index) {
// //             final lead = filteredLeads[index].data!;
// //             final status = _getLeadStatusFromEnum(lead.leadEnumID);
// //
// //             return Card(
// //               color: Colors.white,
// //               margin: const EdgeInsets.symmetric(vertical: 6),
// //               shape: RoundedRectangleBorder(
// //                 borderRadius: BorderRadius.circular(12),
// //               ),
// //               elevation: 2,
// //               child: ListTile(
// //                 contentPadding:
// //                 const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// //                 leading: const CircleAvatar(
// //                   radius: 25,
// //                   backgroundImage: AssetImage('assets/images/avatar.jpg'),
// //                 ),
// //                 title: Text(
// //                   lead.individualName ?? '',
// //                   style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
// //                 ),
// //                 subtitle: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     if (lead.company != null)
// //                       Text(
// //                         lead.company!,
// //                         style: GoogleFonts.poppins(
// //                             fontSize: 13, color: Colors.grey[700]),
// //                       ),
// //                     const SizedBox(height: 4),
// //                     Row(
// //                       children: [
// //                         Container(
// //                           width: 8,
// //                           height: 8,
// //                           decoration: BoxDecoration(
// //                             color: _getStatusColor(status),
// //                             shape: BoxShape.circle,
// //                           ),
// //                         ),
// //                         const SizedBox(width: 6),
// //                         Text(
// //                           status,
// //                           style: GoogleFonts.poppins(
// //                             fontSize: 12,
// //                             color: _getStatusColor(status),
// //                             fontWeight: FontWeight.w500,
// //                           ),
// //                         ),
// //                         if (lead.businessName?.isNotEmpty ?? false) ...[
// //                           const SizedBox(width: 10),
// //                           Text(
// //                             '• ${lead.businessName}',
// //                             style: GoogleFonts.poppins(
// //                               fontSize: 11,
// //                               color: Colors.grey[600],
// //                             ),
// //                           ),
// //                         ],
// //                       ],
// //                     ),
// //                     if (lead.industryType?.isNotEmpty ?? false) ...[
// //                       const SizedBox(height: 2),
// //                       Text(
// //                         'Industry: ${lead.industryType}',
// //                         style: GoogleFonts.poppins(
// //                           fontSize: 11,
// //                           color: Colors.grey[600],
// //                         ),
// //                       ),
// //                     ],
// //                   ],
// //                 ),
// //                 trailing: GestureDetector(
// //                   onTap: () => _showBottomSheet(context, ref, lead),
// //                   child: const Icon(Icons.more_vert),
// //                 ),
// //                 onTap: () => _showLeadDetailsDialog(context, lead),
// //               ),
// //             );
// //           },
// //         );
// //       },
// //       loading: () => const Center(child: CircularProgressIndicator()),
// //       error: (error, _) => Center(child: Text('Error: $error')),
// //     );
// //   }
// //
// //   void _showBottomSheet(BuildContext context, WidgetRef ref, Data lead) {
// //     showModalBottomSheet(
// //       context: context,
// //       shape: const RoundedRectangleBorder(
// //         borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
// //       ),
// //       builder: (_) {
// //         return Padding(
// //           padding: const EdgeInsets.all(16),
// //           child: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               _bottomSheetButton(
// //                 iconWidget: Image.asset('assets/icons/whatsapp.png', width: 27, height: 27),
// //                 label: "WhatsApp",
// //                 onTap: () => Navigator.pop(context),
// //               ),
// //               _bottomSheetButton(
// //                 iconWidget: Image.asset('assets/icons/call.png', width: 27, height: 27),
// //                 label: "Call",
// //                 onTap: () => Navigator.pop(context),
// //               ),
// //               _bottomSheetButton(
// //                 iconWidget: Image.asset('assets/icons/edit.png', width: 22, height: 22),
// //                 label: "Edit",
// //                 onTap: () {
// //                   Navigator.pop(context);
// //                   Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                       builder: (_) => ReminderFormScreen(
// //                         existingLead: CreadLead(data: lead),
// //                         onSave: (updated) =>
// //                             ref.read(leadControllerProvider.notifier).updateLead(
// //                               CreadLead(data: updated),
// //                             ),
// //                       ),
// //                     ),
// //                   );
// //                 },
// //               ),
// //               _bottomSheetButton(
// //                 iconWidget: Image.asset('assets/icons/delet.png', width: 22, height: 22),
// //                 label: "Delete",
// //                 onTap: () {
// //                   Navigator.pop(context);
// //                   if (lead.leadReminderId != null) {
// //                     ref.read(leadControllerProvider.notifier).deleteLead(lead.leadReminderId!);
// //                   }
// //                 },
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }
// //
// //   void _showLeadDetailsDialog(BuildContext context, Data lead) {
// //     showDialog(
// //       context: context,
// //       builder: (_) => AlertDialog(
// //         title: Text(lead.individualName ?? ''),
// //         content: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             if (lead.company != null) Text('Company: ${lead.company}'),
// //             if (lead.phoneNumber != null) Text('Phone: ${lead.phoneNumber}'),
// //             if (lead.email != null) Text('Email: ${lead.email}'),
// //             if (lead.businessName != null) Text('Business: ${lead.businessName}'),
// //             if (lead.industryType != null) Text('Industry: ${lead.industryType}'),
// //             if (lead.designation != null) Text('Designation: ${lead.designation}'),
// //             if (lead.locationAddress != null) Text('Address: ${lead.locationAddress}'),
// //             Text('Status: ${_getLeadStatusFromEnum(lead.leadEnumID)}'),
// //           ],
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () => Navigator.pop(context),
// //             child: const Text('Close'),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _bottomSheetButton({
// //     required Widget iconWidget,
// //     required String label,
// //     required VoidCallback onTap,
// //   }) {
// //     return ListTile(
// //       leading: SizedBox(width: 30, height: 30, child: iconWidget),
// //       title: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
// //       onTap: onTap,
// //     );
// //   }
// // }
// // import '../export.dart';
// // import '../view/add Lead/lead_controller.dart';
// // import '../view/add Lead/model/create_lead.dart';
// //
// // class ReminderListWidget extends ConsumerStatefulWidget {
// //   final String searchQuery;
// //   final String selectedCategoryFilter;
// //   final List<CreadLead>? remindersOverride;
// //
// //   const ReminderListWidget({
// //     super.key,
// //     this.searchQuery = '',
// //     this.selectedCategoryFilter = '',
// //     this.remindersOverride,
// //   });
// //
// //   @override
// //   ConsumerState<ReminderListWidget> createState() => _ReminderListWidgetState();
// // }
// //
// // class _ReminderListWidgetState extends ConsumerState<ReminderListWidget> {
// //   bool isLoadingAction = false;
// //
// //   String _getLeadStatusFromEnum(int? leadEnumID) {
// //     switch (leadEnumID) {
// //       case 1:
// //         return 'Cold';
// //       case 2:
// //         return 'Warm';
// //       case 3:
// //         return 'Hot';
// //       case 4:
// //         return 'Follow Up';
// //       case 5:
// //         return 'Closed';
// //       case 6:
// //         return 'Dead';
// //       default:
// //         return 'Unknown';
// //     }
// //   }
// //
// //   Color _getStatusColor(String status) {
// //     switch (status.toLowerCase()) {
// //       case 'hot':
// //         return Colors.redAccent;
// //       case 'warm':
// //         return Colors.orangeAccent;
// //       case 'cold':
// //         return Colors.blueAccent;
// //       case 'follow up':
// //         return Colors.purpleAccent;
// //       case 'closed':
// //         return Colors.green;
// //       case 'dead':
// //         return Colors.grey;
// //       default:
// //         return Colors.black;
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final leadsAsync = widget.remindersOverride != null
// //         ? AsyncValue.data(widget.remindersOverride!)
// //         : ref.watch(leadControllerProvider);
// //
// //     return Stack(
// //       children: [
// //         leadsAsync.when(
// //           data: (leads) {
// //             // Deduplicate
// //             final uniqueLeads = <int?, CreadLead>{};
// //             for (var lead in leads) {
// //               final id = lead.data?.leadReminderId;
// //               if (id != null) uniqueLeads[id] = lead;
// //             }
// //             final filteredLeads = uniqueLeads.values.where((lead) {
// //               final data = lead.data!;
// //               final matchesSearch = data.individualName!
// //                   .toLowerCase()
// //                   .contains(widget.searchQuery.toLowerCase()) ||
// //                   (data.company?.toLowerCase().contains(widget.searchQuery.toLowerCase()) ?? false) ||
// //                   (data.email?.toLowerCase().contains(widget.searchQuery.toLowerCase()) ?? false);
// //
// //               final matchesCategory = widget.selectedCategoryFilter.isEmpty
// //                   ? true
// //                   : (data.industryType
// //                   ?.toLowerCase()
// //                   .contains(widget.selectedCategoryFilter.toLowerCase()) ??
// //                   false);
// //
// //               return matchesSearch && matchesCategory;
// //             }).toList();
// //
// //             if (filteredLeads.isEmpty) {
// //               return Center(
// //                 child: Text(
// //                   'No leads found.',
// //                   style: GoogleFonts.poppins(color: Colors.grey[700]),
// //                 ),
// //               );
// //             }
// //
// //             return ListView.builder(
// //               padding: const EdgeInsets.all(12),
// //               itemCount: filteredLeads.length,
// //               itemBuilder: (_, index) {
// //                 final lead = filteredLeads[index].data!;
// //                 final status = _getLeadStatusFromEnum(lead.leadEnumID);
// //
// //                 return Card(
// //                   color: Colors.white,
// //                   margin: const EdgeInsets.symmetric(vertical: 6),
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(12),
// //                   ),
// //                   elevation: 2,
// //                   child: ListTile(
// //                     contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
// //                     leading: const CircleAvatar(
// //                       radius: 25,
// //                       backgroundImage: AssetImage('assets/images/avatar.jpg'),
// //                     ),
// //                     title: Text(
// //                       lead.individualName ?? '',
// //                       style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
// //                     ),
// //                     subtitle: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         if (lead.company != null)
// //                           Text(
// //                             lead.company!,
// //                             style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[700]),
// //                           ),
// //                         const SizedBox(height: 4),
// //                         Row(
// //                           children: [
// //                             Container(
// //                               width: 8,
// //                               height: 8,
// //                               decoration: BoxDecoration(
// //                                 color: _getStatusColor(status),
// //                                 shape: BoxShape.circle,
// //                               ),
// //                             ),
// //                             const SizedBox(width: 6),
// //                             Text(
// //                               status,
// //                               style: GoogleFonts.poppins(
// //                                 fontSize: 12,
// //                                 color: _getStatusColor(status),
// //                                 fontWeight: FontWeight.w500,
// //                               ),
// //                             ),
// //                             if (lead.businessName?.isNotEmpty ?? false) ...[
// //                               const SizedBox(width: 10),
// //                               Text(
// //                                 '• ${lead.businessName}',
// //                                 style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey[600]),
// //                               ),
// //                             ],
// //                           ],
// //                         ),
// //                         if (lead.industryType?.isNotEmpty ?? false) ...[
// //                           const SizedBox(height: 2),
// //                           Text(
// //                             'Industry: ${lead.industryType}',
// //                             style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey[600]),
// //                           ),
// //                         ],
// //                       ],
// //                     ),
// //                     trailing: GestureDetector(
// //                       onTap: () => _showBottomSheet(context, ref, lead),
// //                       child: const Icon(Icons.more_vert),
// //                     ),
// //                     onTap: () => _showLeadDetailsDialog(context, lead),
// //                   ),
// //                 );
// //               },
// //             );
// //           },
// //           loading: () => const Center(child: CircularProgressIndicator()),
// //           error: (error, _) => Center(child: Text('Error: $error')),
// //         ),
// //         if (isLoadingAction)
// //           Container(
// //             color: Colors.black.withOpacity(0.3),
// //             child: const Center(
// //               child: CircularProgressIndicator(),
// //             ),
// //           ),
// //       ],
// //     );
// //   }
// //
// //   void _showBottomSheet(BuildContext context, WidgetRef ref, Data lead) {
// //     showModalBottomSheet(
// //       context: context,
// //       shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
// //       builder: (_) {
// //         return Padding(
// //           padding: const EdgeInsets.all(16),
// //           child: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               _bottomSheetButton(
// //                 iconWidget: Image.asset('assets/icons/whatsapp.png', width: 27, height: 27),
// //                 label: "WhatsApp",
// //                 onTap: () => Navigator.pop(context),
// //               ),
// //               _bottomSheetButton(
// //                 iconWidget: Image.asset('assets/icons/call.png', width: 27, height: 27),
// //                 label: "Call",
// //                 onTap: () => Navigator.pop(context),
// //               ),
// //               _bottomSheetButton(
// //                 iconWidget: Image.asset('assets/icons/edit.png', width: 22, height: 22),
// //                 label: "Edit",
// //                 onTap: () async {
// //                   Navigator.pop(context);
// //                   final updated = await Navigator.push<Data?>(
// //                     context,
// //                     MaterialPageRoute(
// //                       builder: (_) => ReminderFormScreen(
// //                         existingLead: CreadLead(data: lead),
// //                         onSave: (_) {},
// //                       ),
// //                     ),
// //                   );
// //                   if (updated != null) {
// //                     setState(() => isLoadingAction = true);
// //                     await ref.read(leadControllerProvider.notifier).updateLead(CreadLead(data: updated));
// //                     setState(() => isLoadingAction = false);
// //                   }
// //                 },
// //               ),
// //               _bottomSheetButton(
// //                 iconWidget: Image.asset('assets/icons/delet.png', width: 22, height: 22),
// //                 label: "Delete",
// //                 onTap: () async {
// //                   Navigator.pop(context);
// //                   if (lead.leadReminderId != null) {
// //                     setState(() => isLoadingAction = true);
// //                     await ref.read(leadControllerProvider.notifier).deleteLead(lead.leadReminderId!);
// //                     setState(() => isLoadingAction = false);
// //                   }
// //                 },
// //               ),
// //             ],
// //           ),
// //         );
// //       },
// //     );
// //   }
// //
// //   void _showLeadDetailsDialog(BuildContext context, Data lead) {
// //     showDialog(
// //       context: context,
// //       builder: (_) => AlertDialog(
// //         title: Text(lead.individualName ?? ''),
// //         content: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             if (lead.company != null) Text('Company: ${lead.company}'),
// //             if (lead.phoneNumber != null) Text('Phone: ${lead.phoneNumber}'),
// //             if (lead.email != null) Text('Email: ${lead.email}'),
// //             if (lead.businessName != null) Text('Business: ${lead.businessName}'),
// //             if (lead.industryType != null) Text('Industry: ${lead.industryType}'),
// //             if (lead.designation != null) Text('Designation: ${lead.designation}'),
// //             if (lead.locationAddress != null) Text('Address: ${lead.locationAddress}'),
// //             Text('Status: ${_getLeadStatusFromEnum(lead.leadEnumID)}'),
// //           ],
// //         ),
// //         actions: [
// //           TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
// //         ],
// //       ),
// //     );
// //   }
// //
// //   Widget _bottomSheetButton({
// //     required Widget iconWidget,
// //     required String label,
// //     required VoidCallback onTap,
// //   }) {
// //     return ListTile(
// //       leading: SizedBox(width: 30, height: 30, child: iconWidget),
// //       title: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
// //       onTap: onTap,
// //     );
// //   }
// // }
// import '../export.dart';
// import '../view/add Lead/lead_controller.dart';
// import '../view/add Lead/model/create_lead.dart';
//
// class ReminderListWidget extends ConsumerStatefulWidget {
//   final String searchQuery;
//   final String selectedCategoryFilter;
//   final List<CreadLead>? remindersOverride;
//
//   const ReminderListWidget({
//     super.key,
//     this.searchQuery = '',
//     this.selectedCategoryFilter = '',
//     this.remindersOverride,
//   });
//
//   @override
//   ConsumerState<ReminderListWidget> createState() => _ReminderListWidgetState();
// }
//
// class _ReminderListWidgetState extends ConsumerState<ReminderListWidget> {
//   bool isLoadingAction = false;
//
//   String _getLeadStatusFromEnum(int? leadEnumID) {
//     switch (leadEnumID) {
//       case 1:
//         return 'Cold';
//       case 2:
//         return 'Warm';
//       case 3:
//         return 'Hot';
//       case 4:
//         return 'Follow Up';
//       case 5:
//         return 'Closed';
//       case 6:
//         return 'Dead';
//       default:
//         return 'Unknown';
//     }
//   }
//
//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'hot':
//         return Colors.redAccent;
//       case 'warm':
//         return Colors.orangeAccent;
//       case 'cold':
//         return Colors.blueAccent;
//       case 'follow up':
//         return Colors.purpleAccent;
//       case 'closed':
//         return Colors.green;
//       case 'dead':
//         return Colors.grey;
//       default:
//         return Colors.black;
//     }
//   }
//
//   Future<void> _refreshLeads() async {
//     await ref.read(leadControllerProvider.notifier).fetchLeads();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final leadsAsync = widget.remindersOverride != null
//         ? AsyncValue.data(widget.remindersOverride!)
//         : ref.watch(leadControllerProvider);
//
//     return Stack(
//       children: [
//         leadsAsync.when(
//           data: (leads) {
//             final uniqueLeads = <int?, CreadLead>{};
//             for (var lead in leads) {
//               final id = lead.data?.leadReminderId;
//               if (id != null) uniqueLeads[id] = lead;
//             }
//
//             final filteredLeads = uniqueLeads.values.where((lead) {
//               final data = lead.data!;
//               final matchesSearch = data.individualName!
//                   .toLowerCase()
//                   .contains(widget.searchQuery.toLowerCase()) ||
//                   (data.company
//                       ?.toLowerCase()
//                       .contains(widget.searchQuery.toLowerCase()) ??
//                       false) ||
//                   (data.email
//                       ?.toLowerCase()
//                       .contains(widget.searchQuery.toLowerCase()) ??
//                       false);
//
//               final matchesCategory = widget.selectedCategoryFilter.isEmpty
//                   ? true
//                   : (data.industryType
//                   ?.toLowerCase()
//                   .contains(widget.selectedCategoryFilter.toLowerCase()) ??
//                   false);
//
//               return matchesSearch && matchesCategory;
//             }).toList();
//
//             if (filteredLeads.isEmpty) {
//               return Center(
//                 child: Text(
//                   'No leads found.',
//                   style: GoogleFonts.poppins(color: Colors.grey[700]),
//                 ),
//               );
//             }
//
//             return ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: filteredLeads.length,
//               itemBuilder: (_, index) {
//                 final lead = filteredLeads[index].data!;
//                 final status = _getLeadStatusFromEnum(lead.leadEnumID);
//
//                 return Card(
//                   color: Colors.white,
//                   margin: const EdgeInsets.symmetric(vertical: 6),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   elevation: 2,
//                   child: ListTile(
//                     contentPadding:
//                     const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                     leading: const CircleAvatar(
//                       radius: 25,
//                       backgroundImage: AssetImage('assets/images/avatar.jpg'),
//                     ),
//                     title: Text(
//                       lead.individualName ?? '',
//                       style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//                     ),
//                     subtitle: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         if (lead.company != null)
//                           Text(
//                             lead.company!,
//                             style: GoogleFonts.poppins(
//                                 fontSize: 13, color: Colors.grey[700]),
//                           ),
//                         const SizedBox(height: 4),
//                         Row(
//                           children: [
//                             Container(
//                               width: 8,
//                               height: 8,
//                               decoration: BoxDecoration(
//                                 color: _getStatusColor(status),
//                                 shape: BoxShape.circle,
//                               ),
//                             ),
//                             const SizedBox(width: 6),
//                             Text(
//                               status,
//                               style: GoogleFonts.poppins(
//                                 fontSize: 12,
//                                 color: _getStatusColor(status),
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             if (lead.businessName?.isNotEmpty ?? false) ...[
//                               const SizedBox(width: 10),
//                               Text(
//                                 '• ${lead.businessName}',
//                                 style: GoogleFonts.poppins(
//                                     fontSize: 11, color: Colors.grey[600]),
//                               ),
//                             ],
//                           ],
//                         ),
//                         if (lead.industryType?.isNotEmpty ?? false) ...[
//                           const SizedBox(height: 2),
//                           Text(
//                             'Industry: ${lead.industryType}',
//                             style: GoogleFonts.poppins(
//                                 fontSize: 11, color: Colors.grey[600]),
//                           ),
//                         ],
//                       ],
//                     ),
//                     trailing: GestureDetector(
//                       onTap: () => _showBottomSheet(context, ref, lead),
//                       child: const Icon(Icons.more_vert),
//                     ),
//                     onTap: () => _showLeadDetailsDialog(context, lead),
//                   ),
//                 );
//               },
//             );
//           },
//           loading: () => const Center(child: CircularProgressIndicator()),
//           error: (error, _) => Center(child: Text('Error: $error')),
//         ),
//         if (isLoadingAction)
//           Container(
//             color: Colors.black.withOpacity(0.3),
//             child: const Center(
//               child: CircularProgressIndicator(),
//             ),
//           ),
//       ],
//     );
//   }
//
//   void _showBottomSheet(BuildContext context, WidgetRef ref, Data lead) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
//       builder: (_) {
//         return Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               _bottomSheetButton(
//                 iconWidget:
//                 Image.asset('assets/icons/whatsapp.png', width: 27, height: 27),
//                 label: "WhatsApp",
//                 onTap: () => Navigator.pop(context),
//               ),
//               _bottomSheetButton(
//                 iconWidget: Image.asset('assets/icons/call.png', width: 27, height: 27),
//                 label: "Call",
//                 onTap: () => Navigator.pop(context),
//               ),
//               _bottomSheetButton(
//                 iconWidget: Image.asset('assets/icons/edit.png', width: 22, height: 22),
//                 label: "Edit",
//                 onTap: () async {
//                   Navigator.pop(context);
//                   final updated = await Navigator.push<Data?>(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => ReminderFormScreen(
//                         existingLead: CreadLead(data: lead),
//                         onSave: (_) {},
//                       ),
//                     ),
//                   );
//                   if (updated != null) {
//                     setState(() => isLoadingAction = true);
//                     try {
//                       await ref
//                           .read(leadControllerProvider.notifier)
//                           .updateLead(CreadLead(data: updated));
//                       await _refreshLeads();
//                     } catch (e) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text('Update failed: $e')),
//                       );
//                     } finally {
//                       setState(() => isLoadingAction = false);
//                     }
//                   }
//                 },
//               ),
//               _bottomSheetButton(
//                 iconWidget: Image.asset('assets/icons/delet.png', width: 22, height: 22),
//                 label: "Delete",
//                 onTap: () async {
//                   Navigator.pop(context);
//                   if (lead.leadReminderId != null) {
//                     setState(() => isLoadingAction = true);
//                     try {
//                       final success = await ref
//                           .read(leadControllerProvider.notifier)
//                           .deleteLead(lead.leadReminderId!);
//                       if (!success) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text('Delete failed')),
//                         );
//                       } else {
//                         await _refreshLeads();
//                       }
//                     } catch (e) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text('Delete failed: $e')),
//                       );
//                     } finally {
//                       setState(() => isLoadingAction = false);
//                     }
//                   }
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   void _showLeadDetailsDialog(BuildContext context, Data lead) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text(lead.individualName ?? ''),
//         content: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             if (lead.company != null) Text('Company: ${lead.company}'),
//             if (lead.phoneNumber != null) Text('Phone: ${lead.phoneNumber}'),
//             if (lead.email != null) Text('Email: ${lead.email}'),
//             if (lead.businessName != null) Text('Business: ${lead.businessName}'),
//             if (lead.industryType != null) Text('Industry: ${lead.industryType}'),
//             if (lead.designation != null) Text('Designation: ${lead.designation}'),
//             if (lead.locationAddress != null) Text('Address: ${lead.locationAddress}'),
//             Text('Status: ${_getLeadStatusFromEnum(lead.leadEnumID)}'),
//           ],
//         ),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(context), child: const Text('Close')),
//         ],
//       ),
//     );
//   }
//
//   Widget _bottomSheetButton({
//     required Widget iconWidget,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: SizedBox(width: 30, height: 30, child: iconWidget),
//       title: Text(label,
//           style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
//       onTap: onTap,
//     );
//   }
// }
//
// import '../export.dart';
// import '../view/add Lead/lead_controller.dart';
// import '../view/add Lead/model/create_lead.dart';
// import '../custom_widgets/reminder_form_screen.dart';
//
// class ReminderListWidget extends ConsumerStatefulWidget {
//   final String searchQuery;
//   final String selectedCategoryFilter;
//   final List<CreadLead>? remindersOverride;
//
//   const ReminderListWidget({
//     super.key,
//     this.searchQuery = '',
//     this.selectedCategoryFilter = '',
//     this.remindersOverride,
//   });
//
//   @override
//   ConsumerState<ReminderListWidget> createState() => _ReminderListWidgetState();
// }
//
// class _ReminderListWidgetState extends ConsumerState<ReminderListWidget> {
//   bool isLoadingAction = false;
//
//   String _getLeadStatusFromEnum(int? leadEnumID) {
//     switch (leadEnumID) {
//       case 1:
//         return 'Cold';
//       case 2:
//         return 'Warm';
//       case 3:
//         return 'Hot';
//       case 4:
//         return 'Follow Up';
//       case 5:
//         return 'Closed';
//       case 6:
//         return 'Dead';
//       default:
//         return 'Unknown';
//     }
//   }
//
//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'hot':
//         return Colors.redAccent;
//       case 'warm':
//         return Colors.orangeAccent;
//       case 'cold':
//         return Colors.blueAccent;
//       case 'follow up':
//         return Colors.purpleAccent;
//       case 'closed':
//         return Colors.green;
//       case 'dead':
//         return Colors.grey;
//       default:
//         return Colors.black;
//     }
//   }
//
//   Future<void> _refreshLeads() async {
//     await ref.read(leadControllerProvider.notifier).fetchLeads();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final leadsAsync = widget.remindersOverride != null
//         ? AsyncValue.data(widget.remindersOverride!)
//         : ref.watch(leadControllerProvider);
//
//     return Stack(
//       children: [
//         leadsAsync.when(
//           data: (leads) {
//             // Deduplicate leads
//             final uniqueLeads = <int?, CreadLead>{};
//             for (var lead in leads) {
//               final id = lead.data?.leadReminderId;
//               if (id != null) uniqueLeads[id] = lead;
//             }
//
//             // Filter by search & category
//             final filteredLeads = uniqueLeads.values.where((lead) {
//               final data = lead.data!;
//               final matchesSearch = data.individualName!
//                   .toLowerCase()
//                   .contains(widget.searchQuery.toLowerCase()) ||
//                   (data.company
//                       ?.toLowerCase()
//                       .contains(widget.searchQuery.toLowerCase()) ??
//                       false) ||
//                   (data.email
//                       ?.toLowerCase()
//                       .contains(widget.searchQuery.toLowerCase()) ??
//                       false);
//
//               final matchesCategory = widget.selectedCategoryFilter.isEmpty
//                   ? true
//                   : (data.industryType
//                   ?.toLowerCase()
//                   .contains(widget.selectedCategoryFilter.toLowerCase()) ??
//                   false);
//
//               return matchesSearch && matchesCategory;
//             }).toList();
//
//             if (filteredLeads.isEmpty) {
//               return Center(
//                 child: Text(
//                   'No leads found.',
//                   style: GoogleFonts.poppins(color: Colors.grey[700]),
//                 ),
//               );
//             }
//
//             return ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: filteredLeads.length,
//               itemBuilder: (_, index) {
//                 final lead = filteredLeads[index].data!;
//                 final status = _getLeadStatusFromEnum(lead.leadEnumID);
//
//                 return Card(
//                   color: Colors.white,
//                   margin: const EdgeInsets.symmetric(vertical: 6),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   elevation: 2,
//                   child: ListTile(
//                     contentPadding:
//                     const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                     leading: const CircleAvatar(
//                       radius: 25,
//                       backgroundImage: AssetImage('assets/images/avatar.jpg'),
//                     ),
//                     title: Text(
//                       lead.individualName ?? '',
//                       style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
//                     ),
//                     subtitle: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         if (lead.company != null)
//                           Text(
//                             lead.company!,
//                             style: GoogleFonts.poppins(
//                                 fontSize: 13, color: Colors.grey[700]),
//                           ),
//                         const SizedBox(height: 4),
//                         Row(
//                           children: [
//                             Container(
//                               width: 8,
//                               height: 8,
//                               decoration: BoxDecoration(
//                                 color: _getStatusColor(status),
//                                 shape: BoxShape.circle,
//                               ),
//                             ),
//                             const SizedBox(width: 6),
//                             Text(
//                               status,
//                               style: GoogleFonts.poppins(
//                                 fontSize: 12,
//                                 color: _getStatusColor(status),
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             if (lead.businessName?.isNotEmpty ?? false) ...[
//                               const SizedBox(width: 10),
//                               Text(
//                                 '• ${lead.businessName}',
//                                 style: GoogleFonts.poppins(
//                                     fontSize: 11, color: Colors.grey[600]),
//                               ),
//                             ],
//                           ],
//                         ),
//                         if (lead.industryType?.isNotEmpty ?? false) ...[
//                           const SizedBox(height: 2),
//                           Text(
//                             'Industry: ${lead.industryType}',
//                             style: GoogleFonts.poppins(
//                                 fontSize: 11, color: Colors.grey[600]),
//                           ),
//                         ],
//                       ],
//                     ),
//                     trailing: GestureDetector(
//                       onTap: () => _showBottomSheet(context, ref, lead),
//                       child: const Icon(Icons.more_vert),
//                     ),
//                     onTap: () => _showLeadDetailsDialog(context, lead),
//                   ),
//                 );
//               },
//             );
//           },
//           loading: () => const Center(child: CircularProgressIndicator()),
//           error: (error, _) => Center(child: Text('Error: $error')),
//         ),
//         if (isLoadingAction)
//           Container(
//             color: Colors.black.withOpacity(0.3),
//             child: const Center(
//               child: CircularProgressIndicator(),
//             ),
//           ),
//       ],
//     );
//   }
//
//   void _showBottomSheet(BuildContext context, WidgetRef ref, Data lead) {
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
//       builder: (_) {
//         return Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               _bottomSheetButton(
//                 iconWidget:
//                 Image.asset('assets/icons/whatsapp.png', width: 27, height: 27),
//                 label: "WhatsApp",
//                 onTap: () => Navigator.pop(context),
//               ),
//               _bottomSheetButton(
//                 iconWidget: Image.asset('assets/icons/call.png', width: 27, height: 27),
//                 label: "Call",
//                 onTap: () => Navigator.pop(context),
//               ),
//               _bottomSheetButton(
//                 iconWidget: Image.asset('assets/icons/edit.png', width: 22, height: 22),
//                 label: "Edit",
//                 onTap: () async {
//                   Navigator.pop(context);
//                   final updated = await Navigator.push<Data?>(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => ReminderFormScreen(
//                         existingLead: CreadLead(data: lead),
//                         onSave: (_) {},
//                       ),
//                     ),
//                   );
//                   if (updated != null) {
//                     setState(() => isLoadingAction = true);
//                     try {
//                       await ref
//                           .read(leadControllerProvider.notifier)
//                           .updateLead(
//                         CreadLead(
//                           data: updated..userId = lead.userId,
//                         ),
//                       );
//                       await _refreshLeads();
//                     } catch (e) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text('Update failed: $e')),
//                       );
//                     } finally {
//                       setState(() => isLoadingAction = false);
//                     }
//                   }
//                 },
//               ),
//               _bottomSheetButton(
//                 iconWidget: Image.asset('assets/icons/delet.png', width: 22, height: 22),
//                 label: "Delete",
//                 onTap: () async {
//                   Navigator.pop(context);
//                   if (lead.leadReminderId != null) {
//                     setState(() => isLoadingAction = true);
//                     try {
//                       final success = await ref
//                           .read(leadControllerProvider.notifier)
//                           .deleteLeadWithUserId(
//                         userId: lead.userId!,
//                         leadReminderId: lead.leadReminderId!,
//                       );
//                       if (!success) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text('Delete failed')),
//                         );
//                       } else {
//                         await _refreshLeads();
//                       }
//                     } catch (e) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text('Delete failed: $e')),
//                       );
//                     } finally {
//                       setState(() => isLoadingAction = false);
//                     }
//                   }
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   void _showLeadDetailsDialog(BuildContext context, Data lead) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text(lead.individualName ?? ''),
//         content: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             if (lead.company != null) Text('Company: ${lead.company}'),
//             if (lead.phoneNumber != null) Text('Phone: ${lead.phoneNumber}'),
//             if (lead.email != null) Text('Email: ${lead.email}'),
//             if (lead.businessName != null) Text('Business: ${lead.businessName}'),
//             if (lead.industryType != null) Text('Industry: ${lead.industryType}'),
//             if (lead.designation != null) Text('Designation: ${lead.designation}'),
//             if (lead.locationAddress != null) Text('Address: ${lead.locationAddress}'),
//             Text('Status: ${_getLeadStatusFromEnum(lead.leadEnumID)}'),
//           ],
//         ),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(context), child: const Text('Close')),
//         ],
//       ),
//     );
//   }
//
//   Widget _bottomSheetButton({
//     required Widget iconWidget,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: SizedBox(width: 30, height: 30, child: iconWidget),
//       title: Text(label,
//           style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
//       onTap: onTap,
//     );
//   }
// }
import '../export.dart';
import '../view/add Lead/lead_controller.dart';
import '../view/add Lead/model/create_lead.dart';
import '../custom_widgets/reminder_form_screen.dart';

class ReminderListWidget extends ConsumerStatefulWidget {
  final String searchQuery;
  final String selectedCategoryFilter;
  final List<CreadLead>? remindersOverride;

  const ReminderListWidget({
    super.key,
    this.searchQuery = '',
    this.selectedCategoryFilter = '',
    this.remindersOverride,
  });

  @override
  ConsumerState<ReminderListWidget> createState() =>
      _ReminderListWidgetState();
}

class _ReminderListWidgetState
    extends ConsumerState<ReminderListWidget> {
  bool isLoadingAction = false;

  String _getLeadStatusFromEnum(int? leadEnumID) {
    switch (leadEnumID) {
      case 1:
        return 'Cold';
      case 2:
        return 'Warm';
      case 3:
        return 'Hot';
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

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'hot':
        return Colors.redAccent;
      case 'warm':
        return Colors.orangeAccent;
      case 'cold':
        return Colors.blueAccent;
      case 'follow up':
        return Colors.purpleAccent;
      case 'closed':
        return Colors.green;
      case 'dead':
        return Colors.grey;
      default:
        return Colors.black;
    }
  }

  Future<void> _refreshLeads() async {
    await ref
        .read(leadControllerProvider.notifier)
        .refreshLeads(); // ✅ GEN SAFE
  }

  @override
  Widget build(BuildContext context) {
    final leadsAsync = widget.remindersOverride != null
        ? AsyncValue.data(widget.remindersOverride!)
        : ref.watch(leadControllerProvider);

    return Stack(
      children: [
        leadsAsync.when(
          loading: () =>
          const Center(child: CircularProgressIndicator()),
          error: (error, _) =>
              Center(child: Text('Error: $error')),
          data: (leads) {
            final q = widget.searchQuery.toLowerCase();

            // ✅ ONLY FILTER (NO DEDUP HERE)
            final filteredLeads = leads.where((lead) {
              final data = lead.data!;
              final matchesSearch =
                  data.individualName
                      ?.toLowerCase()
                      .contains(q) ==
                      true ||
                      data.company
                          ?.toLowerCase()
                          .contains(q) ==
                          true ||
                      data.email
                          ?.toLowerCase()
                          .contains(q) ==
                          true;

              final matchesCategory =
              widget.selectedCategoryFilter.isEmpty
                  ? true
                  : data.industryType
                  ?.toLowerCase()
                  .contains(widget
                  .selectedCategoryFilter
                  .toLowerCase()) ==
                  true;

              return matchesSearch && matchesCategory;
            }).toList();

            if (filteredLeads.isEmpty) {
              return Center(
                child: Text(
                  'No leads found.',
                  style: GoogleFonts.poppins(
                      color: Colors.grey[700]),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredLeads.length,
              itemBuilder: (_, index) {
                final lead = filteredLeads[index].data!;
                final status =
                _getLeadStatusFromEnum(lead.leadEnumID);

                return Card(
                  color: Colors.white,
                  margin:
                  const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: ListTile(
                    contentPadding:
                    const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    leading: const CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage(
                          'assets/images/avatar.jpg'),
                    ),
                    title: Text(
                      lead.individualName ?? '',
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600),
                    ),
                    subtitle: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        if (lead.company != null)
                          Text(
                            lead.company!,
                            style: GoogleFonts.poppins(
                                fontSize: 13,
                                color:
                                Colors.grey[700]),
                          ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color:
                                _getStatusColor(
                                    status),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              status,
                              style:
                              GoogleFonts.poppins(
                                fontSize: 12,
                                color:
                                _getStatusColor(
                                    status),
                                fontWeight:
                                FontWeight.w500,
                              ),
                            ),
                            if (lead.businessName
                                ?.isNotEmpty ??
                                false) ...[
                              const SizedBox(width: 10),
                              Text(
                                '• ${lead.businessName}',
                                style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    color: Colors
                                        .grey[600]),
                              ),
                            ],
                          ],
                        ),
                        if (lead.industryType
                            ?.isNotEmpty ??
                            false) ...[
                          const SizedBox(height: 2),
                          Text(
                            'Industry: ${lead.industryType}',
                            style: GoogleFonts.poppins(
                                fontSize: 11,
                                color:
                                Colors.grey[600]),
                          ),
                        ],
                      ],
                    ),
                    trailing: GestureDetector(
                      onTap: () =>
                          _showBottomSheet(
                              context, ref, lead),
                      child:
                      const Icon(Icons.more_vert),
                    ),
                    onTap: () =>
                        _showLeadDetailsDialog(
                            context, lead),
                  ),
                );
              },
            );
          },
        ),
        if (isLoadingAction)
          Container(
            color: Colors.black.withOpacity(0.3),
            child: const Center(
                child: CircularProgressIndicator()),
          ),
      ],
    );
  }

  // ================= BOTTOM SHEET =================

  void _showBottomSheet(
      BuildContext context, WidgetRef ref, Data lead) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius:
          BorderRadius.vertical(top: Radius.circular(16))),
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
                    height: 27),
                label: "WhatsApp",
                onTap: () => Navigator.pop(context),
              ),
              _bottomSheetButton(
                iconWidget: Image.asset(
                    'assets/icons/call.png',
                    width: 27,
                    height: 27),
                label: "Call",
                onTap: () => Navigator.pop(context),
              ),
              _bottomSheetButton(
                iconWidget: Image.asset(
                    'assets/icons/edit.png',
                    width: 22,
                    height: 22),
                label: "Edit",
                onTap: () async {
                  Navigator.pop(context);
                  final updated =
                  await Navigator.push<Data?>(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ReminderFormScreen(
                            existingLead:
                            CreadLead(data: lead),
                            onSave: (_) {},
                          ),
                    ),
                  );
                  if (updated != null) {
                    setState(() =>
                    isLoadingAction = true);
                    await ref
                        .read(leadControllerProvider
                        .notifier)
                        .updateLead(
                      CreadLead(
                        data: updated
                          ..userId = lead.userId,
                      ),
                    );
                    await _refreshLeads();
                    setState(() =>
                    isLoadingAction = false);
                  }
                },
              ),
              _bottomSheetButton(
                iconWidget: Image.asset(
                    'assets/icons/delet.png',
                    width: 22,
                    height: 22),
                label: "Delete",
                onTap: () async {
                  Navigator.pop(context);
                  setState(() =>
                  isLoadingAction = true);
                  await ref
                      .read(leadControllerProvider
                      .notifier)
                      .deleteLead(
                    userId: lead.userId!,
                    leadReminderId:
                    lead.leadReminderId!,
                  );
                  await _refreshLeads();
                  setState(() =>
                  isLoadingAction = false);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ================= DETAILS =================

  void _showLeadDetailsDialog(
      BuildContext context, Data lead) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(lead.individualName ?? ''),
        content: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (lead.company != null)
              Text('Company: ${lead.company}'),
            if (lead.phoneNumber != null)
              Text('Phone: ${lead.phoneNumber}'),
            if (lead.email != null)
              Text('Email: ${lead.email}'),
            if (lead.businessName != null)
              Text('Business: ${lead.businessName}'),
            if (lead.industryType != null)
              Text('Industry: ${lead.industryType}'),
            if (lead.designation != null)
              Text('Designation: ${lead.designation}'),
            if (lead.locationAddress != null)
              Text('Address: ${lead.locationAddress}'),
            Text(
                'Status: ${_getLeadStatusFromEnum(lead.leadEnumID)}'),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close')),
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
      leading:
      SizedBox(width: 30, height: 30, child: iconWidget),
      title: Text(label,
          style: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.w500)),
      onTap: onTap,
    );
  }
}
