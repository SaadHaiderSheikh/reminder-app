import 'package:flutter/material.dart';

class Reminder {
  final String name;
  final String designation;
  final String company;
  final String phone;
  final String email;
  final String location;
  final String notes;
  final DateTime date;
  final TimeOfDay time;
  final String category; // e.g., Reminder type
  final String industry; // e.g., IT, Real Estate
  final String leadType; // e.g., Hot, Warm, Cold
  final String business; // e.g., B2B, B2C

  Reminder({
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

  // 🔹 Convert Reminder object to JSON map
  Map<String, dynamic> toJson() => {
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

  // 🔹 Convert JSON map to Reminder object
  factory Reminder.fromJson(Map<String, dynamic> j) => Reminder(
    name: j['name'] ?? '',
    designation: j['designation'] ?? '',
    company: j['company'] ?? '',
    phone: j['phone'] ?? '',
    email: j['email'] ?? '',
    location: j['location'] ?? '',
    notes: j['notes'] ?? '',
    date: DateTime.parse(j['date']),
    time: TimeOfDay(hour: j['hour'] ?? 0, minute: j['minute'] ?? 0),
    category: j['category'] ?? '',
    industry: j['industry'] ?? '',
    leadType: j['leadType'] ?? '',
    business: j['business'] ?? '',
  );

  // 🔹 Getter for lead status (alias for leadType)
  String get leadStatus => leadType;
}
