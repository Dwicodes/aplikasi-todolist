# To-Do List App

Aplikasi **To-Do List** sederhana yang dibuat menggunakan Flutter untuk tugas kuliah. Aplikasi ini memungkinkan pengguna untuk mengelola tugas harian dengan fitur CRUD (Create, Read, Update, Delete) dan penyimpanan data lokal.

## 📱 Fitur Aplikasi

### Fitur Utama
- ✅ **Tambah Tugas Baru** - Menambahkan tugas dengan judul dan deskripsi opsional
- ✅ **Tandai Selesai/Belum Selesai** - Mengubah status tugas dengan checkbox
- ✅ **Hapus Tugas** - Menghapus tugas dengan konfirmasi dialog
- ✅ **Penyimpanan Lokal** - Data tersimpan secara otomatis menggunakan SharedPreferences
- ✅ **Filter Tugas** - Melihat semua tugas, yang selesai, atau yang belum selesai
- ✅ **Statistik** - Menampilkan jumlah total, selesai, dan tersisa

### Fitur Tambahan
- 🎨 **Material Design** - UI yang rapi dan modern
- 📊 **Dashboard Statistik** - Overview tugas dengan tampilan yang informatif
- 💾 **Auto Save** - Data otomatis tersimpan setiap kali ada perubahan
- 🔍 **Empty State** - Tampilan khusus ketika tidak ada tugas
- ⚡ **Performa Ringan** - Aplikasi cepat dan responsive

## 🏗️ Struktur Proyek

```
lib/
├── main.dart              # Entry point aplikasi
├── models/                # Data models dan services
│   ├── task.dart          # Model untuk data tugas
│   └── task_service.dart  # Service untuk mengelola data lokal
├── pages/                 # Halaman-halaman aplikasi
│   └── home_page.dart     # Halaman utama aplikasi
└── widgets/               # Komponen UI yang dapat digunakan ulang
    ├── task_item.dart     # Widget untuk item tugas individual
    └── add_task_dialog.dart # Dialog untuk menambah tugas baru
```

## 🛠️ Teknologi yang Digunakan

- **Flutter** (SDK terbaru) - Framework cross-platform untuk Android & iOS
- **Dart** - Bahasa pemrograman
- **shared_preferences** - Penyimpanan data lokal
- **Material Design 3** - Design system Google untuk UI yang konsisten

## 📋 Prasyarat

Sebelum menjalankan aplikasi, pastikan Anda telah menginstall:

1. **Flutter SDK** (versi 3.8.1 atau lebih baru)
   - Download dari: https://flutter.dev/docs/get-started/install
   
2. **Android Studio** atau **VS Code** dengan ekstensi Flutter
   - Android Studio: https://developer.android.com/studio
   - VS Code: https://code.visualstudio.com/

3. **Android SDK** untuk development Android
   - Biasanya sudah termasuk dengan Android Studio

4. **Emulator Android** atau **Device Android** untuk testing

## 🚀 Cara Instalasi dan Menjalankan

### 1. Clone atau Download Project
```bash
# Jika menggunakan Git
git clone https://github.com/Dwicodes/flutter-todo-list.git
cd to-do-list

# Atau extract file ZIP ke folder pilihan Anda
```

### 2. Install Dependencies
```bash
# Masuk ke direktori project
cd to-do-list

# Install semua dependencies yang dibutuhkan
flutter pub get
```

### 3. Verifikasi Setup Flutter
```bash
# Cek apakah Flutter sudah terinstall dengan benar
flutter doctor

# Pastikan tidak ada error critical (tanda ✗)
# Warning (tanda !) untuk iOS bisa diabaikan jika hanya develop untuk Android
```

### 4. Setup Emulator Android

#### Menggunakan Android Studio:
1. Buka Android Studio
2. Pilih **AVD Manager** (Android Virtual Device)
3. Klik **Create Virtual Device**
4. Pilih device (contoh: Pixel 5)
5. Pilih system image (contoh: API 33, Android 13)
6. Klik **Finish** dan jalankan emulator

#### Menggunakan Command Line:
```bash
# Lihat daftar emulator yang tersedia
flutter emulators

# Jalankan emulator (ganti nama_emulator dengan nama yang muncul)
flutter emulators --launch nama_emulator
```

### 5. Menjalankan Aplikasi

```bash
# Pastikan emulator sudah berjalan atau device terhubung
flutter devices

# Jalankan aplikasi dalam mode debug
flutter run

# Atau jalankan dalam mode release (lebih cepat)
flutter run --release
```

## 📱 Cara Menggunakan Aplikasi

