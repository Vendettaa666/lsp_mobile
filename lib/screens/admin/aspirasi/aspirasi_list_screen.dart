import 'package:flutter/material.dart';
import '../../../models/aspirasi_model.dart';
import '../../../services/aspirasi_service.dart';
import '../../../services/kategori_service.dart';
import 'aspirasi_detail_screen.dart';

class AspirasiListScreen extends StatefulWidget {
  const AspirasiListScreen({super.key});

  @override
  State<AspirasiListScreen> createState() => _AspirasiListScreenState();
}

class _AspirasiListScreenState extends State<AspirasiListScreen> {
  final AspirasiService _aspirasiService = AspirasiService();
  final KategoriService _kategoriService = KategoriService();

  void _refresh() {
    setState(() {});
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

  @override
  Widget build(BuildContext context) {
    final aspirasiList = _aspirasiService.getAll();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola Aspirasi'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: aspirasiList.isEmpty
          ? const Center(child: Text('Belum ada aspirasi'))
          : ListView.builder(
              itemCount: aspirasiList.length,
              itemBuilder: (context, index) {
                final aspirasi = aspirasiList[index];
                final kategori = _kategoriService.getById(aspirasi.idKategori);

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text('${kategori?.nama ?? "Kategori"} - ${aspirasi.lokasi}'),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(aspirasi.keterangan, maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text('NIS: ${aspirasi.nisSiswa}'),
                      ],
                    ),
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
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AspirasiDetailScreen(aspirasi: aspirasi),
                        ),
                      );
                      _refresh();
                    },
                  ),
                );
              },
            ),
    );
  }
}
