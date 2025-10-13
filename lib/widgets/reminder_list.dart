import 'package:flutter/material.dart';
import 'package:flutter_app/model/reminder_model.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/widgets/form_dialog.dart';
import 'package:flutter_app/widgets/reminder_detail_dialogue.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ReminderListWidget extends StatelessWidget {
  final String selectedCategoryFilter;
  final String searchQuery;
  final String timeFormat;
  const ReminderListWidget({
    super.key,
    required this.selectedCategoryFilter,
    required this.searchQuery,
    required this.timeFormat,
  });

  List<Reminder> _filtered(List<Reminder> list) => list
      .where((r) =>
          r.category == selectedCategoryFilter &&
          (r.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
              r.company.toLowerCase().contains(searchQuery.toLowerCase()) ||
              r.email.toLowerCase().contains(searchQuery.toLowerCase()) ||
              r.notes.toLowerCase().contains(searchQuery.toLowerCase())))
      .toList();

  Map<String, List<Reminder>> _groupByName(List<Reminder> list) {
    final Map<String, List<Reminder>> grouped = {};
    for (var r in list) {
      grouped.putIfAbsent(r.name, () => []).add(r);
    }
    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ReminderProvider>(context);
    final reminders = provider.reminders;
    final grouped = _groupByName(_filtered(reminders));

    if (grouped.isEmpty) {
      return Center(
        child: Text(
          'No ${selectedCategoryFilter.toLowerCase()} reminders.\nTap + to add one!',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(color: Colors.grey[700]),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(10),
      children: grouped.entries.map((entry) {
        final name = entry.key;
        final items = entry.value;
        final base = items.first;

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: Colors.black, // Border color
              width: 0.5, // Border width
            ),
          ),
          elevation: 1.5,
          child:Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 16),
              title: Text(
                '$name (${items.length})',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                base.company,
                style: GoogleFonts.poppins(fontSize: 13),
              ),
              children: items.map((r) {
                final dt = DateTime(
                  r.date.year,
                  r.date.month,
                  r.date.day,
                  r.time.hour,
                  r.time.minute,
                );
                final formatted = DateFormat(timeFormat).format(dt);
                return ListTile(
                  title: Text(
                    formatted,
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                  subtitle: Text(
                    r.notes,
                    style: GoogleFonts.poppins(fontSize: 13),
                  ),
                  onTap: () => showReminderDetailsDialog(context, r),
                  trailing: Wrap(
                    spacing: 6,
                    children: [
                      IconButton(
                        onPressed: () => showReminderFormDialog(context, reminder: r),
                        icon: const Icon(Icons.edit, color: Colors.blue),
                      ),
                      IconButton(
                        onPressed: () => provider.deleteReminder(r),
                        icon: const Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        );
      }).toList(),
    );
  }
}
