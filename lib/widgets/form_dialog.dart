import 'package:flutter/material.dart';
import 'package:flutter_app/model/reminder_model.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

void showReminderFormDialog(BuildContext context, {Reminder? reminder}) {
  final provider = Provider.of<ReminderProvider>(context, listen: false);
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController(text: reminder?.name ?? '');
  final designation = TextEditingController(text: reminder?.designation ?? '');
  final company = TextEditingController(text: reminder?.company ?? '');
  final phone = TextEditingController(text: reminder?.phone ?? '');
  final email = TextEditingController(text: reminder?.email ?? '');
  final location = TextEditingController(text: reminder?.location ?? '');
  final notes = TextEditingController(text: reminder?.notes ?? '');
  final dateTime = TextEditingController();

  DateTime? selectedDay = reminder?.date;
  TimeOfDay? selectedTime = reminder?.time;
  String selectedCategory = reminder?.category ?? 'Lead';
  const timeFormat = "MMM dd, yyyy – hh:mm a";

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
    final formatted = DateFormat(timeFormat)
        .format(DateTime(date.year, date.month, date.day, time.hour, time.minute));
    dateTime.text = formatted;
  }

  showDialog(
    context: context,
    builder: (_) => Dialog(
      insetPadding: const EdgeInsets.all(16),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              Text(reminder != null ? 'Edit Reminder' : 'Add Reminder',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20)),
              const SizedBox(height: 10),
              _buildTextField(name, 'Name'),
              const SizedBox(height: 10),
              _buildTextField(designation, 'Designation'),
              const SizedBox(height: 10),
              _buildTextField(company, 'Company'),
              const SizedBox(height: 10),
              _buildTextField(phone, 'Phone', keyboardType: TextInputType.phone),
              const SizedBox(height: 10),
              _buildTextField(email, 'Email', keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 10),
              _buildTextField(location, 'Location'),
              const SizedBox(height: 10),
              _buildTextField(notes, 'Notes', maxLines: 2),
              const SizedBox(height: 10),
              TextFormField(
                controller: dateTime,
                readOnly: true,
                onTap: pickDateTime,
                decoration: InputDecoration(
                  labelText: 'Select Date & Time',
                  suffixIcon: const Icon(Icons.calendar_today, color: Colors.amber),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (v) => v == null || v.isEmpty ? 'Pick date & time' : null,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: selectedCategory,
                items: const [
                  DropdownMenuItem(value: 'Lead', child: Text('Lead')),
                  DropdownMenuItem(value: 'Follow Up', child: Text('Follow Up')),
                  DropdownMenuItem(value: 'Closed', child: Text('Closed')),
                ],
                onChanged: (v) => selectedCategory = v!,
                decoration: InputDecoration(
                  labelText: 'Category',
                  filled: true,
                  fillColor: Colors.white, // 🔹 White background like text fields
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.grey, width: 1),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.grey, width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(width: 1),
                  ),
                ),
                dropdownColor: Colors.white, // 🔹 Dropdown background
                icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel')),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () async {
                      if (!formKey.currentState!.validate()) return;
                      final safeDate = selectedDay ?? DateTime.now();
                      final safeTime = selectedTime ?? TimeOfDay.now();

                      final newR = Reminder(
                        name: name.text,
                        designation: designation.text,
                        company: company.text,
                        phone: phone.text,
                        email: email.text,
                        location: location.text,
                        notes: notes.text,
                        date: safeDate,
                        time: safeTime,
                        category: selectedCategory,
                      );

                      await provider.addOrUpdateReminder(newR, old: reminder);
                      if (context.mounted) Navigator.pop(context);
                    },
                    child: Text(reminder != null ? 'Save' : 'Add',
                        style: GoogleFonts.poppins(color: Colors.black)),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    ),
  );
}

Widget _buildTextField(TextEditingController c, String label,
    {TextInputType keyboardType = TextInputType.text, int maxLines = 1}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: TextFormField(
      controller: c,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: (v) => v == null || v.isEmpty ? 'Enter $label' : null,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
