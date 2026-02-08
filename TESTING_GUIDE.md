# 🧪 Testing Guide - Aplikasi Sarana Prasarana Mobile

## 📋 Checklist Testing

### ✅ 1. Testing Login & Autentikasi

#### Test Case 1.1: Login Admin
```
Steps:
1. Buka aplikasi
2. Input username: admin
3. Input password: 123
4. Klik LOGIN

Expected Result:
✓ Redirect ke Admin Dashboard
✓ Tampil bottom navigation dengan 4 tab
✓ Tampil statistik aspirasi
```

#### Test Case 1.2: Login Siswa
```
Steps:
1. Buka aplikasi
2. Input NIS: 12345
3. Input password: 123
4. Klik LOGIN

Expected Result:
✓ Redirect ke Home Siswa
✓ Tampil bottom navigation dengan 3 tab
✓ Tampil card profil siswa (Nama, NIS, Kelas)
```

#### Test Case 1.3: Login Gagal
```
Steps:
1. Buka aplikasi
2. Input username: salah
3. Input password: salah
4. Klik LOGIN

Expected Result:
✓ Tampil SnackBar error "Username/NIS atau Password salah!"
✓ Tetap di halaman login
```

#### Test Case 1.4: Registrasi Siswa Baru
```
Steps:
1. Di halaman login, klik "Belum punya akun? Daftar Siswa"
2. Isi form:
   - NIS: 11111
   - Nama: Test User
   - Kelas: X RPL 1
   - Password: test123
3. Klik DAFTAR SEKARANG

Expected Result:
✓ Tampil SnackBar "Registrasi Berhasil! Silakan Login."
✓ Redirect ke halaman login
✓ Bisa login dengan NIS dan password baru
```

#### Test Case 1.5: Logout
```
Steps:
1. Login sebagai admin/siswa
2. Klik icon logout di kanan atas

Expected Result:
✓ Redirect ke halaman login
✓ Session terhapus
```

---

### ✅ 2. Testing CRUD Kategori (Admin)

#### Test Case 2.1: Lihat List Kategori
```
Steps:
1. Login sebagai admin
2. Klik tab "Kategori"

Expected Result:
✓ Tampil list kategori default:
  - Kebersihan
  - Fasilitas
  - Keamanan
  - Lainnya
✓ Setiap item ada icon edit dan delete
✓ Ada floating action button (+)
```

#### Test Case 2.2: Tambah Kategori
```
Steps:
1. Di tab Kategori, klik tombol (+)
2. Isi nama kategori: "Teknologi"
3. Klik SIMPAN

Expected Result:
✓ Tampil SnackBar "Kategori berhasil ditambahkan"
✓ Redirect ke list kategori
✓ Kategori baru muncul di list
```

#### Test Case 2.3: Edit Kategori
```
Steps:
1. Di list kategori, klik icon edit (pensil)
2. Ubah nama kategori: "Kebersihan Kelas"
3. Klik SIMPAN

Expected Result:
✓ Tampil SnackBar "Kategori berhasil diupdate"
✓ Redirect ke list kategori
✓ Nama kategori berubah
```

#### Test Case 2.4: Hapus Kategori
```
Steps:
1. Di list kategori, klik icon delete (sampah)
2. Klik "Hapus" di dialog konfirmasi

Expected Result:
✓ Tampil dialog konfirmasi
✓ Tampil SnackBar "Kategori berhasil dihapus"
✓ Kategori hilang dari list
```

#### Test Case 2.5: Validasi Form Kategori
```
Steps:
1. Klik tombol (+) untuk tambah kategori
2. Kosongkan nama kategori
3. Klik SIMPAN

Expected Result:
✓ Tampil error "Nama kategori tidak boleh kosong"
✓ Form tidak tersubmit
```

---

### ✅ 3. Testing CRUD Sarana (Admin)

#### Test Case 3.1: Lihat List Sarana
```
Steps:
1. Login sebagai admin
2. Klik tab "Sarana"

Expected Result:
✓ Tampil list sarana default
✓ Setiap item menampilkan:
  - Nama sarana
  - Kategori
  - Lokasi
  - Kelayakan (%)
✓ Ada icon edit dan delete
✓ Ada floating action button (+)
```

#### Test Case 3.2: Tambah Sarana
```
Steps:
1. Di tab Sarana, klik tombol (+)
2. Isi form:
   - Nama: "Proyektor"
   - Kategori: Pilih "Fasilitas"
   - Lokasi: "Kelas 10A"
   - Kelayakan: 90
   - Keterangan: "Kondisi baik"
3. Klik SIMPAN

Expected Result:
✓ Tampil SnackBar "Sarana berhasil ditambahkan"
✓ Redirect ke list sarana
✓ Sarana baru muncul di list
```

