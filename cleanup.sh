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
echo "💡 Jalankan 'flutter pub get' untuk regenerate dependencies"
