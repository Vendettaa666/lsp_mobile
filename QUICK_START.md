# ⚡ Quick Start Guide

## 🚀 Jalankan Aplikasi

```bash
# 1. Install dependencies
flutter pub get

# 2. Jalankan aplikasi
flutter run
```

## 🔐 Login Cepat

### Admin:
```
Username: admin
Password: 123
```

### Siswa:
```
NIS: 12345
Password: 123
```

## 📱 Navigasi Cepat

### Admin (4 Tab):
1. **Home** → Dashboard & Statistik
2. **Aspirasi** → Kelola Aspirasi
3. **Sarana** → Kelola Sarana (CRUD)
4. **Kategori** → Kelola Kategori (CRUD)

### Siswa (3 Tab):
1. **Home** → Dashboard Profil
2. **Aspirasi Saya** → List Aspirasi
3. **Input Aspirasi** → Form Input

## ✨ Fitur Utama

### ✅ CRUD Lengkap:
- **Kategori**: Create, Read, Update, Delete
- **Sarana**: Create, Read, Update, Delete
- **Aspirasi**: Create, Read, Update, Delete

### ✅ Bottom Navigation Bar:
- Admin: 4 menu
- Siswa: 3 menu

### ✅ Tidak Ada Data Statis:
- Semua data dikelola melalui Service Layer
- Data tersimpan di memory (hilang saat app ditutup)

## 📊 Struktur Singkat

```
lib/
├── models/          # Data models
├── services/        # Business logic & data management
├── screens/         # UI screens
│   ├── admin/      # Admin screens
│   ├── auth/       # Login & Register
│   └── siswa/      # Siswa screens
├── widgets/         # Reusable widgets
└── config/          # App configuration
```

## 🎯 Test Scenario

### 1. Test Login:
- Login sebagai admin → Lihat dashboard
- Logout → Login sebagai siswa

### 2. Test CRUD Kategori (Admin):
- Tambah kategori baru
- Edit kategori
- Hapus kategori

### 3. Test CRUD Sarana (Admin):
- Tambah sarana baru
- Pilih kategori dari dropdown
- Edit sarana
- Hapus sarana

### 4. Test Aspirasi (Siswa):
- Input aspirasi baru
- Lihat di "Aspirasi Saya"
- Hapus aspirasi (hanya yang pending)

### 5. Test Update Status (Admin):
- Lihat aspirasi di tab Aspirasi
- Klik aspirasi → Update status
- Tambah tanggapan
- Lihat perubahan di dashboard

## 📝 Catatan Penting

⚠️ **Data tidak persistent** - Data hilang saat app ditutup

✅ **Semua form tervalidasi** - Isi dengan benar

✅ **Status aspirasi**: Pending → Diproses → Selesai

✅ **Siswa hanya bisa hapus aspirasi pending**

## 🐛 Troubleshooting

```bash
# Jika error, coba:
flutter clean
flutter pub get
flutter run

# Cek Flutter:
flutter doctor
```

## 📚 Dokumentasi Lengkap

- `DOKUMENTASI_CRUD.md` - Dokumentasi teknis lengkap
- `CARA_PENGGUNAAN.md` - Panduan penggunaan detail
- `CHANGELOG.md` - Daftar perubahan

## 🎉 Selesai!

Aplikasi siap digunakan dengan fitur CRUD lengkap dan Bottom Navigation Bar!
