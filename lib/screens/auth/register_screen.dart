import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../models/user_model.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nisController = TextEditingController();
  final _namaController = TextEditingController();
  final _kelasController = TextEditingController();
  final _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  void _register() {
    if (_nisController.text.isEmpty || 
        _namaController.text.isEmpty ||
        _kelasController.text.isEmpty ||
        _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Harap isi semua data")),
      );
      return;
    }

    _authService.registerSiswa(Siswa(
      nis: _nisController.text,
      nama: _namaController.text,
      kelas: _kelasController.text,
      password: _passwordController.text,
    ));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Registrasi Berhasil! Silakan Login.")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Siswa"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _nisController,
                decoration: const InputDecoration(labelText: "NIS", border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _namaController,
                decoration: const InputDecoration(labelText: "Nama Lengkap", border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _kelasController,
                decoration: const InputDecoration(labelText: "Kelas", border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder()),
                obscureText: true,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: _register,
                  child: const Text("DAFTAR SEKARANG"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nisController.dispose();
    _namaController.dispose();
    _kelasController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}