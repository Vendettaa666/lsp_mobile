import '../models/aspirasi_model.dart';

// Data aspirasi global - lebih simple untuk pemula
List<Aspirasi> dataAspirasi = [
  Aspirasi(
    id: 1,
    nisSiswa: '12345',
    kategori: 'Kebersihan',
    lokasi: 'Kelas 10A',
    keterangan: 'Banyak sampah berserakan dan baunya tidak sedap.',
    tanggal: DateTime.now(),
    status: StatusLaporan.pending,
  ),
  Aspirasi(
    id: 2,
    nisSiswa: '67890',
    kategori: 'Fasilitas',
    lokasi: 'Lapangan Olahraga',
    keterangan: 'Ring basket patah, sangat berbahaya.',
    tanggal: DateTime.now(),
    status: StatusLaporan.inProgress,
    tanggapan: 'Sedang dalam proses perbaikan.',
  ),
];

// Counter untuk ID baru
int nextAspirasiId = 3;
