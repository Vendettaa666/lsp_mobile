import '../models/kategori_model.dart';

class KategoriService {
  static final KategoriService _instance = KategoriService._internal();
  factory KategoriService() => _instance;
  KategoriService._internal();

  final List<Kategori> _kategoriList = [
    Kategori(id: 1, nama: 'Kebersihan'),
    Kategori(id: 2, nama: 'Fasilitas'),
    Kategori(id: 3, nama: 'Keamanan'),
    Kategori(id: 4, nama: 'Lainnya'),
  ];

  int _nextId = 5;

  List<Kategori> getAll() => List.unmodifiable(_kategoriList);

  Kategori? getById(int id) {
    try {
      return _kategoriList.firstWhere((k) => k.id == id);
    } catch (e) {
      return null;
    }
  }

  void add(String nama) {
    _kategoriList.add(Kategori(id: _nextId++, nama: nama));
  }

  void update(int id, String nama) {
    final index = _kategoriList.indexWhere((k) => k.id == id);
    if (index != -1) {
      _kategoriList[index] = Kategori(id: id, nama: nama);
    }
  }

  void delete(int id) {
    _kategoriList.removeWhere((k) => k.id == id);
  }
}
