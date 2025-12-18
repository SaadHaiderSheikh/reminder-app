import 'package:flutter/material.dart';
import 'package:flutter_app/custom_widgets/reminder_list.dart';
import 'package:flutter_app/utlis/app_ui.dart';
import 'package:flutter_app/utlis/custom_appbar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_app/custom_widgets/category_enums/category_enum_controller.dart';

class ClosedScreen extends ConsumerStatefulWidget {
  final int userId;
  const ClosedScreen({super.key, required this.userId});

  @override
  ConsumerState<ClosedScreen> createState() => _ClosedScreenState();
}

class _ClosedScreenState extends ConsumerState<ClosedScreen> {
  String searchQuery = "";
  bool _isInitialLoad = true;

  @override
  void initState() {
    super.initState();
    // Screen load hote hi Closed leads ka data load karo (enum = 5)
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   ref.read(categoryEnumControllerProvider.notifier).loadReminders(5,widget.userId);
    // });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // ✅ Agar data nahi hai to load karo (optional safety check)
    if (_isInitialLoad) {
      final state = ref.read(categoryEnumControllerProvider);
      if (state.value == null || state.value!.isEmpty) {
        ref
            .read(categoryEnumControllerProvider.notifier)
            .loadReminders(5, widget.userId);
      }
      _isInitialLoad = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Enum API se data le rahe hain
    final remindersAsync = ref.watch(categoryEnumControllerProvider);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(166),
          child: CustomAppBar(
            title: "Closed",
            center: true,
            showBackButton: true,
            showFilterIcon: true,
            onBackTap: () => Navigator.pop(context),
            onSearchChanged: (value) => setState(() => searchQuery = value),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(screenPadding),
          child: remindersAsync.when(
            data: (reminders) {
              // Closed leads filter (leadEnumID = 5)
              final closedLeads = reminders
                  .where((r) => r.leadEnumID == 5)
                  .toList();

              // Agar search query hai to uske hisaab se filter karo
              final filteredReminders = closedLeads.where((r) {
                if (searchQuery.isEmpty) return true;

                final q = searchQuery.toLowerCase();
                return r.individualName.toLowerCase().contains(q) ||
                    r.company.toLowerCase().contains(q) ||
                    r.email.toLowerCase().contains(q) ||
                    r.businessName.toLowerCase().contains(q) ||
                    r.notes.toLowerCase().contains(q);
              }).toList();

              if (filteredReminders.isEmpty) {
                return Center(
                  child: Text(
                    'No closed leads found.',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                );
              }

              // Modified ReminderListWidget ko bhejo
              return ReminderListWidget(
                selectedCategoryFilter: '',
                searchQuery: searchQuery,
               //// enumRemindersOverride:
                  //  filteredReminders, // ✅ Enum data pass karo
               // showStatus: true,
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(child: Text('Error: $error')),
          ),
        ),
      ),
    );
  }
}


// class ClosedScreen extends ConsumerStatefulWidget {
//   const ClosedScreen({super.key});

//   @override
//   ConsumerState<ClosedScreen> createState() => _ClosedScreenState();
// }

// class _ClosedScreenState extends ConsumerState<ClosedScreen> {
//   String searchQuery = "";
//   final String category = "Closed";

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: PreferredSize(
//           preferredSize: const Size.fromHeight(166),
//           child: CustomAppBar(
//             title: "Closed",
//             center: true,
//             onBackTap: () => Navigator.pop(context),
//             showFilterIcon: true,
//             showBackButton: true,
//             onSearchChanged: (value) {
//               setState(() {
//                 searchQuery = value;
//               });
//             },
//           ),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(screenPadding),
//           child: Consumer(
//             builder: (context, ref, child) {
//               final remindersAsync = ref.watch(reminderControllerProvider);
//               return remindersAsync.when(
//                 data: (reminders) {
//                   final closedReminders = reminders
//                       .where((r) => r.category == category)
//                       .toList();
//                   return ReminderListWidget(
//                     selectedCategoryFilter: category,
//                     searchQuery: searchQuery,
//                     remindersOverride: closedReminders,
//                   );
//                 },
//                 loading: () => const Center(child: CircularProgressIndicator()),
//                 error: (error, stack) => Center(child: Text('Error: $error')),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }