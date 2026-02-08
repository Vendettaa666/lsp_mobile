import 'package:flutter/material.dart';
import '../../models/aspirasi_model.dart';
import '../../services/aspirasi_service.dart';
import '../../services/auth_service.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final AuthService _authService = AuthService();

  // Fungsi untuk update status - lebih simple
  void _updateStatus(Aspirasi item, StatusLaporan newStatus) {
    setState(() {
      item.status = newStatus;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Status berhasil diupdate')),
    );
  }

  // Fungsi untuk hapus aspirasi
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
    // Hitung statistik
    final total = dataAspirasi.length;
    final pending = dataAspirasi.where((a) => a.status == StatusLaporan.pending).length;
    final diproses = dataAspirasi.where((a) => a.status == StatusLaporan.inProgress).length;
    final selesai = dataAspirasi.where((a) => a.status == StatusLaporan.completed).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Admin"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              _authService.logout();
              Navigator.pushReplacementNamed(context, '/');
            },
          )
        ],
      ),
      body: Column(
        children: [
          // Statistik Cards
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(child: _buildStatCard('Total', total, Colors.deepPurple)),
                const SizedBox(width: 8),
                Expanded(child: _buildStatCard('Pending', pending, Colors.orange)),
                const SizedBox(width: 8),
                Expanded(child: _buildStatCard('Diproses', diproses, Colors.blue)),
                const SizedBox(width: 8),
                Expanded(child: _buildStatCard('Selesai', selesai, Colors.green)),
              ],
            ),
          ),
          const Divider(),
          // List Aspirasi
          Expanded(
            child: dataAspirasi.isEmpty
                ? const Center(child: Text('Belum ada aspirasi'))
                : ListView.builder(
                    itemCount: dataAspirasi.length,
                    itemBuilder: (context, index) {
                      final item = dataAspirasi[index];
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ExpansionTile(
                          leading: Icon(Icons.report, color: _getStatusColor(item.status)),
                          title: Text('${item.kategori} - ${item.lokasi}'),
                          subtitle: Text('NIS: ${item.nisSiswa} | ${_getStatusText(item.status)}'),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Keterangan: ${item.keterangan}'),
                                  const SizedBox(height: 16),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                                        onPressed: () => _updateStatus(item, StatusLaporan.inProgress),
                                        child: const Text('Proses', style: TextStyle(color: Colors.white)),
                                      ),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                                        onPressed: () => _updateStatus(item, StatusLaporan.completed),
                                        child: const Text('Selesai', style: TextStyle(color: Colors.white)),
                                      ),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                        onPressed: () => _hapusAspirasi(item),
                                        child: const Text('Hapus', style: TextStyle(color: Colors.white)),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, int value, Color color) {
    return Card(
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              '$value',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.white)),
          ],
        ),
      ),
    );
  }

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
}