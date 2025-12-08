import 'package:flutter/material.dart';
import 'package:flutter_app/view/profile_screen.dart';
import 'package:flutter_app/view/setting_screen.dart';
import 'package:flutter_app/utlis/app_colors.dart';
import 'package:flutter_app/utlis/app_icon.dart';
import '../view/add_lead_screen.dart';
import '../view/home_screen.dart';

class BottomNavBarScreen extends StatefulWidget {
  final int initialIndex;
  const BottomNavBarScreen({super.key, this.initialIndex = 0});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  late int _selectedIndex;

  final List<Widget> _screens = [
    const HomeScreen(),
    const AddLeadScreen(),
    const SettingsScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [Expanded(child: _screens[_selectedIndex])]),
      // body: SafeArea(child: _screens[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 80,
        currentIndex: _selectedIndex,
        backgroundColor: AppColors.pureWhite,
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: AppColors.mediumGray,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              AppIcons.home,
              width: 24,
              height: 24,
              color: Colors.grey,
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              AppIcons.add,
              width: 24,
              height: 24,
              color: Colors.grey,
            ),
            label: "Add Leads",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              AppIcons.setting,
              width: 24,
              height: 24,
              color: Colors.grey,
            ),
            label: "Settings",
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              AppIcons.user,
              width: 24,
              height: 24,
              color: Colors.grey,
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// class Dashboard extends StatefulWidget {
//   const Dashboard({super.key});

//   @override
//   State<Dashboard> createState() => _DashboardState();
// }

// class _DashboardState extends State<Dashboard> {
//   int _currentIndex = 0;

//   final List<Widget> _screens = [
//     const HomeScreen(),
//     const AddLeadScreen(),
//     const SettingsScreen(),
//     const ProfileScreen(),
//   ];

//   final List<String> _iconPaths = [
//     AppIcons.home,
//     AppIcons.add,
//     AppIcons.setting,
//     AppIcons.user,
//   ];

//   final List<String> _labels = [
//     "Home",
//     "Add Leads",
//     "Settings",
//     "Profile",
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       top: false,
//       left: false,
//       right: false,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: _screens[_currentIndex],
//         bottomNavigationBar: BottomNavigationBar(
//           backgroundColor: Colors.white,
//           currentIndex: _currentIndex,
//           type: BottomNavigationBarType.fixed,
//           selectedItemColor: Colors.blueAccent,
//           unselectedItemColor: const Color(0xFF737373),
//           onTap: (index) {
//             setState(() {
//               _currentIndex = index;
//             });
//           },
//           items: List.generate(_iconPaths.length, (index) {
//             final isSelected = _currentIndex == index;
//             return BottomNavigationBarItem(
//               icon: Image.asset(
//                 _iconPaths[index],
//                 width: 24,
//                 height: 24,
//                 color: isSelected
//                     ? const Color(0xFF2F80ED)
//                     : const Color(0xFF737373),
//               ),
//               label: _labels[index],
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }
