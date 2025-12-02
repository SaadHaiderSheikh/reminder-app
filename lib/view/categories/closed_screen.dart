import 'package:flutter/material.dart';
import 'package:flutter_app/provider/reminder_provider.dart';
import 'package:flutter_app/view/dashboard.dart';
import 'package:flutter_app/widgets/reminder_list.dart';
import 'package:flutter_app/widgets/utlis/app_ui.dart';
import 'package:flutter_app/widgets/utlis/custom_appbar.dart';
import 'package:provider/provider.dart';

class ClosedScreen extends StatefulWidget {
  const ClosedScreen({super.key});

  @override
  State<ClosedScreen> createState() => _ClosedScreenState();
}

class _ClosedScreenState extends State<ClosedScreen> {
  String searchQuery = "";
  final String category = "Closed";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ReminderProvider>(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(166),
          child: CustomAppBar(
            title: "Closed",
            center: true,
            onBackTap: () => Navigator.pop(context),
            showFilterIcon: true,
            showBackButton: true,
            onSearchChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(screenPadding),
          child: ReminderListWidget(
            selectedCategoryFilter: category,
            searchQuery: searchQuery,
            remindersOverride: provider.reminders, // live data
          ),
        ),
      ),
    );
  }
}
