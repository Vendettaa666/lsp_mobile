import 'package:flutter/material.dart';
import '../../../services/sarana_service.dart';
import '../../../services/kategori_service.dart';
import 'sarana_form_screen.dart';

class SaranaListScreen extends StatefulWidget {
  const SaranaListScreen({super.key});

  @override
  State<SaranaListScreen> createState() => _SaranaListScreenState();
}

class _SaranaListScreenState extends State<SaranaListScreen> {
  final SaranaService _saranaService = SaranaService();
  final KategoriService _kategoriService = KategoriService();

  void _refresh() {
    setState(() {});
  }

  void _deleteSarana(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi'),
        content: const Text('Yakin ingin menghapus sarana ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              _saranaService.delete(id);
              Navigator.pop(context);
              _refresh();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Sarana berhasil dihapus')),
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
    final saranaList = _saranaService.getAll();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola Sarana'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: saranaList.length,
        itemBuilder: (context, index) {
          final sarana = saranaList[index];
          final kategori = _kategoriService.getById(sarana.idKategori);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(sarana.nama),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kategori: ${kategori?.nama ?? "Tidak diketahui"}'),
                  Text('Lokasi: ${sarana.lokasi}'),
                  // Text('Kelayakan: ${sarana.kelayakan}%'),
                ],
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SaranaFormScreen(sarana: sarana),
                        ),
                      );
                      _refresh();
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteSarana(sarana.id),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const SaranaFormScreen(),
            ),
          );
          _refresh();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
