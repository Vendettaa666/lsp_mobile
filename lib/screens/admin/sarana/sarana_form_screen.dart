import 'package:flutter/material.dart';
import '../../../models/sarana_model.dart';
import '../../../services/sarana_service.dart';
import '../../../services/kategori_service.dart';

class SaranaFormScreen extends StatefulWidget {
  final Sarana? sarana;

  const SaranaFormScreen({super.key, this.sarana});

  @override
  State<SaranaFormScreen> createState() => _SaranaFormScreenState();
}

class _SaranaFormScreenState extends State<SaranaFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _lokasiController = TextEditingController();
  // final _kelayakanController = TextEditingController();
  final _keteranganController = TextEditingController();
  
  final SaranaService _saranaService = SaranaService();
  final KategoriService _kategoriService = KategoriService();
  
  int? _selectedKategoriId;

  @override
  void initState() {
    super.initState();
    if (widget.sarana != null) {
      _namaController.text = widget.sarana!.nama;
      _lokasiController.text = widget.sarana!.lokasi;
      // _kelayakanController.text = widget.sarana!.kelayakan.toString();
      _keteranganController.text = widget.sarana!.keterangan;
      _selectedKategoriId = widget.sarana!.idKategori;
    }
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      if (_selectedKategoriId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pilih kategori terlebih dahulu')),
        );
        return;
      }

      final sarana = Sarana(
        id: widget.sarana?.id ?? 0,
        nama: _namaController.text,
        idKategori: _selectedKategoriId!,
        lokasi: _lokasiController.text,
        // kelayakan: int.parse(_kelayakanController.text),
        keterangan: _keteranganController.text,
      );

      if (widget.sarana == null) {
        _saranaService.add(sarana);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sarana berhasil ditambahkan')),
        );
      } else {
        _saranaService.update(sarana);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sarana berhasil diupdate')),
        );
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final kategoriList = _kategoriService.getAll();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.sarana == null ? 'Tambah Sarana' : 'Edit Sarana'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Sarana',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama sarana tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                value: _selectedKategoriId,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                ),
                items: kategoriList.map((kategori) {
                  return DropdownMenuItem(
                    value: kategori.id,
                    child: Text(kategori.nama),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedKategoriId = value;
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
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Lokasi tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // TextFormField(
              //   controller: _kelayakanController,
              //   decoration: const InputDecoration(
              //     labelText: 'Kelayakan (0-100)',
              //     border: OutlineInputBorder(),
              //   ),
              //   keyboardType: TextInputType.number,
              //   validator: (value) {
              //     if (value == null || value.isEmpty) {
              //       return 'Kelayakan tidak boleh kosong';
              //     }
              //     final kelayakan = int.tryParse(value);
              //     if (kelayakan == null || kelayakan < 0 || kelayakan > 100) {
              //       return 'Kelayakan harus antara 0-100';
              //     }
              //     return null;
              //   },
              // ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _keteranganController,
                decoration: const InputDecoration(
                  labelText: 'Keterangan',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Keterangan tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Simpan'),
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
    _namaController.dispose();
    _lokasiController.dispose();
    // _kelayakanController.dispose();
    _keteranganController.dispose();
    super.dispose();
  }
}
