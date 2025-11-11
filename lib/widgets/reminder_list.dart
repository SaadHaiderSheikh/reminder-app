import 'package:flutter/material.dart';
import 'package:flutter_app/model/reminder_model.dart';
import 'package:flutter_app/widgets/reminder_detail_dialogue.dart';
import 'package:flutter_app/widgets/form_dialog.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:flutter_app/provider/reminder_provider.dart';

class ReminderListWidget extends StatelessWidget {
  final String selectedCategoryFilter;
  final String searchQuery;
  final List<Reminder>? remindersOverride;

  const ReminderListWidget({
    super.key,
    required this.selectedCategoryFilter,
    required this.searchQuery,
    this.remindersOverride,
  });

  List<Reminder> _filtered(List<Reminder> list) {
    var filtered = list.where((r) =>
    r.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
        r.company.toLowerCase().contains(searchQuery.toLowerCase()) ||
        r.email.toLowerCase().contains(searchQuery.toLowerCase())
    ).toList();

    if (selectedCategoryFilter.isNotEmpty) {
      filtered = filtered.where((r) => r.category == selectedCategoryFilter).toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ReminderProvider>(context);
    final reminders = remindersOverride ?? provider.reminders;
    final filteredReminders = _filtered(reminders);

    if (filteredReminders.isEmpty) {
      return Center(
        child: Text(
          'No reminders found.',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(color: Colors.grey[700]),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: filteredReminders.length,
      itemBuilder: (_, index) {
        final r = filteredReminders[index];

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage('assets/images/avatar.jpg'), // Default avatar
            ),
            title: Text(
              r.name,
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(
              r.company,
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[700]),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () => showReminderFormDialog(
                    context,
                    reminder: r,
                    onSave: (reminder) {},
                  ),
                  child: Image.asset(
                    'assets/icons/call.png',
                    width: 20,
                    height: 20,
                  ),
                ),
                GestureDetector(
                  onTap: () => showReminderFormDialog(
                    context,
                    reminder: r,
                    onSave: (reminder) {},
                  ),
                  child: Image.asset(
                    'assets/icons/edit.png',
                    width: 20,
                    height: 20,
                  ),
                ),
                GestureDetector(
                  onTap: () => provider.deleteReminder(r),
                  child: Image.asset(
                    'assets/icons/delet.png',
                    width: 20,
                    height: 20,
                  ),
                ),
              ],
            ),

            onTap: () => showReminderDetailsDialog(context, r),
          ),
        );
      },
    );
  }
}
