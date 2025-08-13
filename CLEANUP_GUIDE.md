# File/Folder Cleanup Guide untuk Flutter To-Do List Project

## 📁 File/Folder yang Tidak Penting untuk Dihapus

### 🗑️ **File/Folder yang HARUS Dihapus (Generated/Cache Files)**

#### 1. **Build Artifacts**
- `build/` - Folder hasil compile dan cache build
- `.dart_tool/` - Cache tools Dart
- `.flutter-plugins-dependencies` - Dependencies cache
- `*.iml` files - IntelliJ project files
- `.metadata` - Flutter metadata cache

#### 2. **IDE Configuration (Opsional)**
- `.idea/` - IntelliJ IDEA/Android Studio settings
- `.vscode/` - VS Code settings (opsional, bisa disimpan untuk team)

#### 3. **Platform-specific Build Files**
- `android/app/debug/`
- `android/app/profile/`
- `android/app/release/`
- `ios/Flutter/.last_build_id`

## 🖥️ **Perintah Terminal untuk Menghapus**

### **Windows PowerShell:**
```powershell
# Masuk ke direktori project
cd "f:\up github\to-do-list"

# Hapus folder build dan cache
Remove-Item -Recurse -Force "build"
Remove-Item -Recurse -Force ".dart_tool"
Remove-Item -Force ".flutter-plugins-dependencies" -ErrorAction SilentlyContinue
Remove-Item -Force ".metadata" -ErrorAction SilentlyContinue
Remove-Item -Force "todo_list.iml" -ErrorAction SilentlyContinue

# Hapus IDE settings (opsional)
Remove-Item -Recurse -Force ".idea" -ErrorAction SilentlyContinue

# Hapus Android build artifacts
Remove-Item -Recurse -Force "android\app\debug" -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force "android\app\profile" -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force "android\app\release" -ErrorAction SilentlyContinue

# Clean Flutter cache
flutter clean
```

### **Linux/Mac Terminal:**
```bash
# Masuk ke direktori project
cd "/path/to/to-do-list"

# Hapus folder build dan cache
rm -rf build/
rm -rf .dart_tool/
rm -f .flutter-plugins-dependencies
rm -f .metadata
rm -f todo_list.iml

# Hapus IDE settings (opsional)
rm -rf .idea/

# Hapus Android build artifacts
rm -rf android/app/debug/
rm -rf android/app/profile/
rm -rf android/app/release/

# Clean Flutter cache
flutter clean
```

## 📝 **Script Otomatis untuk Cleanup**

### **Windows PowerShell Script (cleanup.ps1):**
```powershell
# Flutter Project Cleanup Script
Write-Host "🧹 Membersihkan Flutter Project..." -ForegroundColor Green

$foldersToRemove = @("build", ".dart_tool", ".idea")
$filesToRemove = @(".flutter-plugins-dependencies", ".metadata", "todo_list.iml")

# Remove folders
foreach ($folder in $foldersToRemove) {
    if (Test-Path $folder) {
        Write-Host "🗑️  Menghapus folder: $folder" -ForegroundColor Yellow
        Remove-Item -Recurse -Force $folder
    }
}

# Remove files
foreach ($file in $filesToRemove) {
    if (Test-Path $file) {
        Write-Host "🗑️  Menghapus file: $file" -ForegroundColor Yellow
        Remove-Item -Force $file
    }
}

# Flutter clean
Write-Host "🔄 Menjalankan flutter clean..." -ForegroundColor Blue
flutter clean

Write-Host "✅ Cleanup selesai!" -ForegroundColor Green
```

### **Linux/Mac Shell Script (cleanup.sh):**
```bash
#!/bin/bash
# Flutter Project Cleanup Script

echo "🧹 Membersihkan Flutter Project..."

# Define files and folders to remove
folders=("build" ".dart_tool" ".idea")
files=(".flutter-plugins-dependencies" ".metadata" "todo_list.iml")

# Remove folders
for folder in "${folders[@]}"; do
    if [ -d "$folder" ]; then
        echo "🗑️  Menghapus folder: $folder"
        rm -rf "$folder"
    fi
done

# Remove files
for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo "🗑️  Menghapus file: $file"
        rm -f "$file"
    fi
done

# Flutter clean
echo "🔄 Menjalankan flutter clean..."
flutter clean

echo "✅ Cleanup selesai!"
```

## 🛡️ **File yang HARUS TETAP ADA**

### **Essential Project Files:**
- `lib/` - Source code aplikasi
- `test/` - Unit tests
- `pubspec.yaml` - Dependencies configuration
- `pubspec.lock` - Locked dependency versions
- `README.md` - Dokumentasi project
- `analysis_options.yaml` - Dart analysis configuration

### **Platform Files (Diperlukan untuk Build):**
- `android/` - Android platform files (kecuali subfolder debug/profile/release)
- `ios/` - iOS platform files
- `web/` - Web platform files
- `windows/` - Windows platform files
- `linux/` - Linux platform files
- `macos/` - macOS platform files

### **Configuration Files:**
- `.gitignore` - Git ignore rules
- `.github/` - GitHub Actions dan Copilot instructions

## 📋 **Cara Menggunakan Cleanup Script**

### **Windows:**
1. Buat file `cleanup.ps1` di root project
2. Buka PowerShell sebagai Administrator
3. Jalankan: `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser`
4. Jalankan: `.\cleanup.ps1`

### **Linux/Mac:**
1. Buat file `cleanup.sh` di root project
2. Berikan permission: `chmod +x cleanup.sh`
3. Jalankan: `./cleanup.sh`

## 💡 **Tips Tambahan**

### **Before Git Commit:**
```bash
# Pastikan cleanup sebelum commit
flutter clean
flutter pub get
flutter analyze
flutter test
```

### **Regenerate Files:**
```bash
# Setelah cleanup, regenerate dependencies
flutter pub get
flutter pub deps
```

## ⚠️ **PERINGATAN**

**JANGAN HAPUS:**
- Folder `lib/` (source code)
- File `pubspec.yaml` dan `pubspec.lock`
- Folder `.git/` (version control)
- File `README.md`
- Folder `android/`, `ios/`, dll (platform files)

**BOLEH DIHAPUS KAPAN SAJA:**
- Folder `build/`
- Folder `.dart_tool/`
- File `.flutter-plugins-dependencies`
- File `*.iml`

File-file ini akan di-regenerate otomatis saat menjalankan `flutter pub get` atau `flutter run`.
