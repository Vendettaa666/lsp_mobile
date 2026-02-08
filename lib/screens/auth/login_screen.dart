import 'package:flutter/material.dart';
import '../../config/routes.dart';
import '../../services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  void _handleLogin() {
    String inputUser = _usernameController.text;
    String inputPass = _passwordController.text;

    // Cek apakah yang login adalah ADMIN
    final admin = _authService.loginAdmin(inputUser, inputPass);
    if (admin != null) {
      Navigator.pushReplacementNamed(context, Routes.adminDashboard);
      return;
    }

    // Cek apakah yang login adalah SISWA
    final siswa = _authService.loginSiswa(inputUser, inputPass);
    if (siswa != null) {
      Navigator.pushReplacementNamed(context, Routes.siswa);
      return;
    }

    // Jika Gagal Login
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Username/NIS atau Password salah!"),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.school, size: 80, color: Colors.deepPurple),
                const SizedBox(height: 20),
                const Text(
                  "Lapor Sarpras",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 40),

                TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: "Username / NIS",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: _handleLogin,
                    child: const Text("LOGIN"),
                  ),
                ),

                const SizedBox(height: 16),

                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, Routes.register);
                  },
                  child: const Text("Belum punya akun? Daftar Siswa"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}