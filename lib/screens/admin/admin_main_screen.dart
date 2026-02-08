import 'package:flutter/material.dart';
import '../../widgets/bottom_nav_bar.dart';
import 'admin_dashboard.dart';
import 'aspirasi/aspirasi_list_screen.dart';
import 'sarana/sarana_list_screen.dart';
import 'kategori/kategori_list_screen.dart';

class AdminMainScreen extends StatefulWidget {
  const AdminMainScreen({super.key});

  @override
  State<AdminMainScreen> createState() => _AdminMainScreenState();
}

class _AdminMainScreenState extends State<AdminMainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const AdminDashboard(),
    const AspirasiListScreen(),
    const SaranaListScreen(),
    const KategoriListScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
