import 'package:booking_app/data/bottom_navigation_data.dart';
import 'package:flutter/material.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});
  @override
  State<BottomNavigation> createState() => _BottomNavigation();
}

class _BottomNavigation extends State<BottomNavigation>{

  late int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: classes[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() {
          _currentIndex = index;
        }),
        elevation: 10,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.green.withOpacity(0.5),
        type: BottomNavigationBarType.fixed,
        items: icons.map((icons) => BottomNavigationBarItem(
          icon: Icon(icons["icon"]),
          label: icons["label"],
          activeIcon: Icon(icons["activeIcon"])
        )).toList(),
      ),
    );
  }
}