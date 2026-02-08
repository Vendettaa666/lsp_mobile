import 'package:flutter/material.dart';
import '../../models/aspirasi_model.dart';
import '../../services/aspirasi_service.dart';
import '../../services/auth_service.dart';

class InputAspirasiScreen extends StatefulWidget {
  const InputAspirasiScreen({super.key});

  @override
  State<InputAspirasiScreen> createState() => _InputAspirasiScreenState();
}

class _InputAspirasiScreenState extends State<InputAspirasiScreen> {
  final _formKey = GlobalKey<FormState>();
  final _lokasiController = TextEditingController();
  final _keteranganController = TextEditingController();
  
  final AuthService _authService = AuthService();
  
  String? _selectedKategori;
  final List<String> _kategoriList = ['Kebersihan', 'Fasilitas', 'Keamanan', 'Lainnya'];

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedKategori == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pilih kategori terlebih dahulu')),
        );
        return;
      }

      final siswa = _authService.currentSiswa;
      if (siswa == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Anda harus login sebagai siswa')),
        );
        return;
      }

      // Tambah ke list global
      dataAspirasi.add(Aspirasi(
        id: nextAspirasiId++,
        nisSiswa: siswa.nis,
        kategori: _selectedKategori!,
        lokasi: _lokasiController.text,
        keterangan: _keteranganController.text,
        tanggal: DateTime.now(),
        status: StatusLaporan.pending,
      ));

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Aspirasi berhasil dikirim')),
      );

      // Reset form
      _formKey.currentState!.reset();
      _lokasiController.clear();
      _keteranganController.clear();
      setState(() {
        _selectedKategori = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Aspirasi'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Sampaikan aspirasi Anda tentang sarana dan prasarana sekolah',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),
              DropdownButtonFormField<String>(
                value: _selectedKategori,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                items: _kategoriList.map((kategori) {
                  return DropdownMenuItem(
                    value: kategori,
                    child: Text(kategori),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedKategori = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Pilih kategori';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _lokasiController,
                decoration: const InputDecoration(
                  labelText: 'Lokasi',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on),
                  hintText: 'Contoh: Kelas 10A, Lapangan, dll',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Lokasi tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _keteranganController,
                decoration: const InputDecoration(
                  labelText: 'Keterangan',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                  hintText: 'Jelaskan masalah yang Anda temukan',
                ),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Keterangan tidak boleh kosong';
                  }
                  if (value.length < 10) {
                    return 'Keterangan minimal 10 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'KIRIM ASPIRASI',
                    style: TextStyle(fontSize: 16),
                  ),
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
    _lokasiController.dispose();
    _keteranganController.dispose();
    super.dispose();
  }
}
