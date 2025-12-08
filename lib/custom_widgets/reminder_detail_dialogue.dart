import 'package:intl/intl.dart';

import '../export.dart';

void showReminderDetailsDialog(BuildContext context, Reminder r) {
  final formatted = DateFormat("MMM dd, yyyy – hh:mm a").format(
    DateTime(r.date.year, r.date.month, r.date.day, r.time.hour, r.time.minute),
  );

  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      title: Text(
        r.name,
        style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('📅 $formatted'),
            const SizedBox(height: 8),
            Text('🏢 Company: ${r.company}'),
            Text('💼 Designation: ${r.designation}'),
            Text('📞 Phone: ${r.phone}'),
            Text('📧 Email: ${r.email}'),
            Text('📍 Location: ${r.location}'),
            const SizedBox(height: 8),
            Text(
              '📝 Notes: ${r.notes}',
              style: GoogleFonts.poppins(fontSize: 14),
            ),
            const SizedBox(height: 8),
            Text('🏷 Category: ${r.category}'),
            const SizedBox(height: 8),
            // 🔹 Industry
            Text(
              "🏭 Industry: ${r.industry}",
              style: GoogleFonts.poppins(fontSize: 14),
            ),
            const SizedBox(height: 8),
            // 🔹 Lead Status
            Text(
              "🔥 Lead Status: ${r.leadType}",
              style: GoogleFonts.poppins(fontSize: 14),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close', style: TextStyle(color: Colors.black)),
        ),
      ],
    ),
  );
}
