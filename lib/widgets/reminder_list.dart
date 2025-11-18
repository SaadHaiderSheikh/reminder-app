import 'package:flutter/material.dart';
import 'package:flutter_app/model/reminder_model.dart';
import 'package:flutter_app/widgets/reminder_detail_dialogue.dart';
import 'package:flutter_app/widgets/form_dialog.dart';
import 'package:flutter_app/widgets/utlis/app_spacing.dart';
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
    var filtered = list
        .where((r) =>
    r.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
        r.company.toLowerCase().contains(searchQuery.toLowerCase()) ||
        r.email.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    if (selectedCategoryFilter.isNotEmpty) {
      filtered =
          filtered.where((r) => r.category == selectedCategoryFilter).toList();
    }

    return filtered;
  }

  /// 🔹 Map lead status to colors dynamically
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
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            leading: CircleAvatar(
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
                Row(
                  children: [
                    // 🔹 Small colored dot for lead status
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _getStatusColor(r.leadStatus ?? ''),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      r.leadStatus?.isNotEmpty == true
                          ? r.leadStatus!
                          : 'Unknown',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: _getStatusColor(r.leadStatus ?? ''),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {},
                  child: Image.asset(
                    'assets/icons/whatsapp.png',
                    width: 20,
                    height: 20,
                  ),
                ),
                const SizedBox(width: 8),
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
                const SizedBox(width: 8),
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
                const SizedBox(width: 8),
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
