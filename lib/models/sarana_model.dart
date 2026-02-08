class Sarana {
  final int id;
  final String nama;
  final int idKategori;
  final String lokasi;
  // final int kelayakan; // 0-100
  final String keterangan;

  Sarana({
    required this.id,
    required this.nama,
    required this.idKategori,
    required this.lokasi,
    // required this.kelayakan,
    required this.keterangan,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'id_kategori': idKategori,
      'lokasi': lokasi,
      // 'kelayakan': kelayakan,
      'keterangan': keterangan,
    };
  }

  factory Sarana.fromJson(Map<String, dynamic> json) {
    return Sarana(
      id: json['id'],
      nama: json['nama'],
      idKategori: json['id_kategori'],
      lokasi: json['lokasi'],
      // kelayakan: json['kelayakan'],
      keterangan: json['keterangan'],
    );
  }
}
