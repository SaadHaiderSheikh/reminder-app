import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/view/profile_screen.dart';
import 'package:flutter_app/view/setting_screen.dart';
import 'add_lead_screen.dart';
import 'home_screen.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const AddLeadScreen(),
    const SettingsScreen(),
    const ProfileScreen(),
  ];

  // Asset paths for icons
  final List<String> _iconPaths = [
    "assets/icons/home.png",
    "assets/icons/add.png",
    "assets/icons/setting.png",
    "assets/icons/user.png",
  ];

  final List<String> _labels = [
    "Home",
    "Add Lead",
    "Settings",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF2F80ED), // blue
        unselectedItemColor: Colors.black,           // default black
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: List.generate(_iconPaths.length, (index) {
          return BottomNavigationBarItem(
            icon: Image.asset(
              _iconPaths[index],
              width: 24,
              height: 24,
              color: _currentIndex == index
                  ? const Color(0xFF2F80ED)
                  : Colors.black,
            ),
            label: _labels[index],
          );
        }),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_app/provider/reminder_provider.dart';
// import 'package:flutter_app/widgets/form_dialog.dart';
// import 'package:flutter_app/widgets/reminder_list.dart';
// import 'package:flutter_app/widgets/search_bar.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({Key? key}) : super(key: key);
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   String _selectedCategoryFilter = 'Lead';
//   String _searchQuery = '';
//
//   void _onSearch(String query) => setState(() => _searchQuery = query);
//
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<ReminderProvider>(context);
//     final reminders = provider.reminders;
//     final timeFormat = "MMM dd, yyyy – hh:mm a";
//
//     int countByCategory(String cat) =>
//         reminders.where((r) => r.category == cat).length;
//
//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         backgroundColor: const Color(0xfff9f9f9),
//         appBar: AppBar(
//           elevation: 1,
//           backgroundColor: Colors.amber,
//           title: Text('Reminders', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
//           bottom: TabBar(
//             labelColor: Colors.black,
//             unselectedLabelColor: Colors.black54,
//             indicatorColor: Colors.black,
//             onTap: (i) => setState(() =>
//                 _selectedCategoryFilter = ['Lead', 'Follow Up', 'Closed'][i]),
//             tabs: [
//               Tab(text: 'Lead (${countByCategory('Lead')})'),
//               Tab(text: 'Follow Up (${countByCategory('Follow Up')})'),
//               Tab(text: 'Closed (${countByCategory('Closed')})'),
//             ],
//           ),
//         ),
//         body: Column(
//           children: [
//             SearchBarWidget(onChanged: _onSearch),
//             Expanded(
//               child: ReminderListWidget(
//                 selectedCategoryFilter: _selectedCategoryFilter,
//                 searchQuery: _searchQuery,
//                 timeFormat: timeFormat,
//               ),
//             ),
//           ],
//         ),
//         floatingActionButton: FloatingActionButton.extended(
//           backgroundColor: Colors.amber,
//           onPressed: () => showReminderFormDialog(context),
//           label: const Text('Add Reminder'),
//           icon: const Icon(Icons.add, color: Colors.black),
//         ),
//       ),
//     );
//   }
// }
//
