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
  DateTime? toDate,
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
  DateTime? toDate;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        width: 301,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // Ensure it takes minimum height
          children: [
            Center(
              child: SizedBox(
                width: 153,
                height: 20,
                child: Text(
                  'Filters',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            Text('Industry', style: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            _buildDropdown(widget.industries, selectedIndustry, (val) => setState(() => selectedIndustry = val)),
            const SizedBox(height: 8),

            Text('Business', style: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            _buildDropdown(widget.businesses, selectedBusiness, (val) => setState(() => selectedBusiness = val)),
            const SizedBox(height: 8),

            Text('Lead Status', style: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            _buildLeadStatusDropdown(),
            const SizedBox(height: 8),

            Text('Date', style: GoogleFonts.montserrat(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: _buildDatePicker('From Date', fromDate, (date) => setState(() => fromDate = date)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildDatePicker('To Date', toDate, (date) => setState(() => toDate = date)),
                ),
              ],
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: widget.onCancel, // replace with your callback
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade500, // simple red
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    child: Text(
                      'Cancel', // or your button text
                      style: GoogleFonts.montserrat(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Colors.white, // white text for contrast
                      ),
                    ),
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
                        toDate: toDate,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                    child: Text('Apply', style: GoogleFonts.montserrat(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500)),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(List<String> items, String? value, Function(String?) onChanged) {
    return Container(
      width: 280,
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.grey.shade400, width: 1)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text('Select', style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.grey[600])),
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w500)))).toList(),
          onChanged: onChanged,
          isExpanded: true,
        ),
      ),
    );
  }

  Widget _buildLeadStatusDropdown() {
    final statusColors = {'Hot': Colors.red, 'Warm': Colors.orange, 'Cold': Colors.blue};
    return Container(
      width: 280,
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.grey.shade400, width: 1)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedLeadStatus,
          hint: Text('Select', style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.grey[600])),
          items: widget.leadStatuses.map((status) {
            return DropdownMenuItem(
              value: status,
              child: Row(
                children: [
                  Container(width: 8, height: 8, margin: const EdgeInsets.only(right: 8), decoration: BoxDecoration(color: statusColors[status] ?? Colors.grey, shape: BoxShape.circle)),
                  Text(status, style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w500)),
                ],
              ),
            );
          }).toList(),
          onChanged: (val) => setState(() => selectedLeadStatus = val),
          isExpanded: true,
        ),
      ),
    );
  }

  Widget _buildDatePicker(String label, DateTime? date, Function(DateTime) onSelected) {
    return GestureDetector(
      onTap: () async {
        final selected = await showDatePicker(context: context, initialDate: date ?? DateTime.now(), firstDate: DateTime(2000), lastDate: DateTime(2100));
        if (selected != null) onSelected(selected);
      },
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), border: Border.all(color: Colors.grey.shade400, width: 1)),
        alignment: Alignment.centerLeft,
        child: Text(date != null ? '${date.day}/${date.month}/${date.year}' : label, style: GoogleFonts.montserrat(fontSize: 11, fontWeight: FontWeight.w500)),
      ),
    );
  }
}