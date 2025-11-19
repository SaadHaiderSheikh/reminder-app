import 'package:flutter/material.dart';

class Reminder {
  // FIX 1: Unique ID for updates and deletions
  final int id;
  final String name;
  final String designation;
  final String company;
  final String phone;
  final String email;
  final String location;
  final String notes;
  final DateTime date;
  final TimeOfDay time;
  final String category;
  final String industry;
  final String leadType;
  final String business;

  Reminder({
    required this.id, // ID added here
    required this.name,
    required this.designation,
    required this.company,
    required this.phone,
    required this.email,
    required this.location,
    required this.notes,
    required this.date,
    required this.time,
    required this.category,
    required this.industry,
    required this.leadType,
    required this.business,
  });

  // Alias for UI/Filtering
  String get leadStatus => leadType;

  // Conversion methods...
  Map<String, dynamic> toJson() => {
    'id': id, // Save ID
    'name': name,
    'designation': designation,
    'company': company,
    'phone': phone,
    'email': email,
    'location': location,
    'notes': notes,
    'date': date.toIso8601String(),
    'hour': time.hour,
    'minute': time.minute,
    'category': category,
    'industry': industry,
    'leadType': leadType,
    'business': business,
  };

  factory Reminder.fromJson(Map<String, dynamic> j) => Reminder(
    id: j['id'] as int, // Load ID
    name: j['name'] ?? '',
    designation: j['designation'] ?? '',
    company: j['company'] ?? '',
    phone: j['phone'] ?? '',
    email: j['email'] ?? '',
    location: j['location'] ?? '',
    notes: j['notes'] ?? '',
    // Handle potential null date
    date: j['date'] != null ? DateTime.parse(j['date']) : DateTime.now(),
    time: TimeOfDay(hour: j['hour'] ?? 0, minute: j['minute'] ?? 0),
    category: j['category'] ?? '',
    industry: j['industry'] ?? '',
    leadType: j['leadType'] ?? '',
    business: j['business'] ?? '',
  );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Reminder && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id;
}

// 📌 MOCK DATA (Filtering check ke liye values exactly match honi chahiye)
final List<Reminder> mockReminders = [
  Reminder(id: 1, name: 'Client Alice', designation: 'CEO', company: 'IT Solutions Co', phone: '123', email: 'a@it.com', location: 'USA', notes: '', date: DateTime(2025, 11, 20), time: const TimeOfDay(hour: 10, minute: 0), category: 'Lead', industry: 'IT', leadType: 'Hot', business: 'Startup'),
  Reminder(id: 2, name: 'Broker Bob', designation: 'Manager', company: 'Global Finance', phone: '456', email: 'b@finance.com', location: 'UK', notes: '', date: DateTime(2025, 11, 15), time: const TimeOfDay(hour: 14, minute: 30), category: 'Lead', industry: 'Finance', leadType: 'Cold', business: 'Enterprise'),
  Reminder(id: 3, name: 'Doctor Charlie', designation: 'Doctor', company: 'Health Corp', phone: '789', email: 'c@health.com', location: 'India', notes: '', date: DateTime(2025, 12, 01), time: const TimeOfDay(hour: 9, minute: 0), category: 'Lead', industry: 'Healthcare', leadType: 'Warm', business: 'SMB'),
  Reminder(id: 4, name: 'IT Expert David', designation: 'Engineer', company: 'Future Tech', phone: '012', email: 'd@tech.com', location: 'Germany', notes: '', date: DateTime(2025, 10, 25), time: const TimeOfDay(hour: 11, minute: 0), category: 'Lead', industry: 'Tech', leadType: 'Cold', business: 'Startup'),
  Reminder(id: 5, name: 'Retailer Eve', designation: 'Owner', company: 'Fashion Spot', phone: '345', email: 'e@retail.com', location: 'France', notes: '', date: DateTime(2025, 12, 10), time: const TimeOfDay(hour: 16, minute: 0), category: 'Lead', industry: 'Retail', leadType: 'Hot', business: 'SMB'),
];