import '../model/reminder_model.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'lead_filter_provider.g.dart';

@riverpod
class LeadFilterController extends _$LeadFilterController {
  String? selectedIndustry;
  String? selectedBusiness;
  String? selectedLeadStatus;
  DateTime? fromDate;
  DateTime? toDate;

  @override
  Map<String, dynamic> build() {
    return {}; // Return empty filter state
  }

  // Set filters and update state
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

    // Update state with current filters
    state = {
      'industry': selectedIndustry,
      'business': selectedBusiness,
      'leadStatus': selectedLeadStatus,
      'fromDate': fromDate,
      'toDate': toDate,
    };
  }

  // Filter a list of reminders
  List<Reminder> filterReminders(List<Reminder> reminders) {
    return reminders.where((r) {
      bool matchesIndustry =
          selectedIndustry == null ||
          selectedIndustry!.isEmpty ||
          r.industry == selectedIndustry;

      bool matchesBusiness =
          selectedBusiness == null ||
          selectedBusiness!.isEmpty ||
          r.business == selectedBusiness;

      bool matchesLeadStatus =
          selectedLeadStatus == null ||
          selectedLeadStatus!.isEmpty ||
          r.leadStatus == selectedLeadStatus;

      bool matchesFromDate = fromDate == null || (!r.date.isBefore(fromDate!));

      bool matchesToDate = toDate == null || (!r.date.isAfter(toDate!));

      return matchesIndustry &&
          matchesBusiness &&
          matchesLeadStatus &&
          matchesFromDate &&
          matchesToDate;
    }).toList();
  }

  // Clear filters
  void clearFilters() {
    selectedIndustry = null;
    selectedBusiness = null;
    selectedLeadStatus = null;
    fromDate = null;
    toDate = null;
    state = {};
  }
}
