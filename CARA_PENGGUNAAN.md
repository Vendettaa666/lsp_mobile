# 🚀 Cara Penggunaan Aplikasi Sarana Prasarana Mobile

## 📦 Instalasi

1. Buka terminal di folder project
2. Jalankan perintah:
```bash
flutter pub get
```

3. Jalankan aplikasi:
```bash
flutter run
```

## 🔐 Login

### Login sebagai Admin:
1. Buka aplikasi
2. Masukkan:
   - Username: `admin`
   - Password: `123`
3. Klik LOGIN
4. Anda akan masuk ke Admin Dashboard

### Login sebagai Siswa:
1. Buka aplikasi
2. Masukkan:
   - Username/NIS: `12345` atau `67890`
   - Password: `123`
3. Klik LOGIN
4. Anda akan masuk ke Home Siswa

### Registrasi Siswa Baru:
1. Di halaman login, klik "Belum punya akun? Daftar Siswa"
2. Isi form:
   - NIS
   - Nama Lengkap
   - Kelas
   - Password
3. Klik DAFTAR SEKARANG
4. Login dengan NIS dan password yang baru dibuat

## 👨‍💼 Fitur Admin

### 1. Dashboard (Tab Home)
- Melihat statistik aspirasi:
  - Total aspirasi
  - Jumlah pending
  - Jumlah diproses
  - Jumlah selesai
- Melihat list semua aspirasi
- Update status aspirasi langsung dari dashboard

### 2. Kelola Aspirasi (Tab Aspirasi)
- Melihat semua aspirasi dari siswa
- Klik aspirasi untuk melihat detail
- Update status aspirasi (Pending → Diproses → Selesai)
- Tambahkan tanggapan untuk aspirasi
- Hapus aspirasi

### 3. Kelola Sarana (Tab Sarana)
- Melihat list semua sarana
- Tambah sarana baru (klik tombol + di kanan bawah):
  - Nama sarana
  - Kategori (dropdown)
  - Lokasi
  - Kelayakan (0-100)
  - Keterangan
- Edit sarana (klik icon pensil)
- Hapus sarana (klik icon sampah)

### 4. Kelola Kategori (Tab Kategori)
- Melihat list semua kategori
- Tambah kategori baru (klik tombol + di kanan bawah)
- Edit kategori (klik icon pensil)
- Hapus kategori (klik icon sampah)

**Kategori Default:**
- Kebersihan
- Fasilitas
- Keamanan
- Lainnya

## 👨‍🎓 Fitur Siswa

### 1. Home (Tab Home)
- Melihat informasi profil (Nama, NIS, Kelas)
- Menu navigasi cepat

### 2. Aspirasi Saya (Tab Aspirasi Saya)
- Melihat semua aspirasi yang pernah dibuat
- Melihat status aspirasi (Pending/Diproses/Selesai)
- Melihat tanggapan dari admin (jika ada)
- Hapus aspirasi (hanya yang berstatus Pending)

### 3. Input Aspirasi (Tab Input Aspirasi)
- Membuat aspirasi baru:
  - Pilih kategori (dropdown)
  - Isi lokasi (contoh: Kelas 10A, Lapangan)
  - Isi keterangan (minimal 10 karakter)
- Klik KIRIM ASPIRASI
- Form akan otomatis reset setelah berhasil

## 🎯 Alur Penggunaan

### Alur Siswa Melaporkan Masalah:
1. Login sebagai siswa
2. Klik tab "Input Aspirasi"
3. Pilih kategori masalah
4. Isi lokasi dan keterangan
5. Klik KIRIM ASPIRASI
6. Cek status di tab "Aspirasi Saya"

### Alur Admin Menangani Aspirasi:
1. Login sebagai admin
2. Lihat aspirasi baru di Dashboard atau tab Aspirasi
3. Klik aspirasi untuk melihat detail
4. Update status:
   - Klik "Proses" jika sedang ditangani
   - Klik "Selesai" jika sudah selesai
5. Tambahkan tanggapan (opsional)
6. Klik "Update Status"

### Alur Admin Mengelola Sarana:
1. Login sebagai admin
2. Klik tab "Sarana"
3. Untuk menambah:
   - Klik tombol + di kanan bawah
   - Isi form
   - Klik SIMPAN
4. Untuk mengedit:
   - Klik icon pensil pada sarana
   - Edit data
   - Klik SIMPAN
5. Untuk menghapus:
   - Klik icon sampah
   - Konfirmasi hapus

## ⚠️ Catatan Penting

1. **Data tidak persistent**: Data akan hilang saat aplikasi ditutup karena disimpan di memory
2. **Validasi form**: Semua form memiliki validasi, pastikan mengisi dengan benar
3. **Status aspirasi**: Siswa hanya bisa menghapus aspirasi dengan status "Pending"
4. **Logout**: Klik icon logout di kanan atas untuk keluar

## 🐛 Troubleshooting

### Aplikasi tidak bisa dijalankan:
```bash
flutter clean
flutter pub get
flutter run
```

### Error saat build:
```bash
flutter doctor
```
Pastikan semua komponen Flutter terinstall dengan benar

### Hot reload tidak bekerja:
Tekan `r` di terminal atau klik icon hot reload di IDE

## 📱 Navigasi

### Bottom Navigation Bar Admin:
- 🏠 Home → Dashboard
- 📝 Aspirasi → List Aspirasi
- 📦 Sarana → List Sarana
- 📂 Kategori → List Kategori

### Bottom Navigation Bar Siswa:
- 🏠 Home → Dashboard
- 📋 Aspirasi Saya → List Aspirasi
- ➕ Input Aspirasi → Form Input

## 💡 Tips

1. Gunakan bottom navigation untuk berpindah antar menu
2. Expansion tile pada list aspirasi bisa diklik untuk melihat detail
3. Floating action button (+) untuk menambah data baru
4. Icon pensil untuk edit, icon sampah untuk hapus
5. Semua perubahan langsung tersimpan (dalam memory)
