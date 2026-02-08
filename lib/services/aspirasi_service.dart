import '../models/aspirasi_model.dart';

class AspirasiService {
  static final AspirasiService _instance = AspirasiService._internal();
  factory AspirasiService() => _instance;
  AspirasiService._internal();

  final List<Aspirasi> _aspirasiList = [
    Aspirasi(
      id: 1,
      nisSiswa: '12345',
      idKategori: 1,
      lokasi: 'Kelas 10A',
      keterangan: 'Banyak sampah berserakan dan baunya tidak sedap.',
      tanggal: DateTime.parse('2026-02-01 10:30:00'),
      status: StatusLaporan.pending,
    ),
    Aspirasi(
      id: 2,
      nisSiswa: '67890',
      idKategori: 2,
      lokasi: 'Lapangan Olahraga',
      keterangan: 'Ring basket patah, sangat berbahaya.',
      tanggal: DateTime.parse('2026-01-25 08:15:00'),
      status: StatusLaporan.inProgress,
      tanggapan: 'Sedang dalam proses pengelasan.',
    ),
  ];

  int _nextId = 3;

  List<Aspirasi> getAll() => List.unmodifiable(_aspirasiList);

  List<Aspirasi> getByNis(String nis) {
    return _aspirasiList.where((a) => a.nisSiswa == nis).toList();
  }

  Aspirasi? getById(int id) {
    try {
      return _aspirasiList.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  void add(Aspirasi aspirasi) {
    _aspirasiList.add(Aspirasi(
      id: _nextId++,
      nisSiswa: aspirasi.nisSiswa,
      idKategori: aspirasi.idKategori,
      lokasi: aspirasi.lokasi,
      keterangan: aspirasi.keterangan,
      tanggal: aspirasi.tanggal,
      foto: aspirasi.foto,
      status: aspirasi.status,
      tanggapan: aspirasi.tanggapan,
    ));
  }

  void update(Aspirasi aspirasi) {
    final index = _aspirasiList.indexWhere((a) => a.id == aspirasi.id);
    if (index != -1) {
      _aspirasiList[index] = aspirasi;
    }
  }

  void delete(int id) {
    _aspirasiList.removeWhere((a) => a.id == id);
  }

  void updateStatus(int id, StatusLaporan status, String? tanggapan) {
    final index = _aspirasiList.indexWhere((a) => a.id == id);
    if (index != -1) {
      final old = _aspirasiList[index];
      _aspirasiList[index] = Aspirasi(
        id: old.id,
        nisSiswa: old.nisSiswa,
        idKategori: old.idKategori,
        lokasi: old.lokasi,
        keterangan: old.keterangan,
        tanggal: old.tanggal,
        foto: old.foto,
        status: status,
        tanggapan: tanggapan,
      );
    }
  }
}
