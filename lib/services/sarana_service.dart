import '../models/sarana_model.dart';

class SaranaService {
  static final SaranaService _instance = SaranaService._internal();
  factory SaranaService() => _instance;
  SaranaService._internal();

  final List<Sarana> _saranaList = [
    Sarana(
      id: 1,
      nama: 'Meja Kelas',
      idKategori: 2,
      lokasi: 'Kelas 10A',
      // kelayakan: 80,
      keterangan: 'Kondisi baik',
    ),
    Sarana(
      id: 2,
      nama: 'Kursi Kelas',
      idKategori: 2,
      lokasi: 'Kelas 10A',
      // kelayakan: 75,
      keterangan: 'Beberapa kursi goyang',
    ),
  ];

  int _nextId = 3;

  List<Sarana> getAll() => List.unmodifiable(_saranaList);

  Sarana? getById(int id) {
    try {
      return _saranaList.firstWhere((s) => s.id == id);
    } catch (e) {
      return null;
    }
  }

  void add(Sarana sarana) {
    _saranaList.add(Sarana(
      id: _nextId++,
      nama: sarana.nama,
      idKategori: sarana.idKategori,
      lokasi: sarana.lokasi,
      // kelayakan: sarana.kelayakan,
      keterangan: sarana.keterangan,
    ));
  }

  void update(Sarana sarana) {
    final index = _saranaList.indexWhere((s) => s.id == sarana.id);
    if (index != -1) {
      _saranaList[index] = sarana;
    }
  }

  void delete(int id) {
    _saranaList.removeWhere((s) => s.id == id);
  }
}
