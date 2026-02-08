import 'package:flutter/material.dart';
import '../../models/aspirasi_model.dart';
import '../../services/aspirasi_service.dart';
import '../../services/kategori_service.dart';
import '../../services/auth_service.dart';
import 'package:intl/intl.dart';

class AspirasiSiswaScreen extends StatefulWidget {
  const AspirasiSiswaScreen({super.key});

  @override
  State<AspirasiSiswaScreen> createState() => _AspirasiSiswaScreenState();
}

class _AspirasiSiswaScreenState extends State<AspirasiSiswaScreen> {
  final AspirasiService _aspirasiService = AspirasiService();
  final KategoriService _kategoriService = KategoriService();
  final AuthService _authService = AuthService();

  Color _getStatusColor(StatusLaporan status) {
    switch (status) {
      case StatusLaporan.pending:
        return Colors.orange;
      case StatusLaporan.inProgress:
        return Colors.blue;
      case StatusLaporan.completed:
        return Colors.green;
    }
  }

  String _getStatusText(StatusLaporan status) {
    switch (status) {
      case StatusLaporan.pending:
        return 'Pending';
      case StatusLaporan.inProgress:
        return 'Diproses';
      case StatusLaporan.completed:
        return 'Selesai';
    }
  }

  void _deleteAspirasi(int id) {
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
              _aspirasiService.delete(id);
              Navigator.pop(context);
              setState(() {});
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
    final aspirasiList = siswa != null 
        ? _aspirasiService.getByNis(siswa.nis)
        : <Aspirasi>[];
    final dateFormat = DateFormat('dd MMM yyyy HH:mm');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Aspirasi Saya'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: aspirasiList.isEmpty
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
              itemCount: aspirasiList.length,
              itemBuilder: (context, index) {
                final aspirasi = aspirasiList[index];
                final kategori = _kategoriService.getById(aspirasi.idKategori);

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ExpansionTile(
                    leading: Icon(
                      Icons.report,
                      color: _getStatusColor(aspirasi.status),
                    ),
                    title: Text('${kategori?.nama ?? "Kategori"} - ${aspirasi.lokasi}'),
                    subtitle: Text(dateFormat.format(aspirasi.tanggal)),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getStatusColor(aspirasi.status),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _getStatusText(aspirasi.status),
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Keterangan:',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(aspirasi.keterangan),
                            if (aspirasi.tanggapan != null) ...[
                              const SizedBox(height: 12),
                              const Text(
                                'Tanggapan:',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(aspirasi.tanggapan!),
                            ],
                            const SizedBox(height: 12),
                            if (aspirasi.status == StatusLaporan.pending)
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: () => _deleteAspirasi(aspirasi.id),
                                  icon: const Icon(Icons.delete),
                                  label: const Text('Hapus'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    foregroundColor: Colors.white,
                                  ),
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
