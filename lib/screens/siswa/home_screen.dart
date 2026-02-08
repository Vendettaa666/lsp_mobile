import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../services/aspirasi_service.dart';
import '../../config/routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final aspirasiService = AspirasiService();
    final siswa = authService.currentSiswa;
    
    // Hitung jumlah aspirasi siswa
    final jumlahAspirasi = siswa != null 
        ? aspirasiService.getByNis(siswa.nis).length 
        : 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authService.logout();
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: Colors.deepPurple,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Selamat Datang',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      siswa?.nama ?? 'Siswa',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'NIS: ${siswa?.nis ?? "-"} | Kelas: ${siswa?.kelas ?? "-"}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Menu',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildMenuCard(
                    context: context,
                    icon: Icons.list,
                    title: 'Aspirasi Saya',
                    subtitle: '$jumlahAspirasi Aspirasi',
                    color: Colors.blue,
                    onTap: () {
                      // Navigasi ke halaman Aspirasi Saya
                      Navigator.pushNamed(context, Routes.aspirasiSaya);
                    },
                  ),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.add_circle,
                    title: 'Input Aspirasi',
                    subtitle: 'Buat Laporan',
                    color: Colors.green,
                    onTap: () {
                      // Navigasi ke halaman Input Aspirasi
                      Navigator.pushNamed(context, Routes.inputAspirasi);
                    },
                  ),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.info,
                    title: 'Informasi',
                    subtitle: 'Tentang Aplikasi',
                    color: Colors.orange,
                    onTap: () {
                      _showInfoDialog(context);
                    },
                  ),
                  _buildMenuCard(
                    context: context,
                    icon: Icons.help,
                    title: 'Bantuan',
                    subtitle: 'Panduan',
                    color: Colors.red,
                    onTap: () {
                      _showHelpDialog(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: color),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Informasi Aplikasi'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Aplikasi Sarana Prasarana Mobile',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Versi: 1.0.0'),
            SizedBox(height: 8),
            Text(
              'Aplikasi ini digunakan untuk melaporkan masalah sarana dan prasarana sekolah.',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bantuan'),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Cara Menggunakan:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('1. Klik "Input Aspirasi" untuk membuat laporan baru'),
              SizedBox(height: 4),
              Text('2. Pilih kategori masalah'),
              SizedBox(height: 4),
              Text('3. Isi lokasi dan keterangan'),
              SizedBox(height: 4),
              Text('4. Klik "Kirim Aspirasi"'),
              SizedBox(height: 8),
              Text('5. Cek status di "Aspirasi Saya"'),
              SizedBox(height: 8),
              Text(
                'Catatan:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text('• Anda hanya bisa menghapus aspirasi dengan status "Pending"'),
              SizedBox(height: 4),
              Text('• Admin akan menanggapi aspirasi Anda'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }
}