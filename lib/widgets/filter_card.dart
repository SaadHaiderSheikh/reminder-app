import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FilterCard extends StatefulWidget {
  final List<String> industries;
  final List<String> businesses;
  final List<String> leadStatuses;
  final Function({
  String? industry,
  String? business,
  String? leadStatus,
  DateTime? fromDate,
  TimeOfDay? fromTime,
  DateTime? toDate,
  TimeOfDay? toTime,
  }) onApply;
  final VoidCallback onCancel;

  const FilterCard({
    Key? key,
    required this.industries,
    required this.businesses,
    required this.leadStatuses,
    required this.onApply,
    required this.onCancel,
  }) : super(key: key);

  @override
  State<FilterCard> createState() => _FilterCardState();
}

class _FilterCardState extends State<FilterCard> {
  String? selectedIndustry;
  String? selectedBusiness;
  String? selectedLeadStatus;
  DateTime? fromDate;
  TimeOfDay? fromTime;
  DateTime? toDate;
  TimeOfDay? toTime;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 301,
      height: 350,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Industry
          Text('Industry',
              style: GoogleFonts.montserrat(
                  fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          _buildDropdown(
            value: selectedIndustry,
            items: widget.industries,
            onChanged: (val) => setState(() => selectedIndustry = val),
          ),
          const SizedBox(height: 8),

          // 🔹 Business
          Text('Business',
              style: GoogleFonts.montserrat(
                  fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          _buildDropdown(
            value: selectedBusiness,
            items: widget.businesses,
            onChanged: (val) => setState(() => selectedBusiness = val),
          ),
          const SizedBox(height: 8),

          // 🔹 Lead Status
          Text('Lead Status',
              style: GoogleFonts.montserrat(
                  fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          _buildDropdown(
            value: selectedLeadStatus,
            items: widget.leadStatuses,
            onChanged: (val) => setState(() => selectedLeadStatus = val),
          ),
          const SizedBox(height: 8),
          Text('Date & Time',
              style: GoogleFonts.montserrat(
                  fontSize: 14, fontWeight: FontWeight.w600)),
          // 🔹 Date & Time Rows
          Row(
            children: [
              Expanded(
                  child: _buildDatePicker(
                      'From Date', fromDate, (date) => setState(() => fromDate = date))),
              const SizedBox(width: 8),
              Expanded(
                  child: _buildTimePicker(
                      'From Time', fromTime, (time) => setState(() => fromTime = time))),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                  child: _buildDatePicker(
                      'To Date', toDate, (date) => setState(() => toDate = date))),
              const SizedBox(width: 8),
              Expanded(
                  child: _buildTimePicker(
                      'To Time', toTime, (time) => setState(() => toTime = time))),
            ],
          ),

          const Spacer(),

          // 🔹 Buttons Row
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: widget.onCancel,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  child: Text('Cancel',
                      style: GoogleFonts.montserrat(
                          fontSize: 11, fontWeight: FontWeight.w500)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    widget.onApply(
                      industry: selectedIndustry,
                      business: selectedBusiness,
                      leadStatus: selectedLeadStatus,
                      fromDate: fromDate,
                      fromTime: fromTime,
                      toDate: toDate,
                      toTime: toTime,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  child: Text('Apply',
                      style: GoogleFonts.montserrat(
                        color: Colors.white,
                          fontSize: 11, fontWeight: FontWeight.w500)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      width: 280,
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.grey.shade400, width: 1),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: const Text('Select'),
          items: items
              .map((e) => DropdownMenuItem(
            value: e,
            child: Text(
              e,
              style: GoogleFonts.montserrat(
                  fontSize: 11, fontWeight: FontWeight.w500),
            ),
          ))
              .toList(),
          onChanged: onChanged,
          isExpanded: true,
          style: GoogleFonts.montserrat(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildDatePicker(
      String label, DateTime? date, Function(DateTime) onSelected) {
    return GestureDetector(
      onTap: () async {
        final selected = await showDatePicker(
          context: context,
          initialDate: date ?? DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (selected != null) onSelected(selected);
      },
      child: Container(
        width: 280,
        height: 26,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.grey.shade400, width: 1),
        ),
        alignment: Alignment.centerLeft,
        child: Text(
          date != null ? '${date.day}/${date.month}/${date.year}' : label,
          style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _buildTimePicker(
      String label, TimeOfDay? time, Function(TimeOfDay) onSelected) {
    return GestureDetector(
      onTap: () async {
        final selected =
        await showTimePicker(context: context, initialTime: time ?? TimeOfDay.now());
        if (selected != null) onSelected(selected);
      },
      child: Container(
        width: 280,
        height: 26,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.grey.shade400, width: 1),
        ),
        alignment: Alignment.centerLeft,
        child: Text(
          time != null ? time.format(context) : label,
          style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
