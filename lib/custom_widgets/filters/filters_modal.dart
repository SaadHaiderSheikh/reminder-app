class LeadStatsResponse {
  final bool success;
  final String? message;
  final LeadStatsData? data;
  final String? error;

  LeadStatsResponse({
    required this.success,
    this.message,
    this.data,
    this.error,
  });

  factory LeadStatsResponse.fromJson(Map<String, dynamic> json) {
    return LeadStatsResponse(
      success: json['success'] ?? false,
      message: json['message'],
      data: json['data'] != null ? LeadStatsData.fromJson(json['data']) : null,
      error: json['error'],
    );
  }
}

class LeadStatsData {
  final int totalLeads;
  final int followUpsLeads;
  final int closedLeased;
  final int deadLeads;
   final int? userId;


  LeadStatsData({
    required this.totalLeads,
    required this.followUpsLeads,
    required this.closedLeased,
    required this.deadLeads,
   required this.userId,
  });

  factory LeadStatsData.fromJson(Map<String, dynamic> json) {
    print("📥 Parsing LeadStatsData: $json"); // Debug line

    return LeadStatsData(
      userId: json['UserId'] ?? 0,
      totalLeads: json['totalLeads'] ?? 0,
      followUpsLeads: json['followUpsLeads'] ?? 0,
      closedLeased: json['closedLeased'] ?? 0,
      deadLeads: json['deadLeads'] ?? 0,
    );
  }
}

/////////////////////

class LeadStatsFilterRequest {
  final String? industryName;
  final String? businessName;
  final int? leadStatus;
  final DateTime? fromDate;
  final DateTime? toDate;
  final int? userId;

  LeadStatsFilterRequest({
    this.industryName,
    this.businessName,
    this.leadStatus,
    this.fromDate,
    this.toDate,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};

    if (industryName != null && industryName!.isNotEmpty) {
      map["IndustryName"] = industryName;
    }

    if (businessName != null && businessName!.isNotEmpty) {
      map["BusinessName"] = businessName;
    }

    if (leadStatus != null) {
      map["LeadStatus"] = leadStatus;
    }

    if (fromDate != null) {
      map["FromDate"] = fromDate!.toIso8601String();
    }

    if (toDate != null) {
      map["ToDate"] = toDate!.toIso8601String();
    }
    // ✅ Always include userId (required by backend)
    if (userId != null) {
      map["UserId"] = userId;
    }

    print("📤 Filter Request JSON: $map"); // Debug line
    return map;
  }
}
