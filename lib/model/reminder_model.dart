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
  final String category;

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
    required this.category, required String industry, required String leadType, required String business,
  });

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
      };

  factory Reminder.fromJson(Map<String, dynamic> j) => Reminder(
        name: j['name'],
        designation: j['designation'],
        company: j['company'],
        phone: j['phone'],
        email: j['email'],
        location: j['location'],
        notes: j['notes'],
        date: DateTime.parse(j['date']),
        time: TimeOfDay(hour: j['hour'], minute: j['minute']),
        category: j['category'], industry: '', leadType: '', business: '',
      );

  get industry => null;

  get leadType => null;

  get business => null;
}