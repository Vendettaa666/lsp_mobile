import 'package:flutter/material.dart';
import '../../../models/aspirasi_model.dart';
import '../../../services/aspirasi_service.dart';
import '../../../services/kategori_service.dart';
import 'package:intl/intl.dart';

class AspirasiDetailScreen extends StatefulWidget {
  final Aspirasi aspirasi;

  const AspirasiDetailScreen({super.key, required this.aspirasi});

  @override
  State<AspirasiDetailScreen> createState() => _AspirasiDetailScreenState();
}

class _AspirasiDetailScreenState extends State<AspirasiDetailScreen> {
  final AspirasiService _aspirasiService = AspirasiService();
  final KategoriService _kategoriService = KategoriService();
  final _tanggapanController = TextEditingController();
  
  late StatusLaporan _selectedStatus;

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.aspirasi.status;
    _tanggapanController.text = widget.aspirasi.tanggapan ?? '';
  }

  void _updateStatus() {
    _aspirasiService.updateStatus(
      widget.aspirasi.id,
      _selectedStatus,
      _tanggapanController.text.isEmpty ? null : _tanggapanController.text,
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Status berhasil diupdate')),
    );
    Navigator.pop(context);
  }

  void _deleteAspirasi() {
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
              _aspirasiService.delete(widget.aspirasi.id);
              Navigator.pop(context);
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
    final kategori = _kategoriService.getById(widget.aspirasi.idKategori);
    final dateFormat = DateFormat('dd MMM yyyy HH:mm');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Aspirasi'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: _deleteAspirasi,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('NIS Siswa', widget.aspirasi.nisSiswa),
            _buildInfoRow('Kategori', kategori?.nama ?? 'Tidak diketahui'),
            _buildInfoRow('Lokasi', widget.aspirasi.lokasi),
            _buildInfoRow('Tanggal', dateFormat.format(widget.aspirasi.tanggal)),
            const SizedBox(height: 16),
            const Text('Keterangan:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(widget.aspirasi.keterangan),
            const SizedBox(height: 24),
            const Text('Status:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<StatusLaporan>(
              value: _selectedStatus,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: StatusLaporan.values.map((status) {
                String label;
                switch (status) {
                  case StatusLaporan.pending:
                    label = 'Pending';
                    break;
                  case StatusLaporan.inProgress:
                    label = 'Diproses';
                    break;
                  case StatusLaporan.completed:
                    label = 'Selesai';
                    break;
                }
                return DropdownMenuItem(
                  value: status,
                  child: Text(label),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedStatus = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            const Text('Tanggapan:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextFormField(
              controller: _tanggapanController,
              decoration: const InputDecoration(
                hintText: 'Masukkan tanggapan...',
                border: OutlineInputBorder(),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _updateStatus,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Update Status'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tanggapanController.dispose();
    super.dispose();
  }
}
