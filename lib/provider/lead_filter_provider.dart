import 'package:flutter/material.dart';
import '../model/reminder_model.dart';

class LeadFilterProvider with ChangeNotifier {
  String? selectedIndustry;
  String? selectedBusiness;
  String? selectedLeadStatus;
  DateTime? fromDate;
  DateTime? toDate;

  // Set filters and notify listeners
  void setFilters({
    String? industry,
    String? business,
    String? leadStatus,
    DateTime? fromDate,
    DateTime? toDate,
  }) {
    selectedIndustry = industry;
    selectedBusiness = business;
    selectedLeadStatus = leadStatus;
    this.fromDate = fromDate;
    this.toDate = toDate;
    notifyListeners();
  }

  // Filter a list of reminders
  List<Reminder> filterReminders(List<Reminder> reminders) {
    return reminders.where((r) {
      bool matchesIndustry = selectedIndustry == null || selectedIndustry!.isEmpty || r.industry == selectedIndustry;
      bool matchesBusiness = selectedBusiness == null || selectedBusiness!.isEmpty || r.business == selectedBusiness;
      bool matchesLeadStatus = selectedLeadStatus == null || selectedLeadStatus!.isEmpty || r.leadStatus == selectedLeadStatus;

      bool matchesFromDate = fromDate == null || (r.date != null && !r.date!.isBefore(fromDate!));
      bool matchesToDate = toDate == null || (r.date != null && !r.date!.isAfter(toDate!));

      return matchesIndustry && matchesBusiness && matchesLeadStatus && matchesFromDate && matchesToDate;
    }).toList();
  }

  // Optional: clear filters
  void clearFilters() {
    selectedIndustry = null;
    selectedBusiness = null;
    selectedLeadStatus = null;
    fromDate = null;
    toDate = null;
    notifyListeners();
  }
}
