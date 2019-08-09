import 'package:flutter/material.dart';
import '../models/task.dart';

/// Dialog untuk menambahkan tugas baru
/// Menyediakan form input untuk judul dan deskripsi tugas
class AddTaskDialog extends StatefulWidget {
  /// Callback yang dipanggil ketika tugas baru berhasil dibuat
  final Function(Task) onTaskAdded;

  /// Constructor untuk AddTaskDialog
  const AddTaskDialog({
    super.key,
    required this.onTaskAdded,
  });

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  /// Controller untuk input judul tugas
  final TextEditingController _titleController = TextEditingController();
  
  /// Controller untuk input deskripsi tugas
  final TextEditingController _descriptionController = TextEditingController();
  
  /// Key untuk validasi form
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // Bersihkan controller ketika widget dihancurkan
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Tambah Tugas Baru',
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Input field untuk judul tugas
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul Tugas *',
                hintText: 'Masukkan judul tugas...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.title),
              ),
              maxLength: 100,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Judul tugas tidak boleh kosong';
                }
                if (value.trim().length < 3) {
                  return 'Judul tugas minimal 3 karakter';
                }
                return null;
              },
              textCapitalization: TextCapitalization.sentences,
              autofocus: true,
            ),
            
            const SizedBox(height: 16),
            
            /// Input field untuk deskripsi tugas (opsional)
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi (Opsional)',
                hintText: 'Masukkan deskripsi tugas...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 3,
              maxLength: 300,
              textCapitalization: TextCapitalization.sentences,
              validator: (value) {
                // Deskripsi opsional, tapi jika diisi harus valid
                if (value != null && value.trim().isNotEmpty && value.trim().length < 5) {
                  return 'Deskripsi minimal 5 karakter jika diisi';
                }
                return null;
              },
            ),
          ],
        ),
      ),
      actions: [
        /// Tombol Batal
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text('Batal'),
        ),
        
        /// Tombol Simpan
        ElevatedButton(
          onPressed: _saveTask,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          child: const Text('Simpan'),
        ),
      ],
    );
  }

  /// Method untuk menyimpan tugas baru
  void _saveTask() {
    // Validasi form input
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Ambil nilai dari controller dan trim whitespace
    final String title = _titleController.text.trim();
    final String description = _descriptionController.text.trim();

    // Buat task baru dengan ID unik menggunakan timestamp
    final Task newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description.isEmpty ? null : description,
      createdAt: DateTime.now(),
    );

    // Panggil callback untuk menambahkan tugas
    widget.onTaskAdded(newTask);

    // Tutup dialog
    Navigator.of(context).pop();

    // Tampilkan snackbar konfirmasi
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Tugas "$title" berhasil ditambahkan'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
