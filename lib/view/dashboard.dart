import 'package:flutter/material.dart';
import 'package:flutter_app/view/profile_screen.dart';
import 'package:flutter_app/view/setting_screen.dart';
import 'package:flutter_app/widgets/utlis/app_icon.dart';
import 'add_lead_screen.dart';
import 'home_screen.dart';
import 'package:flutter_app/widgets/utlis/custom_appbar.dart';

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

  final List<String> _iconPaths = [
    AppIcons.home,
    AppIcons.add,
    AppIcons.setting,
    AppIcons.user,
  ];

  final List<String> _labels = [
    "Home",
    "Add Leads",
    "Settings",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // don't use SafeArea here, let CustomAppBar handle it
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        height: 68,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: Color(0xFF737373),
              width: 0.1,
            ),
          ),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          currentIndex: _currentIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.blueAccent,
          unselectedItemColor: const Color(0xFF737373),
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: List.generate(_iconPaths.length, (index) {
            final isSelected = _currentIndex == index;
            return BottomNavigationBarItem(
              icon: Image.asset(
                _iconPaths[index],
                width: 24,
                height: 24,
                color: isSelected
                    ? const Color(0xFF2F80ED)
                    : const Color(0xFF737373),
              ),
              label: _labels[index],
            );
          }),
        ),
      ),
    );
  }
}
