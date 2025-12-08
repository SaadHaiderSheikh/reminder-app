// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_app/model/reminder_model.dart';
// import 'package:flutter_app/provider/reminder_provider.dart';
// import 'package:flutter_app/widgets/utlis/custom_textfield.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
//
// void showReminderFormDialog(
//     BuildContext context, {
//       Reminder? reminder, // Existing reminder if in edit mode
//       required Null Function(Reminder reminder) onSave, // onSave function signature changed
//     }) {
//   final provider = Provider.of<ReminderProvider>(context, listen: false);
//   final formKey = GlobalKey<FormState>();
//
//   // Initialize controllers and state variables
//   final name = TextEditingController(text: reminder?.name ?? '');
//   final designation = TextEditingController(text: reminder?.designation ?? '');
//   final company = TextEditingController(text: reminder?.company ?? '');
//   final business = TextEditingController(text: reminder?.business ?? '');
//   final phone = TextEditingController(text: reminder?.phone ?? '');
//   final email = TextEditingController(text: reminder?.email ?? '');
//   final location = TextEditingController(text: reminder?.location ?? '');
//   final notes = TextEditingController(text: reminder?.notes ?? '');
//   final dateTime = TextEditingController();
//
//   DateTime? selectedDay = reminder?.date;
//   TimeOfDay? selectedTime = reminder?.time;
//   // Initialize dropdowns with existing values or defaults
//   String selectedCategory = reminder?.category ?? 'Lead';
//   String selectedIndustry = reminder?.industry ?? 'IT';
//   String selectedLeadType = reminder?.leadType ?? 'Cold';
//
//   const timeFormat = "MMM dd, yyyy – hh:mm a";
//
//   // Initialize dateTime text field if reminder exists
//   if (reminder != null) {
//     dateTime.text = DateFormat(timeFormat)
//         .format(DateTime(reminder.date.year, reminder.date.month, reminder.date.day, reminder.time.hour, reminder.time.minute));
//   }
//
//   Future<void> pickDateTime() async {
//     final date = await showDatePicker(
//       context: context,
//       initialDate: selectedDay ?? DateTime.now(),
//       firstDate: DateTime(2020),
//       lastDate: DateTime(2030),
//     );
//     if (date == null) return;
//
//     // Use current context for showTimePicker
//     final time = await showTimePicker(
//       context: context,
//       initialTime: selectedTime ?? TimeOfDay.now(),
//     );
//     if (time == null) return;
//
//     selectedDay = date;
//     selectedTime = time;
//     dateTime.text = DateFormat(timeFormat)
//         .format(DateTime(date.year, date.month, date.day, time.hour, time.minute));
//   }
//
//   // Helper method to build text fields
//   Widget _buildField(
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
//         Text(label, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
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
//           validator: validate
//               ? (v) => v == null || v.isEmpty ? 'Enter $label' : null
//               : null,
//         ),
//       ],
//     );
//   }
//
//   showDialog(
//     context: context,
//     builder: (BuildContext dialogContext) => Dialog( // Use dialogContext for navigation
//       insetPadding: const EdgeInsets.all(16),
//       backgroundColor: Colors.white,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       child: SizedBox(
//         height: MediaQuery.of(context).size.height * 0.8,
//         child: Column(
//           children: [
//             // Title
//             Padding(
//               padding: const EdgeInsets.all(16),
//               child: Text(
//                 reminder != null ? 'Edit Reminder' : 'Add Leads',
//                 style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),
//               ),
//             ),
//
//             // Scrollable form
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Form(
//                   key: formKey,
//                   child: Column(
//                     children: [
//                       _buildField("Name", name, prefixIcon: const Icon(CupertinoIcons.person, color: Colors.blueAccent), validate: true),
//                       const SizedBox(height: 10),
//                       _buildField("Designation", designation, prefixIcon: const Icon(CupertinoIcons.briefcase, color: Colors.blueAccent)),
//                       const SizedBox(height: 10),
//                       _buildField("Company", company, prefixIcon: const Icon(CupertinoIcons.building_2_fill, color: Colors.blueAccent)),
//                       const SizedBox(height: 10),
//                       _buildField("Email", email, keyboardType: TextInputType.emailAddress, prefixIcon: const Icon(CupertinoIcons.mail, color: Colors.blueAccent)),
//                       const SizedBox(height: 10),
//                       _buildField("Phone", phone, keyboardType: TextInputType.phone, prefixIcon: const Icon(CupertinoIcons.phone, color: Colors.blueAccent), validate: true),
//                       const SizedBox(height: 10),
//                       _buildField("Business", business, prefixIcon: const Icon(CupertinoIcons.chart_bar_square_fill, color: Colors.blueAccent)),
//                       const SizedBox(height: 10),
//                       _buildField("Location", location, prefixIcon: const Icon(CupertinoIcons.location_solid, color: Colors.blueAccent)),
//                       const SizedBox(height: 10),
//
//                       // Industry dropdown
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text("Industry", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
//                           const SizedBox(height: 6),
//                           // Industry dropdown
//                           DropdownButtonFormField<String>(
//                             value: selectedIndustry,
//                             items: const [
//                               DropdownMenuItem(value: 'IT', child: Text('IT')),
//                               DropdownMenuItem(value: 'Finance', child: Text('Finance')),
//                               DropdownMenuItem(value: 'Marketing', child: Text('Marketing')),
//                               DropdownMenuItem(value: 'Education', child: Text('Education')),
//                               DropdownMenuItem(value: 'Healthcare', child: Text('Healthcare')),
//                               DropdownMenuItem(value: 'Manufacturing', child: Text('Manufacturing')),
//                             ],
//                             onChanged: (v) { if (v != null) selectedIndustry = v; },
//                             decoration: InputDecoration(
//                               hintText: 'Select Industry',
//                               filled: true,
//                               fillColor: Colors.white,
//                               contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                               enabledBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: const BorderSide(color: Colors.grey), // Grey border
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: const BorderSide(color: Color(0xFFD0D5DD)), // Grey border when focused
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//
//                       // Lead dropdown
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text("Lead", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
//                           const SizedBox(height: 6),
//                           // Lead dropdown
//                           DropdownButtonFormField<String>(
//                             value: selectedLeadType,
//                             items: [
//                               DropdownMenuItem(
//                                 value: 'Cold',
//                                 child: Row(children: const [
//                                   CircleAvatar(radius: 5, backgroundColor: Colors.blue),
//                                   SizedBox(width: 8),
//                                   Text('Cold')
//                                 ]),
//                               ),
//                               DropdownMenuItem(
//                                 value: 'Warm',
//                                 child: Row(children: const [
//                                   CircleAvatar(radius: 5, backgroundColor: Colors.orange),
//                                   SizedBox(width: 8),
//                                   Text('Warm')
//                                 ]),
//                               ),
//                               DropdownMenuItem(
//                                 value: 'Hot',
//                                 child: Row(children: const [
//                                   CircleAvatar(radius: 5, backgroundColor: Colors.red),
//                                   SizedBox(width: 8),
//                                   Text('Hot Leads')
//                                 ]),
//                               ),
//                             ],
//                             onChanged: (v) { if (v != null) selectedLeadType = v; },
//                             decoration: InputDecoration(
//                               hintText: 'Select Lead Type',
//                               filled: true,
//                               fillColor: Colors.white,
//                               contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                               enabledBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: const BorderSide(color: Colors.grey), // Grey border
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: const BorderSide(color: Color(0xFFD0D5DD)), // Grey border when focused
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//
//                       // Date & Time (optional)
//                       _buildField("Select Date & Time", dateTime, readOnly: true, prefixIcon: const Icon(CupertinoIcons.calendar, color: Colors.blueAccent), onTap: pickDateTime),
//                       const SizedBox(height: 20),
//
//                       // Notes
//                       _buildField("Notes", notes, maxLines: 3, prefixIcon: const Icon(CupertinoIcons.doc_text, color: Colors.blueAccent)),
//                       const SizedBox(height: 20),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//
//             // Save & Cancel buttons
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   TextButton(
//                     onPressed: () => Navigator.pop(dialogContext),
//                     child: const Text('Cancel'),
//                   ),
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blueAccent,
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                     ),
//                     onPressed: () async {
//                       if (!formKey.currentState!.validate()) return;
//
//                       final safeDate = selectedDay ?? DateTime.now();
//                       final safeTime = selectedTime ?? TimeOfDay.now();
//
//                       // 🔥 FIX 1: Generate or reuse ID
//                       final int newId = reminder != null
//                           ? reminder.id // Use existing ID for update
//                           : DateTime.now().millisecondsSinceEpoch; // Generate new unique ID for add
//
//                       final newReminder = Reminder(
//                         id: newId, // 🔥 ID field is now correctly set
//                         name: name.text,
//                         designation: designation.text,
//                         company: company.text,
//                         business: business.text,
//                         phone: phone.text,
//                         email: email.text,
//                         location: location.text,
//                         notes: notes.text,
//                         date: safeDate,
//                         time: safeTime,
//                         category: selectedCategory,
//                         industry: selectedIndustry,
//                         leadType: selectedLeadType,
//                       );
//
//                       // 🔥 FIX 2: Call the correct provider method based on mode
//                       if (reminder != null) {
//                         // Update existing reminder
//                         await provider.updateReminder(newReminder);
//                       } else {
//                         // Add new reminder
//                         // Assuming provider.addReminder exists, otherwise use provider.addOrUpdateReminder(newReminder, old: null)
//                         // Since you provided addOrUpdateReminder previously, let's use that for robustness:
//                         await provider.addOrUpdateReminder(newReminder, old: reminder);
//                       }
//
//                       // Call the required onSave callback (Optional, depends on your usage)
//                       onSave(newReminder);
//
//                       if (dialogContext.mounted) Navigator.pop(dialogContext);
//                     },
//                     child: Text(
//                       reminder != null ? 'Save' : 'Save',
//                       style: GoogleFonts.poppins(color: Colors.white),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     ),
//   );
// }

import 'package:intl/intl.dart';

import '../export.dart';

class ReminderFormScreen extends ConsumerStatefulWidget {
  final Reminder? reminder;
  final Function(Reminder reminder) onSave;

  const ReminderFormScreen({super.key, this.reminder, required this.onSave});

  @override
  ConsumerState<ReminderFormScreen> createState() => _ReminderFormScreenState();
}

class _ReminderFormScreenState extends ConsumerState<ReminderFormScreen> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController name;
  late TextEditingController designation;
  late TextEditingController company;
  late TextEditingController business;
  late TextEditingController phone;
  late TextEditingController email;
  late TextEditingController location;
  late TextEditingController notes;
  late TextEditingController dateTime;

  DateTime? selectedDay;
  TimeOfDay? selectedTime;

  String selectedIndustry = "IT";
  String selectedLeadType = "Cold";
  String selectedCategory = "Lead";

  final timeFormat = "MMM dd, yyyy – hh:mm a";

  @override
  void initState() {
    super.initState();

    final r = widget.reminder;

    name = TextEditingController(text: r?.name ?? "");
    designation = TextEditingController(text: r?.designation ?? "");
    company = TextEditingController(text: r?.company ?? "");
    business = TextEditingController(text: r?.business ?? "");
    phone = TextEditingController(text: r?.phone ?? "");
    email = TextEditingController(text: r?.email ?? "");
    location = TextEditingController(text: r?.location ?? "");
    notes = TextEditingController(text: r?.notes ?? "");
    dateTime = TextEditingController();

    selectedDay = r?.date;
    selectedTime = r?.time;
    selectedIndustry = r?.industry ?? "IT";
    selectedLeadType = r?.leadType ?? "Cold";
    selectedCategory = r?.category ?? "Lead";

    if (r != null) {
      dateTime.text = DateFormat(timeFormat).format(
        DateTime(
          r.date.year,
          r.date.month,
          r.date.day,
          r.time.hour,
          r.time.minute,
        ),
      );
    }
  }

  Future<void> pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDay ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (time == null) return;

    selectedDay = date;
    selectedTime = time;

    dateTime.text = DateFormat(
      timeFormat,
    ).format(DateTime(date.year, date.month, date.day, time.hour, time.minute));

    setState(() {});
  }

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
        Text(
          label,
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14),
        ),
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
          validator: validate
              ? (v) => v!.isEmpty ? "Enter $label" : null
              : null,
        ),
      ],
    );
  }

  void saveReminder() async {
    if (!formKey.currentState!.validate()) return;

    final provider = ref.read(reminderControllerProvider.notifier);

    final safeDate = selectedDay ?? DateTime.now();
    final safeTime = selectedTime ?? TimeOfDay.now();

    final newId = widget.reminder != null
        ? widget.reminder!.id
        : DateTime.now().millisecondsSinceEpoch;

    final newReminder = Reminder(
      id: newId,
      name: name.text,
      designation: designation.text,
      company: company.text,
      business: business.text,
      phone: phone.text,
      email: email.text,
      location: location.text,
      notes: notes.text,
      date: safeDate,
      time: safeTime,
      category: selectedCategory,
      industry: selectedIndustry,
      leadType: selectedLeadType,
    );

    if (widget.reminder != null) {
      await provider.updateReminder(newReminder);
    } else {
      await provider.addOrUpdateReminder(newReminder, old: null);
    }

    widget.onSave(newReminder);

    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: CustomAppBar(
          title: widget.reminder != null ? "Edit Reminder" : "Leads Details",
          showBackButton: true,
          center: true,
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                buildField(
                  "Name",
                  name,
                  prefixIcon: const Icon(
                    Icons.person,
                    color: Colors.blueAccent,
                  ),
                  validate: true,
                ),
                const SizedBox(height: 10),

                buildField(
                  "Designation",
                  designation,
                  prefixIcon: const Icon(Icons.work, color: Colors.blueAccent),
                ),
                const SizedBox(height: 10),

                buildField(
                  "Company",
                  company,
                  prefixIcon: const Icon(
                    Icons.business,
                    color: Colors.blueAccent,
                  ),
                ),
                const SizedBox(height: 10),

                buildField(
                  "Email",
                  email,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(Icons.email, color: Colors.blueAccent),
                ),
                const SizedBox(height: 10),

                buildField(
                  "Phone",
                  phone,
                  keyboardType: TextInputType.phone,
                  prefixIcon: const Icon(Icons.phone, color: Colors.blueAccent),
                  validate: true,
                ),
                const SizedBox(height: 10),

                buildField(
                  "Business",
                  business,
                  prefixIcon: const Icon(
                    Icons.bar_chart,
                    color: Colors.blueAccent,
                  ),
                ),
                const SizedBox(height: 10),

                buildField(
                  "Location",
                  location,
                  prefixIcon: const Icon(
                    Icons.location_on,
                    color: Colors.blueAccent,
                  ),
                ),
                const SizedBox(height: 10),

                // Industry Dropdown
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Industry",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<String>(
                      value: selectedIndustry,
                      items: const [
                        DropdownMenuItem(value: 'IT', child: Text('IT')),
                        DropdownMenuItem(
                          value: 'Finance',
                          child: Text('Finance'),
                        ),
                        DropdownMenuItem(
                          value: 'Marketing',
                          child: Text('Marketing'),
                        ),
                        DropdownMenuItem(
                          value: 'Education',
                          child: Text('Education'),
                        ),
                        DropdownMenuItem(
                          value: 'Healthcare',
                          child: Text('Healthcare'),
                        ),
                        DropdownMenuItem(
                          value: 'Manufacturing',
                          child: Text('Manufacturing'),
                        ),
                      ],
                      onChanged: (v) => setState(() => selectedIndustry = v!),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0D5DD),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Lead Dropdown
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Lead",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<String>(
                      value: selectedLeadType,
                      items: const [
                        DropdownMenuItem(value: 'Cold', child: Text('Cold')),
                        DropdownMenuItem(value: 'Warm', child: Text('Warm')),
                        DropdownMenuItem(
                          value: 'Hot',
                          child: Text('Hot Leads'),
                        ),
                      ],
                      onChanged: (v) => setState(() => selectedLeadType = v!),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFFD0D5DD),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                buildField(
                  "Select Date & Time",
                  dateTime,
                  readOnly: true,
                  prefixIcon: const Icon(
                    Icons.calendar_today,
                    color: Colors.blueAccent,
                  ),
                  onTap: pickDateTime,
                ),
                const SizedBox(height: 20),

                buildField(
                  "Notes",
                  notes,
                  maxLines: 3,
                  prefixIcon: const Icon(Icons.note, color: Colors.blueAccent),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Cancel Button
                    SizedBox(
                      width: 150.44,
                      height: 40,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: Colors.blueAccent,
                            width: 1,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          "Cancel",
                          style: GoogleFonts.poppins(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Save Button
                    SizedBox(
                      width: 150.44,
                      height: 40,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: saveReminder,
                        child: Text(
                          "Save",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