#### Test Case 3.3: Edit Sarana
```
Steps:
1. Di list sarana, klik icon edit
2. Ubah kelayakan: 85
3. Klik SIMPAN

Expected Result:
✓ Tampil SnackBar "Sarana berhasil diupdate"
✓ Redirect ke list sarana
✓ Data sarana berubah
```

#### Test Case 3.4: Hapus Sarana
```
Steps:
1. Di list sarana, klik icon delete
2. Klik "Hapus" di dialog konfirmasi

Expected Result:
✓ Tampil dialog konfirmasi
✓ Tampil SnackBar "Sarana berhasil dihapus"
✓ Sarana hilang dari list
```

#### Test Case 3.5: Validasi Form Sarana
```
Steps:
1. Klik tombol (+) untuk tambah sarana
2. Isi kelayakan: 150 (di luar range 0-100)
3. Klik SIMPAN

Expected Result:
✓ Tampil error "Kelayakan harus antara 0-100"
✓ Form tidak tersubmit
```

---

### ✅ 4. Testing Aspirasi (Siswa)

#### Test Case 4.1: Input Aspirasi
```
Steps:
1. Login sebagai siswa (NIS: 12345)
2. Klik tab "Input Aspirasi"
3. Isi form:
   - Kategori: Pilih "Kebersihan"
   - Lokasi: "Toilet Lantai 2"
   - Keterangan: "Toilet kotor dan bau"
4. Klik KIRIM ASPIRASI

Expected Result:
✓ Tampil SnackBar "Aspirasi berhasil dikirim"
✓ Form ter-reset
✓ Aspirasi muncul di tab "Aspirasi Saya"
```

#### Test Case 4.2: Lihat Aspirasi Saya
```
Steps:
1. Login sebagai siswa
2. Klik tab "Aspirasi Saya"

Expected Result:
✓ Tampil list aspirasi yang dibuat siswa ini
✓ Setiap item menampilkan:
  - Kategori & Lokasi
  - Tanggal
  - Status badge (warna sesuai status)
✓ Bisa expand untuk lihat detail
```

#### Test Case 4.3: Hapus Aspirasi (Pending)
```
Steps:
1. Di tab "Aspirasi Saya"
2. Expand aspirasi dengan status "Pending"
3. Klik tombol "Hapus"
4. Konfirmasi hapus

Expected Result:
✓ Tampil dialog konfirmasi
✓ Tampil SnackBar "Aspirasi berhasil dihapus"
✓ Aspirasi hilang dari list
```

#### Test Case 4.4: Tidak Bisa Hapus Aspirasi (Diproses/Selesai)
```
Steps:
1. Di tab "Aspirasi Saya"
2. Expand aspirasi dengan status "Diproses" atau "Selesai"

Expected Result:
✓ Tombol "Hapus" tidak muncul
✓ Hanya bisa melihat detail dan tanggapan
```

#### Test Case 4.5: Validasi Form Input Aspirasi
```
Steps:
1. Klik tab "Input Aspirasi"
2. Isi keterangan: "Test" (kurang dari 10 karakter)
3. Klik KIRIM ASPIRASI

Expected Result:
✓ Tampil error "Keterangan minimal 10 karakter"
✓ Form tidak tersubmit
```

---

### ✅ 5. Testing Kelola Aspirasi (Admin)

#### Test Case 5.1: Lihat Semua Aspirasi
```
Steps:
1. Login sebagai admin
2. Klik tab "Aspirasi"

Expected Result:
✓ Tampil semua aspirasi dari semua siswa
✓ Setiap item menampilkan:
  - Kategori & Lokasi
  - Keterangan (2 baris)
  - NIS siswa
  - Status badge
```

#### Test Case 5.2: Lihat Detail Aspirasi
```
Steps:
1. Di tab Aspirasi, klik salah satu aspirasi

Expected Result:
✓ Redirect ke halaman detail
✓ Tampil informasi lengkap:
  - NIS Siswa
  - Kategori
  - Lokasi
  - Tanggal
  - Keterangan
  - Status (dropdown)
  - Tanggapan (textarea)
```

#### Test Case 5.3: Update Status Aspirasi
```
Steps:
1. Buka detail aspirasi
2. Ubah status dari "Pending" ke "Diproses"
3. Isi tanggapan: "Sedang kami proses"
4. Klik "Update Status"

Expected Result:
✓ Tampil SnackBar "Status berhasil diupdate"
✓ Redirect ke list aspirasi
✓ Status badge berubah warna
✓ Tanggapan tersimpan
```

