import 'package:flutter/material.dart';
import 'package:flutter_app/custom_widgets/category_enums/category_enum_controller.dart';
import 'package:flutter_app/custom_widgets/reminder_list.dart';
import 'package:flutter_app/utlis/app_ui.dart';
import 'package:flutter_app/utlis/custom_appbar.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

// class LeadStatusScreen extends ConsumerStatefulWidget {
//   const LeadStatusScreen({super.key});

//   @override
//   ConsumerState<LeadStatusScreen> createState() => _LeadStatusScreenState();
// }

// class _LeadStatusScreenState extends ConsumerState<LeadStatusScreen> {
//   String searchQuery = "";

//   @override
//   void initState() {
//     super.initState();
//     // Screen load hote hi Dead leads ka data load karo (enum = 6)
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       ref.read(categoryEnumControllerProvider.notifier).loadReminders(6);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Enum API se data le rahe hain
//     final remindersAsync = ref.watch(categoryEnumControllerProvider);

//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: PreferredSize(
//           preferredSize: const Size.fromHeight(166),
//           child: CustomAppBar(
//             title: "Dead",
//             center: true,
//             showBackButton: true,
//             showFilterIcon: true,
//             onBackTap: () => Navigator.pop(context),
//             onSearchChanged: (value) => setState(() => searchQuery = value),
//           ),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(screenPadding),
//           child: remindersAsync.when(
//             data: (reminders) {
//               // Dead leads filter (leadEnumID = 6)
//               final deadLeads = reminders
//                   .where((r) => r.leadEnumID == 6)
//                   .toList();

//               // Agar search query hai to uske hisaab se filter karo
//               final filteredReminders = deadLeads.where((r) {
//                 if (searchQuery.isEmpty) return true;

//                 final q = searchQuery.toLowerCase();
//                 return r.individualName.toLowerCase().contains(q) ||
//                     r.company.toLowerCase().contains(q) ||
//                     r.email.toLowerCase().contains(q) ||
//                     r.businessName.toLowerCase().contains(q) ||
//                     r.notes.toLowerCase().contains(q);
//               }).toList();

//               if (filteredReminders.isEmpty) {
//                 return Center(
//                   child: Text(
//                     'No dead leads found.',
//                     style: TextStyle(color: Colors.grey[700]),
//                   ),
//                 );
//               }

//               // Modified ReminderListWidget ko bhejo
//               return ReminderListWidget(
//                 selectedCategoryFilter: '',
//                 searchQuery: searchQuery,
//                 enumRemindersOverride:
//                     filteredReminders, // ✅ Enum data pass karo
//                 showStatus: true,
//               );
//             },
//             loading: () => const Center(child: CircularProgressIndicator()),
//             error: (error, stack) => Center(child: Text('Error: $error')),
//           ),
//         ),
//         // Refresh button
//         floatingActionButton: FloatingActionButton(
//           onPressed: () {
//             ref.read(categoryEnumControllerProvider.notifier).loadReminders(6);
//           },
//           backgroundColor: Colors.blue,
//           child: const Icon(Icons.refresh, color: Colors.white),
//         ),
//       ),
//     );
//   }
// }

class LeadStatusScreen extends ConsumerStatefulWidget {
  final int userId;
  const LeadStatusScreen({super.key, required this.userId});

  @override
  ConsumerState<LeadStatusScreen> createState() => _LeadStatusScreenState();
}

class _LeadStatusScreenState extends ConsumerState<LeadStatusScreen> {
  String searchQuery = "";
  bool _isInitialLoad = true;

  @override
  void initState() {
    super.initState();
    // ✅ REMOVED: initState me API call nahi karenge
    // CustomCategories se hi load ho chuka hai
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // ✅ Agar data nahi hai to load karo (optional safety check)
    if (_isInitialLoad) {
      final state = ref.read(categoryEnumControllerProvider);
      if (state.value == null || state.value!.isEmpty) {
        print("🔄 Loading dead leads as data is empty");
        ref
            .read(categoryEnumControllerProvider.notifier)
            .loadReminders(6, widget.userId);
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
            title: "Dead",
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
              // Dead leads filter (leadEnumID = 6)
              final deadLeads = reminders
                  .where((r) => r.leadEnumID == 6)
                  .toList();

              // Agar search query hai to uske hisaab se filter karo
              final filteredReminders = deadLeads.where((r) {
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
                    'No dead leads found.',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                );
              }

              // Modified ReminderListWidget ko bhejo
              return ReminderListWidget(
                selectedCategoryFilter: '',
                searchQuery: searchQuery,
               // enumRemindersOverride: filteredReminders,
                //showStatus: true,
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

// class LeadStatusScreen extends ConsumerStatefulWidget {
//   const LeadStatusScreen({super.key});

//   @override
//   ConsumerState<LeadStatusScreen> createState() => _LeadStatusScreenState();
// }

// class _LeadStatusScreenState extends ConsumerState<LeadStatusScreen> {
//   String searchQuery = "";

//   @override
//   Widget build(BuildContext context) {
//     final remindersAsync = ref.watch(reminderControllerProvider);

//     return GestureDetector(
//       onTap: () => FocusScope.of(context).unfocus(),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: PreferredSize(
//           preferredSize: const Size.fromHeight(166),
//           child: CustomAppBar(
//             title: "Dead",
//             center: true,
//             showBackButton: true,
//             showFilterIcon: true,
//             onBackTap: () => Navigator.pop(context),
//             onSearchChanged: (value) => setState(() => searchQuery = value),
//           ),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(screenPadding),
//           child: remindersAsync.when(
//             data: (reminders) {
//               // Filter reminders based on search query
//               final filteredReminders = reminders.where((r) {
//                 final q = searchQuery.toLowerCase();
//                 return r.name.toLowerCase().contains(q) ||
//                     r.company.toLowerCase().contains(q) ||
//                     r.email.toLowerCase().contains(q) ||
//                     r.notes.toLowerCase().contains(q);
//               }).toList();

//               if (filteredReminders.isEmpty) {
//                 return Center(
//                   child: Text(
//                     'No leads found.',
//                     style: TextStyle(color: Colors.grey[700]),
//                   ),
//                 );
//               }

//               return ReminderListWidget(
//                 selectedCategoryFilter: '',
//                 searchQuery: searchQuery,
//                 remindersOverride: filteredReminders,
//                 showStatus: true, // ✅ Only here status will show
//               );
//             },
//             loading: () => const Center(child: CircularProgressIndicator()),
//             error: (error, stack) => Center(child: Text('Error: $error')),
//           ),
//         ),
//       ),
//     );
//   }
// }
