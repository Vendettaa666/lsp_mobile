import 'package:flutter/material.dart';
import 'package:sarana_prasarana_mobile/screens/admin/admin_main_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/siswa/siswa_main_screen.dart';
import '../screens/siswa/input_aspirasi_screen.dart';
import '../screens/siswa/aspirasi_siswa_screen.dart';
import '../screens/auth/register_screen.dart';

class Routes {
  // Auth Routes
  static const String login = '/';
  static const String register = '/register';
  
  // Siswa Routes
  static const String siswa = '/siswa';
  static const String siswaHome = '/siswa/home';
  static const String inputAspirasi = '/siswa/input-aspirasi';
  static const String aspirasiSaya = '/siswa/aspirasi-saya';
  
  // Admin Routes
  static const String adminDashboard = '/admin';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      login: (context) => const LoginScreen(),
      register: (context) => const RegisterScreen(),
      siswa: (context) => const SiswaMainScreen(),
      inputAspirasi: (context) => const InputAspirasiScreen(),
      aspirasiSaya: (context) => const AspirasiSiswaScreen(),
      adminDashboard: (context) => const AdminMainScreen(),
    };
  }
}