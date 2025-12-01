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
      bottomNavigationBar: Container(
        height: 68,
        decoration: const BoxDecoration(
          color: Colors.white, // background color
          border: Border(
            top: BorderSide(
              color: Color(0xFF737373), // top border
              width: 0.1, // border thickness
            ),
          ),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.white, // handled by container
          currentIndex: _currentIndex,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.blueAccent, // white text for selected
          unselectedItemColor: const Color(0xFF737373), // #737373 unselected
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
                    ? const Color(0xFF2F80ED) // selected icon white
                    : const Color(0xFF737373), // unselected icon #737373
              ),
              label: _labels[index],
            );
          }),
        ),
      ),
    );
  }
}
