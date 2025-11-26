import 'package:flutter/material.dart';

class Reminder {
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
        String category;
  final String industry;
  final String leadType;
  final String business;

  Reminder({
    required this.id,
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

  String get leadStatus => leadType;

  Map<String, dynamic> toJson() => {
    'id': id,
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
    id: j['id'] as int,
    name: j['name'] ?? '',
    designation: j['designation'] ?? '',
    company: j['company'] ?? '',
    phone: j['phone'] ?? '',
    email: j['email'] ?? '',
    location: j['location'] ?? '',
    notes: j['notes'] ?? '',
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
