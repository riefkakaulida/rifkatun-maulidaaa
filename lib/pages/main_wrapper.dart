import 'package:flutter/material.dart';
import 'package:aplikasi_lms/features/home/home_page.dart';
import 'package:aplikasi_lms/features/announcement/announcement_page.dart';
import 'package:aplikasi_lms/features/notification/notification_page.dart';
import 'package:aplikasi_lms/features/profile/profile_page.dart';
import 'package:aplikasi_lms/widgets/bottom_nav.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({Key? key}) : super(key: key);

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const AnnouncementPage(),
    const NotificationPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onItemSelected: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}
