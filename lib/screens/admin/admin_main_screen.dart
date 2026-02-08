import 'package:flutter/material.dart';
import 'admin_dashboard.dart';

class AdminMainScreen extends StatelessWidget {
  const AdminMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Simple - langsung tampilkan dashboard aja
    return const AdminDashboard();
  }
}
