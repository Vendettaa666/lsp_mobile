import '../models/user_model.dart';
import '../models/aspirasi_model.dart';

// ==========================================
// 1. DATA ADMIN
// ==========================================
List<Admin> dataAdmin = [
  Admin(username: "admin", password: "123"),
];

// ==========================================
// 2. DATA SISWA
// ==========================================
List<Siswa> dataSiswa = [
  Siswa(
    nis: "12345", 
    nama: "Vendettaa", 
    kelas: "XII RPL 1", 
    password: "123"
  ),
  Siswa(
    nis: "67890", 
    nama: "RPL WELL", 
    kelas: "XI TKJ 2", 
    password: "123"
  ),
];

// ==========================================
// 3. DATA ASPIRASI (Perbaikan Error)
// ==========================================
List<Aspirasi> dummyAspirasi = [
  // Item 1
  Aspirasi(
    id: 1,
    nisSiswa: '12345', 
    kategori: 'Kebersihan',
    lokasi: 'Kelas 10A',
    // PERBAIKAN DI SINI:
    keterangan: 'Banyak sampah berserakan dan baunya tidak sedap.', // String
    tanggal: DateTime.parse('2026-02-01 10:30:00'), // DateTime
    status: StatusLaporan.pending,
    foto: 'assets/images/aspirasi1.jpg', 
    tanggapan: null,
  ),

  // Item 2
  Aspirasi(
    id: 2,
    nisSiswa: '67890', 
    kategori: 'Fasilitas',
    lokasi: 'Lapangan Olahraga',
    keterangan: 'Ring basket patah, sangat berbahaya.',
    tanggal: DateTime.parse('2026-01-25 08:15:00'),
    status: StatusLaporan.inProgress,
    foto: 'assets/images/aspirasi2.jpg',
    tanggapan: 'Sedang dalam proses pengelasan.',
  ),

  // Item 3
  Aspirasi(
    id: 3,
    nisSiswa: '12345', // Punya Budi
    kategori: 'Keamanan',
    lokasi: 'Pintu Gerbang',
    keterangan: 'Engsel pintu gerbang samping lepas.',
    tanggal: DateTime.parse('2025-12-10 14:00:00'),
    status: StatusLaporan.completed,
    foto: 'assets/images/aspirasi3.jpg',
    tanggapan: 'Sudah diperbaiki oleh satpam.',
  ),

  // Item 4
  Aspirasi(
    id: 4,
    nisSiswa: '67890', // Punya Siti
    kategori: 'Lainnya',
    lokasi: 'Perpustakaan',
    keterangan: 'AC mati total, ruangan panas.',
    tanggal: DateTime.now(), // Mengambil waktu sekarang
    status: StatusLaporan.pending,
    foto: null, // Boleh null
    tanggapan: null,
  ),
];