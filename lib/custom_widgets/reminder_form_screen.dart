// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
// import '../export.dart';
// import '../network/user_provider.dart';
// import '../view/add Lead/lead_controller.dart';
// import '../view/add Lead/model/create_lead.dart';
//
// class ReminderFormScreen extends ConsumerStatefulWidget {
//   final void Function(Data? formData) onSave;
//   final CreadLead? existingLead; // optional for edit
//
//
//   const ReminderFormScreen({super.key, required this.onSave, this.existingLead});
//
//   @override
//   ConsumerState<ReminderFormScreen> createState() => _ReminderFormScreenState();
// }
//
// class _ReminderFormScreenState extends ConsumerState<ReminderFormScreen> {
//   final _formKey = GlobalKey<FormState>();
//
//   late TextEditingController nameController;
//   late TextEditingController companyController;
//   late TextEditingController designationController;
//   late TextEditingController phoneController;
//   late TextEditingController emailController;
//   late TextEditingController locationController;
//   late TextEditingController notesController;
//   late TextEditingController businessController;
//   late TextEditingController dateTimeController;
//
//   DateTime? reminderDate;
//   TimeOfDay? reminderTime;
//
//   String selectedLeadType = "Cold";
//   String selectedIndustry = "IT"; // Default industry
//
//   final List<String> industryOptions = [
//     'IT',
//     'Finance',
//     'Marketing',
//     'Education',
//     'Healthcare',
//     'Manufacturing'
//   ];
//
//   final String timeFormat = "MMM dd, yyyy – hh:mm a";
//
//   @override
//   void initState() {
//     super.initState();
//     final data = widget.existingLead?.data;
//
//     nameController = TextEditingController(text: data?.individualName ?? '');
//     companyController = TextEditingController(text: data?.company ?? '');
//     designationController = TextEditingController(text: data?.designation ?? '');
//     phoneController = TextEditingController(text: data?.phoneNumber ?? '');
//     emailController = TextEditingController(text: data?.email ?? '');
//     locationController = TextEditingController(text: data?.locationAddress ?? '');
//     notesController = TextEditingController(text: data?.notes ?? '');
//     businessController = TextEditingController(text: data?.businessName ?? '');
//     dateTimeController = TextEditingController();
//     selectedIndustry = data?.industryType ?? 'IT';
//
//     if (data?.reminderDateTime != null && data!.reminderDateTime!.isNotEmpty) {
//       final dt = DateTime.tryParse(data.reminderDateTime!);
//       if (dt != null) {
//         reminderDate = dt;
//         reminderTime = TimeOfDay(hour: dt.hour, minute: dt.minute);
//         dateTimeController.text = DateFormat(timeFormat).format(dt);
//       }
//     }
//
//     if (data?.leadEnumID != null) {
//       selectedLeadType = mapLeadEnumToString(data!.leadEnumID!);
//     }
//   }
//
//   @override
//   void dispose() {
//     nameController.dispose();
//     companyController.dispose();
//     designationController.dispose();
//     phoneController.dispose();
//     emailController.dispose();
//     locationController.dispose();
//     notesController.dispose();
//     businessController.dispose();
//     dateTimeController.dispose();
//     super.dispose();
//   }
//
//   String mapLeadEnumToString(int leadEnumId) {
//     switch (leadEnumId) {
//       case 1:
//         return 'Cold';
//       case 2:
//         return 'Warm';
//       case 3:
//         return 'Hot';
//       default:
//         return 'Cold';
//     }
//   }
//
//   int mapLeadStringToEnum(String leadString) {
//     switch (leadString) {
//       case 'Cold':
//         return 1;
//       case 'Warm':
//         return 2;
//       case 'Hot':
//         return 3;
//       default:
//         return 1;
//     }
//   }
//
//   Future<void> _pickDateTime() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: reminderDate ?? DateTime.now(),
//       firstDate: DateTime(2020),
//       lastDate: DateTime(2100),
//     );
//     if (date == null) return;
//
//     final time = await showTimePicker(
//       context: context,
//       initialTime: reminderTime ?? TimeOfDay.now(),
//     );
//     if (time == null) return;
//
//     setState(() {
//       reminderDate = date;
//       reminderTime = time;
//       final dt = DateTime(date.year, date.month, date.day, time.hour, time.minute);
//       dateTimeController.text = DateFormat(timeFormat).format(dt);
//     });
//   }
//
//   Future<void> _saveLead() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     final loggedInUserId = ref.read(userIdProvider);
//     final provider = ref.read(leadControllerProvider.notifier);
//
//     final safeDate = reminderDate ?? DateTime.now();
//     final safeTime = reminderTime ?? TimeOfDay.now();
//     final finalDateTime = DateTime(
//         safeDate.year, safeDate.month, safeDate.day, safeTime.hour, safeTime.minute);
//
//     final newLead = CreadLead(
//       data: Data(
//         leadReminderId: widget.existingLead?.data?.leadReminderId ?? 0,
//         individualName: nameController.text,
//         company: companyController.text,
//         designation: designationController.text,
//         phoneNumber: phoneController.text,
//         email: emailController.text,
//         locationAddress: locationController.text,
//         notes: notesController.text,
//         industryType: selectedIndustry,
//         businessName: businessController.text,
//         reminderDateTime: finalDateTime.toIso8601String(),
//         userId: loggedInUserId,
//         leadEnumID: mapLeadStringToEnum(selectedLeadType),
//       ),
//     );
//
//     try {
//       if (widget.existingLead != null) {
//         await provider.updateLead(newLead);
//       } else {
//         await provider.addLead(newLead);
//       }
//
//       widget.onSave(newLead.data!);
//
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(widget.existingLead != null
//                 ? "Lead updated successfully!"
//                 : "Lead added successfully!"),
//           ),
//         );
//         Navigator.pop(context);
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Failed to save lead: $e")),
//         );
//       }
//     }
//   }
//
//   Widget buildField(
//       String label,
//       TextEditingController controller, {
//         TextInputType keyboardType = TextInputType.text,
//         int maxLines = 1,
//         Widget? prefixIcon,
//         bool readOnly = false,
//         VoidCallback? onTap,
//         bool validate = false,
//       }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14),
//         ),
//         const SizedBox(height: 6),
//         CustomTextField(
//           controller: controller,
//           placeholder: label,
//           keyboardType: keyboardType,
//           maxLines: maxLines,
//           prefixIcon: prefixIcon,
//           readOnly: readOnly,
//           onTap: onTap,
//           autovalidateMode: validate
//               ? AutovalidateMode.onUserInteraction
//               : AutovalidateMode.disabled,
//           validator: validate ? (v) => v!.isEmpty ? "Enter $label" : null : null,
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: widget.existingLead != null ? "Edit Lead" : "Add Lead",
//         showBackButton: true,
//         center: true,
//       ),
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               buildField("Name", nameController,
//                   prefixIcon: const Icon(Icons.person, color: Colors.blueAccent),
//                   validate: true),
//               const SizedBox(height: 10),
//               buildField("Designation", designationController,
//                   prefixIcon: const Icon(Icons.work, color: Colors.blueAccent)),
//               const SizedBox(height: 10),
//               buildField("Company", companyController,
//                   prefixIcon: const Icon(Icons.business, color: Colors.blueAccent)),
//               const SizedBox(height: 10),
//               buildField("Email", emailController,
//                   keyboardType: TextInputType.emailAddress,
//                   prefixIcon: const Icon(Icons.email, color: Colors.blueAccent)),
//               const SizedBox(height: 10),
//               buildField("Phone", phoneController,
//                   keyboardType: TextInputType.phone,
//                   prefixIcon: const Icon(Icons.phone, color: Colors.blueAccent),
//                   validate: true),
//               const SizedBox(height: 10),
//               buildField("Business", businessController,
//                   prefixIcon: const Icon(Icons.bar_chart, color: Colors.blueAccent)),
//               const SizedBox(height: 10),
//               buildField("Location", locationController,
//                   prefixIcon: const Icon(Icons.location_on, color: Colors.blueAccent)),
//               const SizedBox(height: 10),
//
//               // Industry Dropdown
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Industry",
//                       style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600, fontSize: 14)),
//                   const SizedBox(height: 6),
//                   DropdownButtonFormField<String>(
//                     value: selectedIndustry,
//                     items: industryOptions
//                         .map((e) => DropdownMenuItem(value: e, child: Text(e)))
//                         .toList(),
//                     onChanged: (v) => setState(() => selectedIndustry = v!),
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.white,
//                       contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 16, vertical: 14),
//                       enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: const BorderSide(color: Colors.grey)),
//                       focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide:
//                           const BorderSide(color: Color(0xFFD0D5DD))),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//
//               // Lead Dropdown
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Lead",
//                       style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600, fontSize: 14)),
//                   const SizedBox(height: 6),
//                   DropdownButtonFormField<String>(
//                     value: selectedLeadType,
//                     items: const [
//                       DropdownMenuItem(value: 'Cold', child: Text('Cold')),
//                       DropdownMenuItem(value: 'Warm', child: Text('Warm')),
//                       DropdownMenuItem(value: 'Hot', child: Text('Hot')),
//                     ],
//                     onChanged: (v) => setState(() => selectedLeadType = v!),
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.white,
//                       contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 16, vertical: 14),
//                       enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: const BorderSide(color: Colors.grey)),
//                       focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide:
//                           const BorderSide(color: Color(0xFFD0D5DD))),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//
//               // Reminder Date & Time
//               buildField(
//                 "Select Date & Time",
//                 dateTimeController,
//                 readOnly: true,
//                 prefixIcon: const Icon(Icons.calendar_today,
//                     color: Colors.blueAccent),
//                 onTap: _pickDateTime,
//               ),
//               const SizedBox(height: 20),
//
//               buildField("Notes", notesController,
//                   maxLines: 3,
//                   prefixIcon: const Icon(Icons.note, color: Colors.blueAccent)),
//               const SizedBox(height: 20),
//
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   SizedBox(
//                     width: 150.44,
//                     height: 40,
//                     child: OutlinedButton(
//                       style: OutlinedButton.styleFrom(
//                         side: const BorderSide(color: Colors.blueAccent, width: 1),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6)),
//                       ),
//                       onPressed: () => Navigator.pop(context),
//                       child: Text("Cancel",
//                           style: GoogleFonts.poppins(
//                               color: Colors.blueAccent,
//                               fontWeight: FontWeight.w600,
//                               fontSize: 14)),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   SizedBox(
//                     width: 150.44,
//                     height: 40,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blueAccent,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6)),
//                       ),
//                       onPressed: _saveLead,
//                       child: Text("Save",
//                           style: GoogleFonts.poppins(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w600,
//                               fontSize: 14)),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
// import '../export.dart';
// import '../network/user_provider.dart';
// import '../view/add Lead/lead_controller.dart';
// import '../view/add Lead/model/create_lead.dart';
//
// class ReminderFormScreen extends ConsumerStatefulWidget {
//   final void Function(Data? formData) onSave;
//   final CreadLead? existingLead; // optional for edit
//
//   const ReminderFormScreen({super.key, required this.onSave, this.existingLead});
//
//   @override
//   ConsumerState<ReminderFormScreen> createState() => _ReminderFormScreenState();
// }
//
// class _ReminderFormScreenState extends ConsumerState<ReminderFormScreen> {
//   final _formKey = GlobalKey<FormState>();
//
//   late TextEditingController nameController;
//   late TextEditingController companyController;
//   late TextEditingController designationController;
//   late TextEditingController phoneController;
//   late TextEditingController emailController;
//   late TextEditingController locationController;
//   late TextEditingController notesController;
//   late TextEditingController businessController;
//   late TextEditingController dateTimeController;
//
//   DateTime? reminderDate;
//   TimeOfDay? reminderTime;
//
//   String selectedLeadType = "Cold";
//   String selectedIndustry = "IT"; // Default industry
//
//   final List<String> industryOptions = [
//     'IT',
//     'Finance',
//     'Marketing',
//     'Education',
//     'Healthcare',
//     'Manufacturing'
//   ];
//
//   final String timeFormat = "MMM dd, yyyy – hh:mm a";
//
//   @override
//   void initState() {
//     super.initState();
//     final data = widget.existingLead?.data;
//
//     nameController = TextEditingController(text: data?.individualName ?? '');
//     companyController = TextEditingController(text: data?.company ?? '');
//     designationController = TextEditingController(text: data?.designation ?? '');
//     phoneController = TextEditingController(text: data?.phoneNumber ?? '');
//     emailController = TextEditingController(text: data?.email ?? '');
//     locationController = TextEditingController(text: data?.locationAddress ?? '');
//     notesController = TextEditingController(text: data?.notes ?? '');
//     businessController = TextEditingController(text: data?.businessName ?? '');
//     dateTimeController = TextEditingController();
//     selectedIndustry = data?.industryType ?? 'IT';
//
//     if (data?.reminderDateTime != null && data!.reminderDateTime!.isNotEmpty) {
//       final dt = DateTime.tryParse(data.reminderDateTime!);
//       if (dt != null) {
//         reminderDate = dt;
//         reminderTime = TimeOfDay(hour: dt.hour, minute: dt.minute);
//         dateTimeController.text = DateFormat(timeFormat).format(dt);
//       }
//     }
//
//     if (data?.leadEnumID != null) {
//       selectedLeadType = mapLeadEnumToString(data!.leadEnumID!);
//     }
//   }
//
//   @override
//   void dispose() {
//     nameController.dispose();
//     companyController.dispose();
//     designationController.dispose();
//     phoneController.dispose();
//     emailController.dispose();
//     locationController.dispose();
//     notesController.dispose();
//     businessController.dispose();
//     dateTimeController.dispose();
//     super.dispose();
//   }
//
//   String mapLeadEnumToString(int leadEnumId) {
//     switch (leadEnumId) {
//       case 1:
//         return 'Cold';
//       case 2:
//         return 'Warm';
//       case 3:
//         return 'Hot';
//       default:
//         return 'Cold';
//     }
//   }
//
//   int mapLeadStringToEnum(String leadString) {
//     switch (leadString) {
//       case 'Cold':
//         return 1;
//       case 'Warm':
//         return 2;
//       case 'Hot':
//         return 3;
//       default:
//         return 1;
//     }
//   }
//
//   Future<void> _pickDateTime() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: reminderDate ?? DateTime.now(),
//       firstDate: DateTime(2020),
//       lastDate: DateTime(2100),
//     );
//     if (date == null) return;
//
//     final time = await showTimePicker(
//       context: context,
//       initialTime: reminderTime ?? TimeOfDay.now(),
//     );
//     if (time == null) return;
//
//     setState(() {
//       reminderDate = date;
//       reminderTime = time;
//       final dt = DateTime(date.year, date.month, date.day, time.hour, time.minute);
//       dateTimeController.text = DateFormat(timeFormat).format(dt);
//     });
//   }
//
//   Future<void> _saveLead() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     // --- Properly unwrap userId from FutureProvider ---
//     final loggedInUserIdAsync = ref.read(userIdProvider);
//     int? loggedInUserId;
//     loggedInUserIdAsync.maybeWhen(
//       data: (id) => loggedInUserId = id,
//       orElse: () => loggedInUserId = null,
//     );
//
//     if (loggedInUserId == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("User not found. Please login again.")),
//       );
//       return;
//     }
//
//     final provider = ref.read(leadControllerProvider.notifier);
//
//     final safeDate = reminderDate ?? DateTime.now();
//     final safeTime = reminderTime ?? TimeOfDay.now();
//     final finalDateTime = DateTime(
//       safeDate.year,
//       safeDate.month,
//       safeDate.day,
//       safeTime.hour,
//       safeTime.minute,
//     );
//
//     final newLead = CreadLead(
//       data: Data(
//         //leadReminderId: widget.existingLead?.data?.leadReminderId ?? 0,
//         individualName: nameController.text,
//         company: companyController.text,
//         designation: designationController.text,
//         phoneNumber: phoneController.text,
//         email: emailController.text,
//         locationAddress: locationController.text,
//         notes: notesController.text,
//         industryType: selectedIndustry,
//         businessName: businessController.text,
//         reminderDateTime: finalDateTime.toIso8601String(),
//         userId: loggedInUserId, // ✅ Correct int type
//         leadEnumID: mapLeadStringToEnum(selectedLeadType),
//       ),
//     );
//
//     try {
//       if (widget.existingLead != null) {
//         await provider.updateLead(newLead);
//       } else {
//         await provider.addLead(newLead);
//       }
//
//       widget.onSave(newLead.data!);
//
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(widget.existingLead != null
//                 ? "Lead updated successfully!"
//                 : "Lead added successfully!"),
//           ),
//         );
//         Navigator.pop(context);
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Failed to save lead: $e")),
//         );
//       }
//     }
//   }
//
//   Widget buildField(
//       String label,
//       TextEditingController controller, {
//         TextInputType keyboardType = TextInputType.text,
//         int maxLines = 1,
//         Widget? prefixIcon,
//         bool readOnly = false,
//         VoidCallback? onTap,
//         bool validate = false,
//       }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14),
//         ),
//         const SizedBox(height: 6),
//         CustomTextField(
//           controller: controller,
//           placeholder: label,
//           keyboardType: keyboardType,
//           maxLines: maxLines,
//           prefixIcon: prefixIcon,
//           readOnly: readOnly,
//           onTap: onTap,
//           autovalidateMode: validate
//               ? AutovalidateMode.onUserInteraction
//               : AutovalidateMode.disabled,
//           validator: validate ? (v) => v!.isEmpty ? "Enter $label" : null : null,
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: widget.existingLead != null ? "Edit Lead" : "Add Lead",
//         showBackButton: true,
//         center: true,
//       ),
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               buildField("Name", nameController,
//                   prefixIcon: const Icon(Icons.person, color: Colors.blueAccent),
//                   validate: true),
//               const SizedBox(height: 10),
//               buildField("Designation", designationController,
//                   prefixIcon: const Icon(Icons.work, color: Colors.blueAccent)),
//               const SizedBox(height: 10),
//               buildField("Company", companyController,
//                   prefixIcon: const Icon(Icons.business, color: Colors.blueAccent)),
//               const SizedBox(height: 10),
//               buildField("Email", emailController,
//                   keyboardType: TextInputType.emailAddress,
//                   prefixIcon: const Icon(Icons.email, color: Colors.blueAccent)),
//               const SizedBox(height: 10),
//               buildField("Phone", phoneController,
//                   keyboardType: TextInputType.phone,
//                   prefixIcon: const Icon(Icons.phone, color: Colors.blueAccent),
//                   validate: true),
//               const SizedBox(height: 10),
//               buildField("Business", businessController,
//                   prefixIcon: const Icon(Icons.bar_chart, color: Colors.blueAccent)),
//               const SizedBox(height: 10),
//               buildField("Location", locationController,
//                   prefixIcon: const Icon(Icons.location_on, color: Colors.blueAccent)),
//               const SizedBox(height: 10),
//
//               // Industry Dropdown
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Industry",
//                       style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600, fontSize: 14)),
//                   const SizedBox(height: 6),
//                   DropdownButtonFormField<String>(
//                     value: selectedIndustry,
//                     items: industryOptions
//                         .map((e) => DropdownMenuItem(value: e, child: Text(e)))
//                         .toList(),
//                     onChanged: (v) => setState(() => selectedIndustry = v!),
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.white,
//                       contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 16, vertical: 14),
//                       enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: const BorderSide(color: Colors.grey)),
//                       focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide:
//                           const BorderSide(color: Color(0xFFD0D5DD))),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//
//               // Lead Dropdown
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("Lead",
//                       style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600, fontSize: 14)),
//                   const SizedBox(height: 6),
//                   DropdownButtonFormField<String>(
//                     value: selectedLeadType,
//                     items: const [
//                       DropdownMenuItem(value: 'Cold', child: Text('Cold')),
//                       DropdownMenuItem(value: 'Warm', child: Text('Warm')),
//                       DropdownMenuItem(value: 'Hot', child: Text('Hot')),
//                     ],
//                     onChanged: (v) => setState(() => selectedLeadType = v!),
//                     decoration: InputDecoration(
//                       filled: true,
//                       fillColor: Colors.white,
//                       contentPadding: const EdgeInsets.symmetric(
//                           horizontal: 16, vertical: 14),
//                       enabledBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide: const BorderSide(color: Colors.grey)),
//                       focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                           borderSide:
//                           const BorderSide(color: Color(0xFFD0D5DD))),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//
//               // Reminder Date & Time
//               buildField(
//                 "Select Date & Time",
//                 dateTimeController,
//                 readOnly: true,
//                 prefixIcon: const Icon(Icons.calendar_today,
//                     color: Colors.blueAccent),
//                 onTap: _pickDateTime,
//               ),
//               const SizedBox(height: 20),
//
//               buildField("Notes", notesController,
//                   maxLines: 3,
//                   prefixIcon: const Icon(Icons.note, color: Colors.blueAccent)),
//               const SizedBox(height: 20),
//
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   SizedBox(
//                     width: 150.44,
//                     height: 40,
//                     child: OutlinedButton(
//                       style: OutlinedButton.styleFrom(
//                         side: const BorderSide(color: Colors.blueAccent, width: 1),
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6)),
//                       ),
//                       onPressed: () => Navigator.pop(context),
//                       child: Text("Cancel",
//                           style: GoogleFonts.poppins(
//                               color: Colors.blueAccent,
//                               fontWeight: FontWeight.w600,
//                               fontSize: 14)),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   SizedBox(
//                     width: 150.44,
//                     height: 40,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blueAccent,
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6)),
//                       ),
//                       onPressed: _saveLead,
//                       child: Text("Save",
//                           style: GoogleFonts.poppins(
//                               color: Colors.white,
//                               fontWeight: FontWeight.w600,
//                               fontSize: 14)),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../export.dart';
import '../network/user_provider.dart';
import '../view/add Lead/lead_controller.dart';
import '../view/add Lead/model/create_lead.dart';

class ReminderFormScreen extends ConsumerStatefulWidget {
  final void Function(Data? formData) onSave;
  final CreadLead? existingLead;

  const ReminderFormScreen({super.key, required this.onSave, this.existingLead});

  @override
  ConsumerState<ReminderFormScreen> createState() => _ReminderFormScreenState();
}

class _ReminderFormScreenState extends ConsumerState<ReminderFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController companyController;
  late TextEditingController designationController;
  late TextEditingController phoneController;
  late TextEditingController emailController;
  late TextEditingController locationController;
  late TextEditingController notesController;
  late TextEditingController businessController;
  late TextEditingController dateTimeController;

  DateTime? reminderDate;
  TimeOfDay? reminderTime;
  String selectedLeadType = "Cold";
  String selectedIndustry = "IT";

  final List<String> industryOptions = [
    'IT', 'Finance', 'Marketing', 'Education', 'Healthcare', 'Manufacturing'
  ];

  final String timeFormat = "MMM dd, yyyy – hh:mm a";

  @override
  void initState() {
    super.initState();
    final data = widget.existingLead?.data;

    nameController = TextEditingController(text: data?.individualName ?? '');
    companyController = TextEditingController(text: data?.company ?? '');
    designationController = TextEditingController(text: data?.designation ?? '');
    phoneController = TextEditingController(text: data?.phoneNumber ?? '');
    emailController = TextEditingController(text: data?.email ?? '');
    locationController = TextEditingController(text: data?.locationAddress ?? '');
    notesController = TextEditingController(text: data?.notes ?? '');
    businessController = TextEditingController(text: data?.businessName ?? '');
    dateTimeController = TextEditingController();
    selectedIndustry = data?.industryType ?? 'IT';

    if (data?.reminderDateTime != null && data!.reminderDateTime!.isNotEmpty) {
      final dt = DateTime.tryParse(data.reminderDateTime!);
      if (dt != null) {
        reminderDate = dt;
        reminderTime = TimeOfDay(hour: dt.hour, minute: dt.minute);
        dateTimeController.text = DateFormat(timeFormat).format(dt);
      }
    }

    if (data?.leadEnumID != null) {
      selectedLeadType = mapLeadEnumToString(data!.leadEnumID!);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    companyController.dispose();
    designationController.dispose();
    phoneController.dispose();
    emailController.dispose();
    locationController.dispose();
    notesController.dispose();
    businessController.dispose();
    dateTimeController.dispose();
    super.dispose();
  }

  String mapLeadEnumToString(int leadEnumId) =>
      {1: 'Cold', 2: 'Warm', 3: 'Hot'}[leadEnumId] ?? 'Cold';

  int mapLeadStringToEnum(String leadString) =>
      {'Cold': 1, 'Warm': 2, 'Hot': 3}[leadString] ?? 1;

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: reminderDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: reminderTime ?? TimeOfDay.now(),
    );
    if (time == null) return;

    setState(() {
      reminderDate = date;
      reminderTime = time;
      final dt = DateTime(date.year, date.month, date.day, time.hour, time.minute);
      dateTimeController.text = DateFormat(timeFormat).format(dt);
    });
  }
  Future<void> _saveLead() async {
    if (!_formKey.currentState!.validate()) return;

    final loggedInUserId = ref.read(userIdProvider).maybeWhen(
      data: (id) => id,
      orElse: () => null,
    );

    if (loggedInUserId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User not found. Please login again.")),
      );
      return;
    }

    final finalDateTime = DateTime(
      (reminderDate ?? DateTime.now()).year,
      (reminderDate ?? DateTime.now()).month,
      (reminderDate ?? DateTime.now()).day,
      (reminderTime ?? TimeOfDay.now()).hour,
      (reminderTime ?? TimeOfDay.now()).minute,
    );

    final lead = CreadLead(
      data: Data(
        /// 🔥 MOST IMPORTANT FIX
        /// IF EDIT → SEND ID
        /// IF ADD → NULL
        leadReminderId: widget.existingLead?.data?.leadReminderId,

        individualName: nameController.text,
        company: companyController.text,
        designation: designationController.text,
        phoneNumber: phoneController.text,
        email: emailController.text,
        locationAddress: locationController.text,
        notes: notesController.text,
        industryType: selectedIndustry,
        businessName: businessController.text,
        reminderDateTime: finalDateTime.toIso8601String(),
        userId: loggedInUserId,
        leadEnumID: mapLeadStringToEnum(selectedLeadType),
      ),
    );

    final controller = ref.read(leadControllerProvider.notifier);

    try {
      if (widget.existingLead == null) {
        /// ADD
        await controller.addLead(lead);
      } else {
        /// UPDATE
        await controller.updateLead(lead);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.existingLead == null
                  ? "Lead added successfully!"
                  : "Lead updated successfully!",
            ),
          ),
        );
        Navigator.pop(context); // 👈 go back, list auto refresh
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed: $e")),
        );
      }
    }
  }

  // Future<void> _saveLead() async {
  //   if (!_formKey.currentState!.validate()) return;
  //
  //   final loggedInUserId = ref.read(userIdProvider).maybeWhen(
  //     data: (id) => id,
  //     orElse: () => null,
  //   );
  //
  //   if (loggedInUserId == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text("User not found. Please login again.")),
  //     );
  //     return;
  //   }
  //
  //   final finalDateTime = DateTime(
  //     (reminderDate ?? DateTime.now()).year,
  //     (reminderDate ?? DateTime.now()).month,
  //     (reminderDate ?? DateTime.now()).day,
  //     (reminderTime ?? TimeOfDay.now()).hour,
  //     (reminderTime ?? TimeOfDay.now()).minute,
  //   );
  //
  //   final newLead = CreadLead(
  //     data: Data(
  //       individualName: nameController.text,
  //       company: companyController.text,
  //       designation: designationController.text,
  //       phoneNumber: phoneController.text,
  //       email: emailController.text,
  //       locationAddress: locationController.text,
  //       notes: notesController.text,
  //       industryType: selectedIndustry,
  //       businessName: businessController.text,
  //       reminderDateTime: finalDateTime.toIso8601String(),
  //       userId: loggedInUserId,
  //       leadEnumID: mapLeadStringToEnum(selectedLeadType),
  //     ),
  //   );
  //
  //   try {
  //     final provider = ref.read(leadControllerProvider.notifier);
  //     if (widget.existingLead != null) {
  //       await provider.updateLead(newLead);
  //     } else {
  //       await provider.addLead(newLead);
  //     }
  //
  //     widget.onSave(newLead.data!);
  //
  //     if (mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text(widget.existingLead != null
  //               ? "Lead updated successfully!"
  //               : "Lead added successfully!"),
  //         ),
  //       );
  //       Navigator.pop(context);
  //     }
  //   } catch (e) {
  //     if (mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text("Failed to save lead: $e")),
  //       );
  //     }
  //   }
  // }

  Widget buildField(
      String label,
      TextEditingController controller, {
        TextInputType keyboardType = TextInputType.text,
        int maxLines = 1,
        Widget? prefixIcon,
        bool readOnly = false,
        VoidCallback? onTap,
        bool validate = false,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
        const SizedBox(height: 6),
        CustomTextField(
          controller: controller,
          placeholder: label,
          keyboardType: keyboardType,
          maxLines: maxLines,
          prefixIcon: prefixIcon,
          readOnly: readOnly,
          onTap: onTap,
          autovalidateMode: validate
              ? AutovalidateMode.onUserInteraction
              : AutovalidateMode.disabled,
          validator: validate ? (v) => v!.isEmpty ? "Enter $label" : null : null,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: widget.existingLead != null ? "Edit Lead" : "Add Lead",
        showBackButton: true,
        center: true,
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              buildField("Name", nameController,
                  prefixIcon: const Icon(Icons.person, color: Colors.blueAccent), validate: true),
              const SizedBox(height: 10),
              buildField("Designation", designationController,
                  prefixIcon: const Icon(Icons.work, color: Colors.blueAccent)),
              const SizedBox(height: 10),
              buildField("Company", companyController,
                  prefixIcon: const Icon(Icons.business, color: Colors.blueAccent)),
              const SizedBox(height: 10),
              buildField("Email", emailController,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(Icons.email, color: Colors.blueAccent)),
              const SizedBox(height: 10),
              buildField("Phone", phoneController,
                  keyboardType: TextInputType.phone,
                  prefixIcon: const Icon(Icons.phone, color: Colors.blueAccent), validate: true),
              const SizedBox(height: 10),
              buildField("Business", businessController,
                  prefixIcon: const Icon(Icons.bar_chart, color: Colors.blueAccent)),
              const SizedBox(height: 10),
              buildField("Location", locationController,
                  prefixIcon: const Icon(Icons.location_on, color: Colors.blueAccent)),
              const SizedBox(height: 10),

              // Industry dropdown
              DropdownButtonFormField<String>(
                value: selectedIndustry,
                items: industryOptions
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => selectedIndustry = v!),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.grey)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFD0D5DD))),
                ),
              ),
              const SizedBox(height: 10),

              // Lead type dropdown
              DropdownButtonFormField<String>(
                value: selectedLeadType,
                items: const [
                  DropdownMenuItem(value: 'Cold', child: Text('Cold')),
                  DropdownMenuItem(value: 'Warm', child: Text('Warm')),
                  DropdownMenuItem(value: 'Hot', child: Text('Hot')),
                ],
                onChanged: (v) => setState(() => selectedLeadType = v!),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.grey)),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFD0D5DD))),
                ),
              ),
              const SizedBox(height: 10),

              buildField("Select Date & Time", dateTimeController,
                  readOnly: true,
                  prefixIcon: const Icon(Icons.calendar_today, color: Colors.blueAccent),
                  onTap: _pickDateTime),
              const SizedBox(height: 20),

              buildField("Notes", notesController, maxLines: 3,
                  prefixIcon: const Icon(Icons.note, color: Colors.blueAccent)),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 150,
                    height: 40,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.blueAccent, width: 1),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      ),
                      child: Text("Cancel",
                          style: GoogleFonts.poppins(
                              color: Colors.blueAccent, fontWeight: FontWeight.w600, fontSize: 14)),
                    ),
                  ),
                  SizedBox(
                    width: 150,
                    height: 40,
                    child: ElevatedButton(
                      onPressed: _saveLead,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                      ),
                      child: Text("Save",
                          style: GoogleFonts.poppins(
                              color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
