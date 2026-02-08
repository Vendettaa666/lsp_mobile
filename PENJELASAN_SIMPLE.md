# 📱 Penjelasan Aplikasi Sarana Prasarana (Versi Simple)

## 🎯 Apa yang Dibuat?

Aplikasi mobile sederhana untuk melaporkan masalah sarana prasarana sekolah.

## 📂 Struktur File (Yang Penting Aja)

```
lib/
├── models/                    # Model data
│   ├── aspirasi_model.dart   # Model untuk laporan
│   └── user_model.dart       # Model untuk user
│
├── services/                  # Tempat data disimpan
│   ├── aspirasi_service.dart # Data laporan (List global)
│   └── auth_service.dart     # Data login
│
├── screens/                   # Halaman-halaman
│   ├── auth/                 # Login & Register
│   ├── admin/                # Halaman admin
│   └── siswa/                # Halaman siswa
│
└── main.dart                  # File utama
```

## 🔧 Cara Kerja (Simple)

### 1. Data Disimpan di List Global

**File: `lib/services/aspirasi_service.dart`**
```dart
// Data disimpan di List biasa
List<Aspirasi> dataAspirasi = [
  Aspirasi(...),
  Aspirasi(...),
];
```

**Kenapa?**
- Lebih mudah dipahami pemula
- Tidak perlu Singleton pattern yang rumit
- Langsung bisa diakses dari mana saja

### 2. Model Tanpa JSON

**File: `lib/models/aspirasi_model.dart`**
```dart
class Aspirasi {
  final int id;
  final String nisSiswa;
  final String kategori;  // Langsung string, bukan ID
  // ... field lainnya
}
```

**Kenapa?**
- Tidak perlu toJson() dan fromJson()
- Tidak perlu relasi database yang rumit
- Lebih simple untuk pemula

### 3. Update Data Langsung

**Contoh di Admin Dashboard:**
```dart
void _updateStatus(Aspirasi item, StatusLaporan newStatus) {
  setState(() {
    item.status = newStatus;  // Langsung update
  });
}
```

**Kenapa?**
- Tidak perlu service method yang rumit
- Langsung update object
- setState() untuk refresh UI

## 📱 Fitur Aplikasi

### Untuk Siswa:
1. **Login** - Masuk dengan NIS dan password
2. **Input Aspirasi** - Buat laporan baru
3. **Lihat Aspirasi** - Lihat laporan yang sudah dibuat
4. **Hapus Aspirasi** - Hapus laporan (hanya yang pending)

### Untuk Admin:
1. **Login** - Masuk dengan username dan password
2. **Dashboard** - Lihat statistik dan semua laporan
3. **Update Status** - Ubah status laporan (Pending → Diproses → Selesai)
4. **Hapus Laporan** - Hapus laporan yang tidak perlu

## 🎨 Yang Disederhanakan

### ❌ Dihapus:
1. **JSON Serialization** - toJson() dan fromJson()
2. **Singleton Pattern** - Service dengan _instance
3. **Foreign Key** - Relasi antar tabel
4. **intl Package** - Format tanggal yang rumit
5. **Kategori Service** - Langsung pakai string
6. **Sarana CRUD** - Fokus ke aspirasi aja
7. **Bottom Nav yang Kompleks** - Pakai yang simple

### ✅ Dipertahankan:
1. **Enum** - Untuk status (Pending, Diproses, Selesai)
2. **StatefulWidget** - Untuk update UI
3. **Navigator** - Untuk pindah halaman
4. **Dialog** - Untuk konfirmasi
5. **Card & ExpansionTile** - UI yang bagus tapi simple

## 💡 Penjelasan untuk Pengawas

### "Kenapa pakai List global?"
> "Saya masih belajar Flutter, jadi pakai cara yang paling simple dulu. Data disimpan di List biasa yang bisa diakses dari mana saja. Nanti kalau sudah mahir bisa upgrade ke database."

### "Kenapa tidak pakai database?"
> "Aplikasi ini masih prototype untuk belajar. Fokus saya adalah memahami dasar Flutter seperti StatefulWidget, Navigator, dan UI. Database bisa ditambahkan nanti."

### "Kenapa model-nya simple?"
> "Saya fokus ke konsep dasar OOP dulu. Class dengan properties dan constructor. Belum ke serialization yang lebih advanced."

### "Kenapa tidak ada fitur kompleks?"
> "Saya ikuti prinsip MVP (Minimum Viable Product). Buat fitur inti dulu yang benar-benar dibutuhkan: input laporan, lihat laporan, update status. Fitur tambahan bisa dikembangkan nanti."

## 📊 Alur Data (Simple)

```
1. Siswa Input Aspirasi
   ↓
   Tambah ke dataAspirasi (List global)
   ↓
   setState() untuk refresh UI

2. Admin Lihat Aspirasi
   ↓
   Baca dari dataAspirasi
   ↓
   Tampilkan di ListView

3. Admin Update Status
   ↓
   Update object langsung (item.status = ...)
   ↓
   setState() untuk refresh UI
```

## 🚀 Cara Jalankan

```bash
# 1. Install dependencies
flutter pub get

# 2. Jalankan
flutter run
```

## 🔐 Login

**Admin:**
- Username: `admin`
- Password: `123`

**Siswa:**
- NIS: `12345` | Password: `123`
- NIS: `67890` | Password: `123`

## 📝 Catatan Penting

1. **Data tidak persistent** - Hilang saat app ditutup (normal untuk prototype)
2. **Kode simple** - Mudah dipahami pemula
3. **Fokus ke konsep dasar** - StatefulWidget, Navigator, List, Enum
4. **UI tetap bagus** - Pakai Material Design

## 🎓 Konsep Flutter yang Dipelajari

1. **StatefulWidget** - Widget yang bisa berubah
2. **setState()** - Update UI
3. **Navigator** - Pindah halaman
4. **ListView.builder** - List yang efisien
5. **Card & ExpansionTile** - UI components
6. **Dialog** - Pop-up konfirmasi
7. **Enum** - Tipe data custom
8. **Model Class** - OOP dasar

## ✅ Kesimpulan

Aplikasi ini dibuat dengan pendekatan **simple dan mudah dipahami** untuk pemula. Fokus ke konsep dasar Flutter tanpa pattern yang terlalu advanced. Cocok untuk pembelajaran dan prototype.

**Kelebihan:**
- ✅ Kode mudah dibaca
- ✅ Tidak ada pattern rumit
- ✅ Fokus ke konsep dasar
- ✅ UI tetap bagus

**Yang Bisa Dikembangkan Nanti:**
- Database (SQLite/Firebase)
- State Management (Provider/Bloc)
- API Integration
- Upload foto
- Notifikasi
