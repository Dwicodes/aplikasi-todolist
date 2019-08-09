import 'package:flutter/material.dart';
import '../models/task.dart';

/// Widget untuk menampilkan satu item tugas dalam list
/// Menyediakan fitur checkbox, tampilan text, dan tombol hapus
class TaskItem extends StatelessWidget {
  /// Data tugas yang akan ditampilkan
  final Task task;
  
  /// Callback ketika status tugas diubah (selesai/belum selesai)
  final VoidCallback onToggleComplete;
  
  /// Callback ketika tugas dihapus
  final VoidCallback onDelete;

  /// Constructor untuk TaskItem widget
  const TaskItem({
    super.key,
    required this.task,
    required this.onToggleComplete,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      // Memberikan sedikit margin dan elevation untuk tampilan kartu
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 2,
      child: ListTile(
        /// Checkbox untuk menandai tugas selesai/belum selesai
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: (_) => onToggleComplete(),
          activeColor: Colors.green,
        ),
        
        /// Konten utama: judul dan deskripsi tugas
        title: Text(
          task.title,
          style: TextStyle(
            // Coret teks jika tugas sudah selesai
            decoration: task.isCompleted 
                ? TextDecoration.lineThrough 
                : TextDecoration.none,
            // Ubah warna teks jika tugas sudah selesai
            color: task.isCompleted 
                ? Colors.grey 
                : null,
            fontWeight: FontWeight.w500,
          ),
        ),
        
        /// Subtitle untuk deskripsi (jika ada)
        subtitle: task.description != null && task.description!.isNotEmpty
            ? Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  task.description!,
                  style: TextStyle(
                    decoration: task.isCompleted 
                        ? TextDecoration.lineThrough 
                        : TextDecoration.none,
                    color: task.isCompleted 
                        ? Colors.grey 
                        : Colors.grey[600],
                  ),
                ),
              )
            : null,
        
        /// Tombol hapus di sebelah kanan
        trailing: IconButton(
          icon: const Icon(
            Icons.delete_outline,
            color: Colors.red,
          ),
          onPressed: () {
            // Tampilkan dialog konfirmasi sebelum menghapus
            _showDeleteConfirmation(context);
          },
          tooltip: 'Hapus tugas',
        ),
        
        /// Tambahkan padding untuk spacing yang lebih baik
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
      ),
    );
  }

  /// Menampilkan dialog konfirmasi sebelum menghapus tugas
  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hapus Tugas'),
          content: Text('Apakah Anda yakin ingin menghapus tugas "${task.title}"?'),
          actions: [
            // Tombol Batal
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Tutup dialog
              },
              child: const Text('Batal'),
            ),
            // Tombol Hapus
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Tutup dialog
                onDelete(); // Panggil callback untuk menghapus tugas
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }
}