#### Test Case 5.4: Hapus Aspirasi (Admin)
```
Steps:
1. Buka detail aspirasi
2. Klik icon delete di app bar
3. Konfirmasi hapus

Expected Result:
✓ Tampil dialog konfirmasi
✓ Tampil SnackBar "Aspirasi berhasil dihapus"
✓ Redirect ke list aspirasi
✓ Aspirasi hilang dari list
```

---

### ✅ 6. Testing Dashboard Admin

#### Test Case 6.1: Statistik Dashboard
```
Steps:
1. Login sebagai admin
2. Lihat dashboard (tab Home)

Expected Result:
✓ Tampil 4 card statistik:
  - Total (warna ungu)
  - Pending (warna orange)
  - Diproses (warna biru)
  - Selesai (warna hijau)
✓ Angka sesuai dengan jumlah aspirasi
```

#### Test Case 6.2: Quick Update dari Dashboard
```
Steps:
1. Di dashboard, expand salah satu aspirasi
2. Klik tombol "Proses" atau "Selesai"

Expected Result:
✓ Tampil SnackBar "Status berhasil diupdate"
✓ Status badge berubah
✓ Statistik di atas ter-update
```

---

### ✅ 7. Testing Bottom Navigation

#### Test Case 7.1: Navigasi Admin
```
Steps:
1. Login sebagai admin
2. Klik setiap tab di bottom navigation

Expected Result:
✓ Tab Home → Dashboard
✓ Tab Aspirasi → List Aspirasi
✓ Tab Sarana → List Sarana
✓ Tab Kategori → List Kategori
✓ Tab aktif ter-highlight (warna ungu)
```

#### Test Case 7.2: Navigasi Siswa
```
Steps:
1. Login sebagai siswa
2. Klik setiap tab di bottom navigation

Expected Result:
✓ Tab Home → Dashboard Siswa
✓ Tab Aspirasi Saya → List Aspirasi Siswa
✓ Tab Input Aspirasi → Form Input
✓ Tab aktif ter-highlight (warna ungu)
```

---

## 📊 Test Report Template

```
┌─────────────────────────────────────────────────────────────┐
│                    TEST EXECUTION REPORT                     │
├─────────────────────────────────────────────────────────────┤
│ Tanggal Testing: ___________                                │
│ Tester: ___________                                         │
│                                                              │
│ Test Cases:                                                  │
│ ☐ 1. Login & Autentikasi (5 test cases)                    │
│ ☐ 2. CRUD Kategori (5 test cases)                          │
│ ☐ 3. CRUD Sarana (5 test cases)                            │
│ ☐ 4. Aspirasi Siswa (5 test cases)                         │
│ ☐ 5. Kelola Aspirasi Admin (4 test cases)                  │
│ ☐ 6. Dashboard Admin (2 test cases)                        │
│ ☐ 7. Bottom Navigation (2 test cases)                      │
│                                                              │
│ Total: 28 Test Cases                                        │
│ Passed: ___                                                 │
│ Failed: ___                                                 │
│ Blocked: ___                                                │
│                                                              │
│ Notes:                                                       │
│ _____________________________________________________________│
│ _____________________________________________________________│
│ _____________________________________________________________│
└─────────────────────────────────────────────────────────────┘
```

## 🐛 Bug Report Template

```
Bug ID: ___________
Severity: [ ] Critical  [ ] High  [ ] Medium  [ ] Low

Title: ___________________________________________

Steps to Reproduce:
1. ___________________________________________
2. ___________________________________________
3. ___________________________________________

Expected Result:
___________________________________________

Actual Result:
___________________________________________

Screenshot/Video: ___________

Environment:
- Device: ___________
- OS: ___________
- Flutter Version: ___________
```

## ✅ Testing Checklist

### Pre-Testing:
- [ ] Flutter dependencies installed (`flutter pub get`)
- [ ] No compilation errors
- [ ] App runs successfully

### Functional Testing:
- [ ] All login scenarios work
- [ ] All CRUD operations work
- [ ] Form validations work
- [ ] Navigation works correctly
- [ ] Data persistence (in memory) works

### UI/UX Testing:
- [ ] All screens display correctly
- [ ] Bottom navigation works
- [ ] Colors and themes consistent
- [ ] Icons display correctly
- [ ] Text readable and clear

### Edge Cases:
- [ ] Empty states handled
- [ ] Long text handled
- [ ] Special characters handled
- [ ] Multiple rapid clicks handled

## 🎯 Success Criteria

✅ **All 28 test cases passed**
✅ **No critical bugs**
✅ **UI/UX consistent**
✅ **Performance acceptable**

## 📝 Notes

- Data disimpan di memory, akan hilang saat app ditutup
- Test dengan berbagai skenario user
- Perhatikan validasi form
- Cek konsistensi data antar screen
