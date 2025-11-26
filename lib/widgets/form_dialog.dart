import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/model/reminder_model.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/widgets/utlis/custom_textfield.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

void showReminderFormDialog(
    BuildContext context, {
      Reminder? reminder, // Existing reminder if in edit mode
      required Null Function(Reminder reminder) onSave, // onSave function signature changed
    }) {
  final provider = Provider.of<ReminderProvider>(context, listen: false);
  final formKey = GlobalKey<FormState>();

  // Initialize controllers and state variables
  final name = TextEditingController(text: reminder?.name ?? '');
  final designation = TextEditingController(text: reminder?.designation ?? '');
  final company = TextEditingController(text: reminder?.company ?? '');
  final business = TextEditingController(text: reminder?.business ?? '');
  final phone = TextEditingController(text: reminder?.phone ?? '');
  final email = TextEditingController(text: reminder?.email ?? '');
  final location = TextEditingController(text: reminder?.location ?? '');
  final notes = TextEditingController(text: reminder?.notes ?? '');
  final dateTime = TextEditingController();

  DateTime? selectedDay = reminder?.date;
  TimeOfDay? selectedTime = reminder?.time;
  // Initialize dropdowns with existing values or defaults
  String selectedCategory = reminder?.category ?? 'Lead';
  String selectedIndustry = reminder?.industry ?? 'IT';
  String selectedLeadType = reminder?.leadType ?? 'Cold';

  const timeFormat = "MMM dd, yyyy – hh:mm a";

  // Initialize dateTime text field if reminder exists
  if (reminder != null) {
    dateTime.text = DateFormat(timeFormat)
        .format(DateTime(reminder.date.year, reminder.date.month, reminder.date.day, reminder.time.hour, reminder.time.minute));
  }

  Future<void> pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDay ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date == null) return;

    // Use current context for showTimePicker
    final time = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (time == null) return;

    selectedDay = date;
    selectedTime = time;
    dateTime.text = DateFormat(timeFormat)
        .format(DateTime(date.year, date.month, date.day, time.hour, time.minute));
  }

  // Helper method to build text fields
  Widget _buildField(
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
        Text(label, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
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
              ? (v) => v == null || v.isEmpty ? 'Enter $label' : null
              : null,
        ),
      ],
    );
  }

  showDialog(
    context: context,
    builder: (BuildContext dialogContext) => Dialog( // Use dialogContext for navigation
      insetPadding: const EdgeInsets.all(16),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          children: [
            // Title
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                reminder != null ? 'Edit Reminder' : 'Add Reminder',
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),

            // Scrollable form
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      _buildField("Name", name, prefixIcon: const Icon(CupertinoIcons.person, color: Colors.blueAccent), validate: true),
                      const SizedBox(height: 10),
                      _buildField("Designation", designation, prefixIcon: const Icon(CupertinoIcons.briefcase, color: Colors.blueAccent)),
                      const SizedBox(height: 10),
                      _buildField("Company", company, prefixIcon: const Icon(CupertinoIcons.building_2_fill, color: Colors.blueAccent)),
                      const SizedBox(height: 10),
                      _buildField("Email", email, keyboardType: TextInputType.emailAddress, prefixIcon: const Icon(CupertinoIcons.mail, color: Colors.blueAccent)),
                      const SizedBox(height: 10),
                      _buildField("Phone", phone, keyboardType: TextInputType.phone, prefixIcon: const Icon(CupertinoIcons.phone, color: Colors.blueAccent), validate: true),
                      const SizedBox(height: 10),
                      _buildField("Business", business, prefixIcon: const Icon(CupertinoIcons.chart_bar_square_fill, color: Colors.blueAccent)),
                      const SizedBox(height: 10),
                      _buildField("Location", location, prefixIcon: const Icon(CupertinoIcons.location_solid, color: Colors.blueAccent)),
                      const SizedBox(height: 10),

                      // Industry dropdown
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Industry", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
                          const SizedBox(height: 6),
                          // Industry dropdown
                          DropdownButtonFormField<String>(
                            value: selectedIndustry,
                            items: const [
                              DropdownMenuItem(value: 'IT', child: Text('IT')),
                              DropdownMenuItem(value: 'Finance', child: Text('Finance')),
                              DropdownMenuItem(value: 'Marketing', child: Text('Marketing')),
                              DropdownMenuItem(value: 'Education', child: Text('Education')),
                              DropdownMenuItem(value: 'Healthcare', child: Text('Healthcare')),
                              DropdownMenuItem(value: 'Manufacturing', child: Text('Manufacturing')),
                            ],
                            onChanged: (v) { if (v != null) selectedIndustry = v; },
                            decoration: InputDecoration(
                              hintText: 'Select Industry',
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Colors.grey), // Grey border
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Color(0xFFD0D5DD)), // Grey border when focused
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Lead dropdown
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Lead", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
                          const SizedBox(height: 6),
                          // Lead dropdown
                          DropdownButtonFormField<String>(
                            value: selectedLeadType,
                            items: [
                              DropdownMenuItem(
                                value: 'Cold',
                                child: Row(children: const [
                                  CircleAvatar(radius: 5, backgroundColor: Colors.blue),
                                  SizedBox(width: 8),
                                  Text('Cold')
                                ]),
                              ),
                              DropdownMenuItem(
                                value: 'Warm',
                                child: Row(children: const [
                                  CircleAvatar(radius: 5, backgroundColor: Colors.orange),
                                  SizedBox(width: 8),
                                  Text('Warm')
                                ]),
                              ),
                              DropdownMenuItem(
                                value: 'Hot',
                                child: Row(children: const [
                                  CircleAvatar(radius: 5, backgroundColor: Colors.red),
                                  SizedBox(width: 8),
                                  Text('Hot Leads')
                                ]),
                              ),
                            ],
                            onChanged: (v) { if (v != null) selectedLeadType = v; },
                            decoration: InputDecoration(
                              hintText: 'Select Lead Type',
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Colors.grey), // Grey border
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(color: Color(0xFFD0D5DD)), // Grey border when focused
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Date & Time (optional)
                      _buildField("Select Date & Time", dateTime, readOnly: true, prefixIcon: const Icon(CupertinoIcons.calendar, color: Colors.blueAccent), onTap: pickDateTime),
                      const SizedBox(height: 20),

                      // Notes
                      _buildField("Notes", notes, maxLines: 3, prefixIcon: const Icon(CupertinoIcons.doc_text, color: Colors.blueAccent)),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),

            // Save & Cancel buttons
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () async {
                      if (!formKey.currentState!.validate()) return;

                      final safeDate = selectedDay ?? DateTime.now();
                      final safeTime = selectedTime ?? TimeOfDay.now();

                      // 🔥 FIX 1: Generate or reuse ID
                      final int newId = reminder != null
                          ? reminder.id // Use existing ID for update
                          : DateTime.now().millisecondsSinceEpoch; // Generate new unique ID for add

                      final newReminder = Reminder(
                        id: newId, // 🔥 ID field is now correctly set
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

                      // 🔥 FIX 2: Call the correct provider method based on mode
                      if (reminder != null) {
                        // Update existing reminder
                        await provider.updateReminder(newReminder);
                      } else {
                        // Add new reminder
                        // Assuming provider.addReminder exists, otherwise use provider.addOrUpdateReminder(newReminder, old: null)
                        // Since you provided addOrUpdateReminder previously, let's use that for robustness:
                        await provider.addOrUpdateReminder(newReminder, old: reminder);
                      }

                      // Call the required onSave callback (Optional, depends on your usage)
                      onSave(newReminder);

                      if (dialogContext.mounted) Navigator.pop(dialogContext);
                    },
                    child: Text(
                      reminder != null ? 'Save' : 'Add',
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}