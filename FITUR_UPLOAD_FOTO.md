# Dokumentasi Fitur Upload Foto Aspirasi

## Overview
Fitur ini memungkinkan siswa untuk mengupload foto saat membuat aspirasi, dan admin dapat melihat foto tersebut. Foto diambil dari **kamera atau galeri HP** (mobile device).

## Dependencies
```yaml
image_picker: ^1.0.7    # Untuk akses kamera dan galeri
path_provider: ^2.1.2   # Untuk manajemen path file
```

## Permissions

### Android (`android/app/src/main/AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>

<uses-feature android:name="android.hardware.camera" android:required="false"/>
<uses-feature android:name="android.hardware.camera.autofocus" android:required="false"/>
```

### iOS (`ios/Runner/Info.plist`)
```xml
<key>NSCameraUsageDescription</key>
<string>Aplikasi memerlukan akses kamera untuk mengambil foto aspirasi sarana dan prasarana</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Aplikasi memerlukan akses galeri untuk memilih foto aspirasi sarana dan prasarana</string>
<key>NSPhotoLibraryAddUsageDescription</key>
<string>Aplikasi memerlukan akses untuk menyimpan foto</string>
```

## Implementasi

### 1. Model Aspirasi
Field `foto` sudah ditambahkan di `lib/models/aspirasi_model.dart`:
```dart
class Aspirasi {
  final String? foto;  // Path foto (nullable/opsional)
  // ... fields lainnya
}
```

### 2. Input Aspirasi Screen (`lib/screens/siswa/input_aspirasi_screen.dart`)

#### Fitur:
- **Pilih sumber foto**: Dialog untuk memilih antara Kamera atau Galeri
- **Preview foto**: Menampilkan foto yang dipilih
- **Hapus foto**: Tombol untuk menghapus foto yang sudah dipilih
- **Ganti foto**: Tombol untuk mengganti foto
- **Kompresi otomatis**: Foto dikompres (max 1800x1800, quality 85%)

#### Fungsi Utama:
```dart
// Memilih foto dari kamera atau galeri
Future<void> _pickImage(ImageSource source) async {
  final XFile? pickedFile = await _picker.pickImage(
    source: source,
    maxWidth: 1800,
    maxHeight: 1800,
    imageQuality: 85,
  );
  // ...
}

// Menampilkan dialog pilihan sumber
void _showImageSourceDialog() {
  // Pilihan: Kamera atau Galeri
}

// Menghapus foto
void _removeImage() {
  setState(() {
    _imageFile = null;
    _fotoPath = null;
  });
}
```

### 3. Tampilan Foto untuk Siswa (`lib/screens/siswa/aspirasi_siswa_screen.dart`)

#### Fitur:
- Menampilkan thumbnail foto di list aspirasi
- Tap foto untuk melihat fullscreen dengan zoom
- Indikator jika tidak ada foto

### 4. Tampilan Foto untuk Admin

#### Admin Dashboard (`lib/screens/admin/admin_dashboard.dart`)
- Menampilkan foto di card aspirasi pending
- Tap untuk lihat detail lengkap

#### Detail Aspirasi (`lib/screens/admin/aspirasi/aspirasi_detail_screen.dart`)
- Menampilkan foto dalam ukuran lebih besar
- Tap untuk fullscreen dengan zoom
- Informasi lengkap aspirasi

## Cara Penggunaan

### Untuk Siswa:

1. **Buka Input Aspirasi**
   - Dari dashboard siswa, pilih menu "Input Aspirasi"

2. **Isi Form**
   - Pilih kategori
   - Isi lokasi
   - Isi keterangan

3. **Upload Foto (Opsional)**
   - Tap area "Tap untuk menambahkan foto"
   - Pilih sumber: Kamera atau Galeri
   - Foto akan muncul sebagai preview
   - Bisa dihapus atau diganti jika perlu

4. **Kirim Aspirasi**
   - Tap tombol "KIRIM ASPIRASI"
   - Foto akan tersimpan bersama aspirasi

5. **Lihat Aspirasi**
   - Buka "Aspirasi Saya"
   - Foto akan muncul di list
   - Tap foto untuk zoom/fullscreen

### Untuk Admin:

1. **Dashboard**
   - Foto aspirasi pending akan muncul di card
   - Tap card untuk lihat detail

2. **Detail Aspirasi**
   - Foto ditampilkan lebih besar
   - Tap foto untuk fullscreen
   - Bisa zoom in/out dengan pinch gesture

3. **List Aspirasi**
   - Semua aspirasi dengan foto akan menampilkan thumbnail
   - Filter berdasarkan status tetap berfungsi

## Catatan Teknis

### Storage
- Foto disimpan di path lokal device
- Path foto disimpan di model Aspirasi
- Foto tidak persistent (hilang saat app restart karena menggunakan in-memory storage)

### Optimasi
- Foto otomatis dikompres untuk menghemat storage
- Max resolusi: 1800x1800 pixels
- Quality: 85%

### Limitasi
- Foto bersifat opsional (tidak wajib)
- Satu aspirasi hanya bisa memiliki satu foto
- Foto tidak persistent (untuk persistent storage, perlu implementasi database)

## Testing

### Test di Emulator/Device:
1. Pastikan emulator/device memiliki kamera (atau kamera virtual)
2. Test upload dari kamera
3. Test upload dari galeri
4. Test preview dan zoom foto
5. Test hapus dan ganti foto
6. Test submit dengan dan tanpa foto

### Checklist:
- [ ] Permissions sudah ditambahkan
- [ ] Dependencies sudah terinstall (`flutter pub get`)
- [ ] Bisa pilih foto dari kamera
- [ ] Bisa pilih foto dari galeri
- [ ] Preview foto muncul dengan benar
- [ ] Bisa hapus foto
- [ ] Bisa ganti foto
- [ ] Foto tersimpan saat submit
- [ ] Admin bisa lihat foto
- [ ] Zoom/fullscreen foto berfungsi

## Troubleshooting

### Error: "Permission denied"
- Pastikan permissions sudah ditambahkan di AndroidManifest.xml dan Info.plist
- Restart aplikasi setelah menambahkan permissions
- Di Android 13+, user harus memberikan permission secara manual

### Error: "Camera not available"
- Pastikan device/emulator memiliki kamera
- Cek apakah kamera sudah diaktifkan di emulator settings

### Foto tidak muncul
- Cek apakah path foto tersimpan dengan benar
- Cek apakah file foto masih ada di path tersebut
- Cek console untuk error messages

## Future Improvements
- [ ] Multiple foto per aspirasi
- [ ] Persistent storage (database/cloud)
- [ ] Compress foto lebih optimal
- [ ] Upload progress indicator
- [ ] Edit foto (crop, rotate, filter)
- [ ] Video support
