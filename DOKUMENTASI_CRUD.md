# Dokumentasi Aplikasi Sarana Prasarana Mobile

## Struktur Aplikasi

Aplikasi ini telah dibangun dengan arsitektur yang terstruktur menggunakan Flutter dengan fitur CRUD lengkap dan Bottom Navigation Bar.

### 📁 Struktur Folder

```
lib/
├── config/
│   └── routes.dart                 # Konfigurasi routing aplikasi
├── models/
│   ├── aspirasi_model.dart         # Model data Aspirasi
│   ├── kategori_model.dart         # Model data Kategori
│   ├── sarana_model.dart           # Model data Sarana
│   └── user_model.dart             # Model data User (Admin & Siswa)
├── services/
│   ├── aspirasi_service.dart       # Service CRUD Aspirasi
│   ├── auth_service.dart           # Service Autentikasi
│   ├── kategori_service.dart       # Service CRUD Kategori
│   └── sarana_service.dart         # Service CRUD Sarana
├── screens/
│   ├── admin/
│   │   ├── admin_dashboard.dart    # Dashboard Admin dengan statistik
│   │   ├── admin_main_screen.dart  # Main screen dengan bottom nav
│   │   ├── aspirasi_detail_screen.dart  # Detail & update aspirasi
│   │   ├── aspirasi_list_screen.dart    # List semua aspirasi
│   │   ├── kategori_form_screen.dart    # Form tambah/edit kategori
│   │   ├── kategori_list_screen.dart    # List kategori
│   │   ├── sarana_form_screen.dart      # Form tambah/edit sarana
│   │   └── sarana_list_screen.dart      # List sarana
│   ├── auth/
│   │   ├── login_screen.dart       # Halaman login
│   │   └── register_screen.dart    # Halaman registrasi siswa
│   └── siswa/
│       ├── aspirasi_siswa_screen.dart   # List aspirasi siswa
│       ├── home_screen.dart             # Home siswa
│       ├── input_aspirasi_screen.dart   # Form input aspirasi
│       └── siswa_main_screen.dart       # Main screen dengan bottom nav
├── widgets/
│   └── bottom_nav_bar.dart         # Widget Bottom Navigation Bar
└── main.dart                       # Entry point aplikasi
```

## 🎯 Fitur Aplikasi

### Untuk Admin:
1. **Dashboard** - Melihat statistik aspirasi (Total, Pending, Diproses, Selesai)
2. **Kelola Aspirasi** - Melihat, update status, dan hapus aspirasi
3. **Kelola Sarana** - CRUD sarana prasarana
4. **Kelola Kategori** - CRUD kategori

### Untuk Siswa:
1. **Home** - Dashboard siswa dengan informasi profil
2. **Aspirasi Saya** - Melihat dan menghapus aspirasi yang dibuat
3. **Input Aspirasi** - Membuat aspirasi baru

## 🔐 Akun Default

### Admin:
- Username: `admin`
- Password: `123`

### Siswa:
- NIS: `12345` | Password: `123` (Budi Santoso - XII RPL 1)
- NIS: `67890` | Password: `123` (Siti Aminah - XI TKJ 2)

## 📊 Alur Data (Sesuai Diagram)

### 1. Input Aspirasi
```
Siswa → Input (username, password) → Login
     → Input (id_aspirasi, id_kategori, lokasi, keterangan, feedback)
     → Aspirasi Service → Simpan Data
```

### 2. Sarana
```
Admin → Kelola Sarana
     → CRUD (id_pelaporan, nis, id_kategori, lokasi, keterangan)
     → Sarana Service → Simpan/Update/Hapus Data
```

### 3. Kategori
```
Admin → Kelola Kategori
     → CRUD (id_kategori, kel_kategori)
     → Kategori Service → Simpan/Update/Hapus Data
```

## 🚀 Cara Menjalankan

1. Install dependencies:
```bash
flutter pub get
```

2. Jalankan aplikasi:
```bash
flutter run
```

## 📝 Perubahan dari Versi Sebelumnya

### ✅ Yang Sudah Diperbaiki:
1. **Menghapus data statis** - Semua data dummy di `lib/data/data_dummy.dart` sudah tidak digunakan
2. **Implementasi Service Layer** - Data sekarang dikelola melalui service classes
3. **Bottom Navigation Bar** - Ditambahkan untuk navigasi yang lebih mudah
4. **CRUD Lengkap** - Semua entitas (Aspirasi, Sarana, Kategori) memiliki fitur Create, Read, Update, Delete
5. **Relasi Data** - Aspirasi dan Sarana sekarang menggunakan `id_kategori` (integer) bukan string
6. **UI/UX Improvement** - Dashboard dengan statistik, card design yang lebih baik

### 🔄 Migrasi Data:
Model `Aspirasi` sekarang menggunakan:
- `idKategori: int` (sebelumnya `kategori: String`)
- Relasi dengan tabel Kategori melalui foreign key

## 🎨 Komponen UI

### Bottom Navigation Bar (Admin):
- Home (Dashboard)
- Aspirasi (List Aspirasi)
- Sarana (List Sarana)
- Kategori (List Kategori)

### Bottom Navigation Bar (Siswa):
- Home (Dashboard)
- Aspirasi Saya (List Aspirasi Siswa)
- Input Aspirasi (Form Input)

## 📱 Screenshot Fitur

### Admin:
- Dashboard dengan card statistik
- List aspirasi dengan status badge
- Form CRUD sarana dengan dropdown kategori
- Form CRUD kategori

### Siswa:
- Home dengan card profil
- List aspirasi dengan expansion tile
- Form input aspirasi dengan validasi

## 🔧 Teknologi

- **Flutter SDK**: ^3.10.8
- **Dart**: ^3.10.8
- **Dependencies**:
  - cupertino_icons: ^1.0.8
  - intl: ^0.19.0 (untuk format tanggal)

## 📌 Catatan Penting

1. Data disimpan dalam memory (tidak persistent), akan hilang saat aplikasi ditutup
2. Untuk implementasi production, gunakan database seperti SQLite atau Firebase
3. Validasi form sudah diterapkan di semua input
4. Status aspirasi: Pending → In Progress → Completed
5. Siswa hanya bisa menghapus aspirasi dengan status "Pending"

## 🎯 Pengembangan Selanjutnya

Untuk pengembangan lebih lanjut, bisa ditambahkan:
1. Database persistent (SQLite/Hive/Firebase)
2. Upload foto untuk aspirasi
3. Notifikasi push
4. Export laporan ke PDF
5. Grafik statistik
6. Filter dan search
7. Multi-role user management
