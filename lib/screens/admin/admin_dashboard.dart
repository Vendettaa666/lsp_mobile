import 'package:flutter/material.dart';
import '../../models/aspirasi_model.dart';
import '../../services/aspirasi_service.dart';
import '../../services/kategori_service.dart';
import '../../services/auth_service.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final AspirasiService _aspirasiService = AspirasiService();
  final KategoriService _kategoriService = KategoriService();
  final AuthService _authService = AuthService();

  void _updateStatus(Aspirasi item, StatusLaporan newStatus) {
    _aspirasiService.updateStatus(item.id, newStatus, item.tanggapan);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Status berhasil diupdate')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final aspirasiList = _aspirasiService.getAll();
    final totalAspirasi = aspirasiList.length;
    final pending = aspirasiList.where((a) => a.status == StatusLaporan.pending).length;
    final inProgress = aspirasiList.where((a) => a.status == StatusLaporan.inProgress).length;
    final completed = aspirasiList.where((a) => a.status == StatusLaporan.completed).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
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
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard('Total', totalAspirasi.toString(), Colors.deepPurple),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildStatCard('Pending', pending.toString(), Colors.orange),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard('Diproses', inProgress.toString(), Colors.blue),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildStatCard('Selesai', completed.toString(), Colors.green),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: aspirasiList.isEmpty
                ? const Center(child: Text('Belum ada aspirasi'))
                : ListView.builder(
                    itemCount: aspirasiList.length,
                    itemBuilder: (context, index) {
                      final item = aspirasiList[index];
                      final kategori = _kategoriService.getById(item.idKategori);
                      
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: ExpansionTile(
                          leading: Icon(Icons.report, color: _warnaStatus(item.status)),
                          title: Text(kategori?.nama ?? 'Kategori'),
                          subtitle: Text("${item.lokasi} - ${_getStatusText(item.status)}"),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("NIS: ${item.nisSiswa}"),
                                  const SizedBox(height: 8),
                                  Text("Keterangan: ${item.keterangan}"),
                                  const SizedBox(height: 16),
                                  const Text("Update Status:", style: TextStyle(fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                                        onPressed: () => _updateStatus(item, StatusLaporan.inProgress),
                                        child: const Text("Proses", style: TextStyle(color: Colors.white)),
                                      ),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                                        onPressed: () => _updateStatus(item, StatusLaporan.completed),
                                        child: const Text("Selesai", style: TextStyle(color: Colors.white)),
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

  Widget _buildStatCard(String label, String value, Color color) {
    return Card(
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _warnaStatus(StatusLaporan status) {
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