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
Write-Host "💡 Jalankan 'flutter pub get' untuk regenerate dependencies" -ForegroundColor Cyan
