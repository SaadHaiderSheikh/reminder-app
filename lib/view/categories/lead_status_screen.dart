import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/widgets/reminder_list.dart';
import 'package:flutter_app/widgets/utlis/custom_appbar.dart';
import 'package:provider/provider.dart';

class LeadStatusScreen extends StatelessWidget {
  const LeadStatusScreen({super.key});

  final String category = "Lead Status";
  final String timeFormat = "MMM dd, yyyy – hh:mm a";

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ReminderProvider(),
      child: Scaffold(
        appBar: const CustomAppBar(title: "Lead Status"),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Consumer<ReminderProvider>(
            builder: (_, provider, __) {
              return ReminderListWidget(
                selectedCategoryFilter: category,
                searchQuery: '',
              //  timeFormat: timeFormat,
              );
            },
          ),
        ),
      ),
    );
  }
}
