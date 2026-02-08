import 'package:flutter/material.dart';
import '../../models/aspirasi_model.dart';
import '../../services/aspirasi_service.dart';
import '../../services/auth_service.dart';

class AspirasiSiswaScreen extends StatefulWidget {
  const AspirasiSiswaScreen({super.key});

  @override
  State<AspirasiSiswaScreen> createState() => _AspirasiSiswaScreenState();
}

class _AspirasiSiswaScreenState extends State<AspirasiSiswaScreen> {
  final AuthService _authService = AuthService();

  Color _getStatusColor(StatusLaporan status) {
    if (status == StatusLaporan.pending) return Colors.orange;
    if (status == StatusLaporan.inProgress) return Colors.blue;
    return Colors.green;
  }

  String _getStatusText(StatusLaporan status) {
    if (status == StatusLaporan.pending) return 'Pending';
    if (status == StatusLaporan.inProgress) return 'Diproses';
    return 'Selesai';
  }

  void _hapusAspirasi(Aspirasi item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi'),
        content: const Text('Yakin ingin menghapus aspirasi ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                dataAspirasi.remove(item);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Aspirasi berhasil dihapus')),
              );
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final siswa = _authService.currentSiswa;
    
    // Filter aspirasi berdasarkan NIS siswa
    final aspirasiSaya = dataAspirasi.where((a) => a.nisSiswa == siswa?.nis).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Aspirasi Saya'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: aspirasiSaya.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Belum ada aspirasi'),
                ],
              ),
            )
          : ListView.builder(
              itemCount: aspirasiSaya.length,
              itemBuilder: (context, index) {
                final aspirasi = aspirasiSaya[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ExpansionTile(
                    leading: Icon(Icons.report, color: _getStatusColor(aspirasi.status)),
                    title: Text('${aspirasi.kategori} - ${aspirasi.lokasi}'),
                    subtitle: Text(_getStatusText(aspirasi.status)),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Keterangan:', style: TextStyle(fontWeight: FontWeight.bold)),
                            Text(aspirasi.keterangan),
                            if (aspirasi.tanggapan != null) ...[
                              const SizedBox(height: 12),
                              const Text('Tanggapan:', style: TextStyle(fontWeight: FontWeight.bold)),
                              Text(aspirasi.tanggapan!),
                            ],
                            const SizedBox(height: 12),
                            if (aspirasi.status == StatusLaporan.pending)
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () => _hapusAspirasi(aspirasi),
                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                  child: const Text('Hapus', style: TextStyle(color: Colors.white)),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