### 1. Menambah Tugas Baru
- Klik tombol **+** (floating action button) di pojok kanan bawah
- Isi **Judul Tugas** (wajib, minimal 3 karakter)
- Isi **Deskripsi** (opsional, minimal 5 karakter jika diisi)
- Klik tombol **Simpan**

### 2. Menandai Tugas Selesai/Belum Selesai
- Klik **checkbox** di sebelah kiri tugas
- Tugas yang selesai akan tampil dengan teks dicoret dan warna abu-abu

### 3. Menghapus Tugas
- Klik ikon **hapus** (🗑️) di sebelah kanan tugas
- Konfirmasi penghapusan pada dialog yang muncul
- Klik **Hapus** untuk mengkonfirmasi

### 4. Filter Tugas
- Klik ikon **filter** (☰) di pojok kanan atas AppBar
- Pilih filter yang diinginkan:
  - **Semua Tugas** - Menampilkan semua tugas
  - **Belum Selesai** - Hanya tugas yang belum selesai
  - **Sudah Selesai** - Hanya tugas yang sudah selesai

### 5. Melihat Statistik
- **Header dashboard** menampilkan:
  - **Total** - Jumlah semua tugas
  - **Selesai** - Jumlah tugas yang sudah selesai (hijau)
  - **Tersisa** - Jumlah tugas yang belum selesai (oranye)

## 🧪 Testing dan Debugging

### Menjalankan Tests
```bash
# Jalankan semua unit tests
flutter test

# Jalankan test dengan coverage
flutter test --coverage
```

### Hot Reload untuk Development
- Setelah menjalankan `flutter run`, Anda bisa:
  - Tekan **r** untuk hot reload (reload cepat)
  - Tekan **R** untuk hot restart (restart penuh)
  - Tekan **q** untuk quit

### Debug Mode
```bash
# Jalankan dalam mode debug dengan informasi lengkap
flutter run --debug

# Lihat log detail
flutter logs
```

## 🔧 Troubleshooting

### Problem Umum dan Solusi

1. **Error: "Flutter command not found"**
   ```bash
   # Tambahkan Flutter ke PATH di file .bashrc atau .zshrc
   export PATH="$PATH:/path/to/flutter/bin"
   ```

2. **Error: "No connected devices"**
   ```bash
   # Cek device yang tersedia
   flutter devices
   
   # Jalankan emulator
   flutter emulators --launch nama_emulator
   ```

3. **Error: "Gradle build failed"**
   ```bash
   # Clean project dan rebuild
   flutter clean
   flutter pub get
   flutter run
   ```

4. **Error: "SharedPreferences tidak berfungsi"**
   - Pastikan dependencies sudah terinstall: `flutter pub get`
   - Restart aplikasi untuk inisialisasi ulang

5. **UI tidak responsive di device lama**
   - Jalankan dalam mode release: `flutter run --release`
   - Aplikasi akan lebih cepat di mode release

## 📚 Penjelasan Kode untuk Dosen

### Arsitektur Aplikasi
- **MVC Pattern** - Model (Task), View (Widgets), Controller (Services)
- **State Management** - Menggunakan StatefulWidget untuk reactive UI
- **Data Persistence** - SharedPreferences untuk penyimpanan lokal
- **Error Handling** - Try-catch untuk menangani error dan user feedback

### File Penting
1. **models/task.dart** - Model data dengan serialisasi JSON
2. **models/task_service.dart** - Business logic untuk CRUD operations
3. **pages/home_page.dart** - UI utama dengan state management
4. **widgets/** - Reusable components dengan separation of concerns

### Best Practices yang Diimplementasikan
- ✅ **Clean Code** - Kode rapi dengan komentar yang jelas
- ✅ **Error Handling** - Penanganan error yang proper
- ✅ **User Experience** - Feedback yang informatif untuk user
- ✅ **Performance** - Efficient state management dan widget building
- ✅ **Maintainability** - Struktur modular yang mudah dikembangkan

## 📄 Lisensi

Project ini dibuat untuk keperluan tugas kuliah dan dapat digunakan sebagai referensi pembelajaran Flutter.

---

## 👨‍💻 Informasi Developer

**Nama**: Dwi Rahman Noor Haqi  
**NIM**: A11.2018.10921  
**Mata Kuliah**: Pemrograman Perangkat Bergerak    

---

## 📞 Support

Jika ada pertanyaan atau masalah dalam menjalankan aplikasi:

1. Cek troubleshooting section di atas
2. Baca dokumentasi Flutter: https://flutter.dev/docs
3. Hubungi developer melalui email atau platform yang tersedia

**Happy Coding! 🚀**
// Update README
