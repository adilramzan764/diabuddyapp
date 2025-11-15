import 'package:flutter/material.dart';


import 'AddNewDiaryScreen.dart';
import 'ChatbotScreen.dart';
import 'DiaryScreen.dart';
import 'HomeScreen.dart';
import '../Widgets/CustomBottomNavigationBar.dart';
import 'SettingsScreen.dart';

class BottomNavBarNavigation extends StatefulWidget {
  const BottomNavBarNavigation({Key? key}) : super(key: key);

  @override
  _BottomNavBarNavigationState createState() => _BottomNavBarNavigationState();
}

class _BottomNavBarNavigationState extends State<BottomNavBarNavigation> {
  int _selectedIndex = 0;
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const HomeScreen(), // Home
      const DiaryScreen(), // Diary
      const AddNewDiaryScreen(), // Add
      const ChatbotScreen(), // Chatbot
      const SettingsScreen(), // Settings
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens.elementAt(_selectedIndex),
      bottomNavigationBar: CustomBottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}