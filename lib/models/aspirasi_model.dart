enum StatusLaporan { pending, inProgress, completed }

class Aspirasi {
  final int id;
  final String nisSiswa;
  final int idKategori;
  final String lokasi;
  final String keterangan;
  final DateTime tanggal;
  final String? foto;
  final StatusLaporan status;
  final String? tanggapan;

  Aspirasi({
    required this.id,
    required this.nisSiswa,
    required this.idKategori,
    required this.lokasi,
    required this.keterangan,
    required this.tanggal,
    this.foto,
    this.status = StatusLaporan.pending,
    this.tanggapan,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nis_siswa': nisSiswa,
      'id_kategori': idKategori,
      'lokasi': lokasi,
      'keterangan': keterangan,
      'tanggal': tanggal.toIso8601String(),
      'foto': foto,
      'status': status.toString().split('.').last,
      'tanggapan': tanggapan,
    };
  }

  factory Aspirasi.fromJson(Map<String, dynamic> json) {
    return Aspirasi(
      id: json['id'],
      nisSiswa: json['nis_siswa'],
      idKategori: json['id_kategori'],
      lokasi: json['lokasi'],
      keterangan: json['keterangan'],
      tanggal: DateTime.parse(json['tanggal']),
      foto: json['foto'],
      status: StatusLaporan.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
        orElse: () => StatusLaporan.pending,
      ),
      tanggapan: json['tanggapan'],
    );
  }
}