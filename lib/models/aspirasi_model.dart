// Status laporan aspirasi
enum StatusLaporan { pending, inProgress, completed }

// Model untuk data aspirasi
class Aspirasi {
  final int id;
  final String nisSiswa;
  final String kategori; // Langsung string, lebih simple
  final String lokasi;
  final String keterangan;
  final DateTime tanggal;
  StatusLaporan status;
  String? tanggapan;

  Aspirasi({
    required this.id,
    required this.nisSiswa,
    required this.kategori,
    required this.lokasi,
    required this.keterangan,
    required this.tanggal,
    this.status = StatusLaporan.pending,
    this.tanggapan,
  });
}