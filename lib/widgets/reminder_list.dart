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
  final List<Reminder>? remindersOverride; // This list comes ALREADY filtered by LeadFilterProvider

  const ReminderListWidget({
    super.key,
    required this.selectedCategoryFilter,
    required this.searchQuery,
    this.remindersOverride,
  });

  // Yeh function ab sirf Search Query aur Category Filter lagayega.
  // Industry, Status, Date filters pehle hi LeadScreen mein apply ho chuke hain.
  List<Reminder> _filtered(List<Reminder> list) {
    var filtered = list
        .where((r) =>
    // 1. Search Filter (Case-insensitive)
    r.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
        r.company.toLowerCase().contains(searchQuery.toLowerCase()) ||
        // Assuming r.email is defined in your Reminder model
        (r.email?.toLowerCase().contains(searchQuery.toLowerCase()) ?? false))
        .toList();

    // 2. Category Filter (Agar LeadScreen se koi category filter aata hai)
    // 'Lead' screen par 'Lead' category filter hoga
    if (selectedCategoryFilter.isNotEmpty && selectedCategoryFilter != 'All') {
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
        return Colors.green; // Default color
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. IMPROVEMENT: Agar filtered list (remindersOverride) available hai, toh listen: false use karein.
    // Taki jab sirf reminder data update ho, toh yeh widget bina zarurat ke rebuild na ho.
    final provider = Provider.of<ReminderProvider>(context, listen: remindersOverride == null);

    // Yahan pehle LeadFilterProvider se aayi hui list ko use karein
    final reminders = remindersOverride ?? provider.reminders;

    // Phir is list par local Search aur Category filter lagayein
    final filteredReminders = _filtered(reminders);

    if (filteredReminders.isEmpty) {
      return Center(
        child: Text(
          'No leads found matching current filters.',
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
            leading: const CircleAvatar( // Removed hardcoded AssetImage path, use const
              radius: 25,
              // If you need asset: backgroundImage: AssetImage('assets/images/avatar.jpg'),
              backgroundImage: AssetImage('assets/images/avatar.jpg',),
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
                // WhatsApp
                GestureDetector(
                  onTap: () { /* Handle WhatsApp */ },
                  child: Image.asset(
                    'assets/icons/whatsapp.png',
                    width: 20,
                    height: 20,
                  ),
                ),
                const SizedBox(width: 8),
                // Call (Assuming it opens dialer or form)
                GestureDetector(
                  onTap: () { /* Handle Call */ },
                  child: Image.asset(
                    'assets/icons/call.png',
                    width: 20,
                    height: 20,
                  ),
                ),
                const SizedBox(width: 8),
                // Edit / Form Dialog
                GestureDetector(
                  onTap: () => showReminderFormDialog(
                    context,
                    reminder: r,
                    // 2. IMPROVEMENT: onSave logic added to update provider
                    onSave: (updatedReminder) {
                      provider.updateReminder(updatedReminder);
                    },
                  ),
                  child: Image.asset(
                    'assets/icons/edit.png',
                    width: 20,
                    height: 20,
                  ),
                ),
                const SizedBox(width: 8),
                // Delete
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