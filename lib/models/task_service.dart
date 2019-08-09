import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

/// Service untuk mengelola penyimpanan data tugas secara lokal
/// Menggunakan SharedPreferences untuk persistensi data
class TaskService {
  /// Key untuk menyimpan daftar tugas di SharedPreferences
  static const String _tasksKey = 'tasks';
  
  /// Instance SharedPreferences untuk akses ke storage lokal
  late SharedPreferences _prefs;
  
  /// List tugas yang sedang aktif di memori
  List<Task> _tasks = [];
  
  /// Getter untuk mendapatkan daftar tugas
  List<Task> get tasks => List.unmodifiable(_tasks);

  /// Inisialisasi SharedPreferences dan memuat data tugas
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    await _loadTasks();
  }

  /// Memuat daftar tugas dari SharedPreferences
  Future<void> _loadTasks() async {
    try {
      final String? tasksJson = _prefs.getString(_tasksKey);
      if (tasksJson != null) {
        final List<dynamic> tasksList = json.decode(tasksJson);
        _tasks = tasksList
            .map((taskJson) => Task.fromJson(taskJson as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      // Jika terjadi error saat loading, mulai dengan list kosong
      _tasks = [];
    }
  }

  /// Menyimpan daftar tugas ke SharedPreferences
  Future<void> _saveTasks() async {
    try {
      final String tasksJson = json.encode(
        _tasks.map((task) => task.toJson()).toList(),
      );
      await _prefs.setString(_tasksKey, tasksJson);
    } catch (e) {
      // Error handling tanpa print untuk production
    }
  }

  /// Menambahkan tugas baru ke daftar
  Future<void> addTask(Task task) async {
    _tasks.add(task);
    await _saveTasks();
  }

  /// Memperbarui tugas yang sudah ada
  Future<void> updateTask(Task updatedTask) async {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      await _saveTasks();
    }
  }

  /// Menghapus tugas berdasarkan ID
  Future<void> deleteTask(String taskId) async {
    _tasks.removeWhere((task) => task.id == taskId);
    await _saveTasks();
  }

  /// Mengubah status selesai/belum selesai dari tugas
  Future<void> toggleTaskCompletion(String taskId) async {
    final index = _tasks.indexWhere((task) => task.id == taskId);
    if (index != -1) {
      _tasks[index] = _tasks[index].copyWith(
        isCompleted: !_tasks[index].isCompleted,
      );
      await _saveTasks();
    }
  }

  /// Mendapatkan tugas berdasarkan ID
  Task? getTaskById(String taskId) {
    try {
      return _tasks.firstWhere((task) => task.id == taskId);
    } catch (e) {
      return null;
    }
  }

  /// Mendapatkan jumlah tugas yang belum selesai
  int get incompleteTasksCount {
    return _tasks.where((task) => !task.isCompleted).length;
  }

  /// Mendapatkan jumlah tugas yang sudah selesai
  int get completedTasksCount {
    return _tasks.where((task) => task.isCompleted).length;
  }

  /// Menghapus semua tugas (untuk reset data)
  Future<void> clearAllTasks() async {
    _tasks.clear();
    await _saveTasks();
  }
}
