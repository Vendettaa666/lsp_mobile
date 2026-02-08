# 📱 Aplikasi Sarana Prasarana Mobile

Aplikasi mobile untuk mengelola sarana prasarana sekolah dengan sistem pelaporan aspirasi dari siswa.

## 🎯 Fitur Utama

### ✅ Untuk Admin:
- **Dashboard** dengan statistik aspirasi real-time
- **CRUD Kategori** - Kelola kategori sarana prasarana
- **CRUD Sarana** - Kelola data sarana prasarana
- **Kelola Aspirasi** - Lihat, update status, dan tanggapi aspirasi siswa
- **Bottom Navigation Bar** untuk navigasi mudah

### ✅ Untuk Siswa:
- **Dashboard** dengan informasi profil
- **Input Aspirasi** - Laporkan masalah sarana prasarana
- **Aspirasi Saya** - Lihat status dan tanggapan aspirasi
- **Bottom Navigation Bar** untuk navigasi mudah

## 🚀 Quick Start

```bash
# 1. Install dependencies
flutter pub get

# 2. Jalankan aplikasi
flutter run
```

## 🔐 Akun Default

### Admin:
```
Username: admin
Password: 123
```

### Siswa:
```
NIS: 12345 | Password: 123 (Budi Santoso)
NIS: 67890 | Password: 123 (Siti Aminah)
```

## 📁 Struktur Project

```
lib/
├── config/          # Konfigurasi aplikasi (routes)
├── models/          # Data models (User, Aspirasi, Sarana, Kategori)
├── services/        # Business logic & data management
├── screens/         # UI screens
│   ├── admin/      # Admin screens (Dashboard, CRUD)
│   ├── auth/       # Login & Register
│   └── siswa/      # Siswa screens (Home, Aspirasi)
├── widgets/         # Reusable widgets (Bottom Nav Bar)
└── main.dart        # Entry point
```

## 🎨 Teknologi

- **Flutter** ^3.10.8
- **Dart** ^3.10.8
- **Material Design 3**
- **intl** ^0.19.0 (format tanggal)

## 📊 Arsitektur

### Service Layer Pattern:
```
UI (Screens) → Services → Models → Data
```

### Singleton Services:
- `AuthService` - Autentikasi & session management
- `AspirasiService` - CRUD aspirasi
- `SaranaService` - CRUD sarana
- `KategoriService` - CRUD kategori

## 🎯 Alur Aplikasi

### 1. Login
```
User Input → AuthService → Validation → Dashboard
```

### 2. Siswa Input Aspirasi
```
Form Input → Validation → AspirasiService.add() → Success
```

### 3. Admin Update Status
```
Detail Aspirasi → Update Form → AspirasiService.updateStatus() → Success
```

### 4. Admin CRUD Sarana/Kategori
```
List Screen → Form Screen → Service CRUD → Success
```

## 📱 Screenshots

### Admin:
- ✅ Dashboard dengan statistik
- ✅ List aspirasi dengan status badge
- ✅ Form CRUD sarana & kategori
- ✅ Detail aspirasi dengan update status

### Siswa:
- ✅ Home dengan card profil
- ✅ Form input aspirasi
- ✅ List aspirasi dengan expansion tile
- ✅ Status dan tanggapan admin

## 🔧 Fitur Teknis

### ✅ Implementasi:
- [x] Service Layer (tidak ada data statis)
- [x] Bottom Navigation Bar
- [x] CRUD lengkap semua entitas
- [x] Form validation
- [x] Relasi data (Foreign Key)
- [x] Status management
- [x] Session management
- [x] Responsive UI
- [x] Material Design 3

### ⚠️ Catatan:
- Data disimpan di **memory** (tidak persistent)
- Untuk production, gunakan database (SQLite/Firebase)

## 📚 Dokumentasi

| File | Deskripsi |
|------|-----------|
| `QUICK_START.md` | Panduan cepat memulai |
| `DOKUMENTASI_CRUD.md` | Dokumentasi teknis lengkap |
| `CARA_PENGGUNAAN.md` | Panduan penggunaan untuk user |
| `CHANGELOG.md` | Daftar perubahan dan fitur baru |
| `TESTING_GUIDE.md` | Panduan testing aplikasi |
| `STRUKTUR_APLIKASI.txt` | Diagram struktur aplikasi |

## 🧪 Testing

Total **28 test cases** mencakup:
- Login & Autentikasi (5 test cases)
- CRUD Kategori (5 test cases)
- CRUD Sarana (5 test cases)
- Aspirasi Siswa (5 test cases)
- Kelola Aspirasi Admin (4 test cases)
- Dashboard Admin (2 test cases)
- Bottom Navigation (2 test cases)

Lihat `TESTING_GUIDE.md` untuk detail.

## 🎯 Sesuai Diagram Database

Aplikasi ini dibangun sesuai dengan diagram yang diberikan:

### ✅ Entitas:
- **Input Aspirasi** (username, password, id_aspirasi, id_kategori, lokasi, keterangan, feedback)
- **Sarana** (id_pelaporan, nis, id_kategori, lokasi, keterangan)
- **Kategori** (id_kategori, kel_kategori)

### ✅ Relasi:
- Aspirasi → Kategori (via id_kategori)
- Sarana → Kategori (via id_kategori)

## 🚀 Pengembangan Selanjutnya

Untuk production, tambahkan:
- [ ] Database persistent (SQLite/Hive/Firebase)
- [ ] Upload foto untuk aspirasi
- [ ] Push notifications
- [ ] Export laporan PDF
- [ ] Grafik statistik
- [ ] Filter & search
- [ ] Multi-role management
- [ ] API integration
- [ ] Offline mode
- [ ] Unit tests

## 👨‍💻 Developer

Aplikasi ini dibuat dengan Flutter menggunakan:
- Clean Architecture
- Service Layer Pattern
- Singleton Pattern
- Material Design 3
- Bottom Navigation Pattern

## 📄 License

This project is for educational purposes.

## 🤝 Contributing

Untuk berkontribusi:
1. Fork repository
2. Create feature branch
3. Commit changes
4. Push to branch
5. Create Pull Request

## 📞 Support

Jika ada pertanyaan atau masalah:
1. Baca dokumentasi di folder project
2. Cek `TESTING_GUIDE.md` untuk troubleshooting
3. Lihat `CARA_PENGGUNAAN.md` untuk panduan lengkap

---

**Status:** ✅ Production Ready (dengan catatan data tidak persistent)

**Last Updated:** 2026-02-08

**Version:** 1.0.0
