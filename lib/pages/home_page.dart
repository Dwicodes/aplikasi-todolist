import 'package:flutter/material.dart';
import '../models/task.dart';
import '../models/task_service.dart';
import '../widgets/task_item.dart';
import '../widgets/add_task_dialog.dart';

/// Halaman utama aplikasi To-Do List
/// Menampilkan daftar tugas dan menyediakan fitur CRUD
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  /// Service untuk mengelola data tugas
  final TaskService _taskService = TaskService();
  
  /// Loading state saat inisialisasi aplikasi
  bool _isLoading = true;
  
  /// Filter untuk menampilkan jenis tugas
  TaskFilter _currentFilter = TaskFilter.all;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  /// Inisialisasi aplikasi dan memuat data tugas
  Future<void> _initializeApp() async {
    try {
      await _taskService.init();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error memuat data: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// AppBar dengan judul dan statistik tugas
      appBar: AppBar(
        title: const Text(
          'To-Do List',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue,
        elevation: 0,
        actions: [
          /// Menu untuk filter tugas
          PopupMenuButton<TaskFilter>(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onSelected: (TaskFilter filter) {
              setState(() {
                _currentFilter = filter;
              });
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(
                value: TaskFilter.all,
                child: Text('Semua Tugas'),
              ),
              const PopupMenuItem(
                value: TaskFilter.incomplete,
                child: Text('Belum Selesai'),
              ),
              const PopupMenuItem(
                value: TaskFilter.completed,
                child: Text('Sudah Selesai'),
              ),
            ],
          ),
        ],
      ),
      
      /// Body utama aplikasi
      body: _isLoading 
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                /// Header dengan statistik tugas
                _buildStatsHeader(),
                
                /// Daftar tugas
                Expanded(child: _buildTaskList()),
              ],
            ),
      
      /// Floating Action Button untuk menambah tugas baru
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        backgroundColor: Colors.blue,
        tooltip: 'Tambah Tugas Baru',
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  /// Widget untuk menampilkan statistik tugas
  Widget _buildStatsHeader() {
    final int totalTasks = _taskService.tasks.length;
    final int completedTasks = _taskService.completedTasksCount;
    final int incompleteTasks = _taskService.incompleteTasksCount;

    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Total', totalTasks, Colors.blue),
          _buildStatItem('Selesai', completedTasks, Colors.green),
          _buildStatItem('Tersisa', incompleteTasks, Colors.orange),
        ],
      ),
    );
  }

  /// Widget untuk item statistik individual
  Widget _buildStatItem(String label, int count, Color color) {
    return Column(
      children: [
        Text(
          count.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: color.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }

  /// Widget untuk menampilkan daftar tugas
  Widget _buildTaskList() {
    final List<Task> filteredTasks = _getFilteredTasks();

    if (filteredTasks.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 80), // Space untuk FAB
      itemCount: filteredTasks.length,
      itemBuilder: (context, index) {
        final task = filteredTasks[index];
        return TaskItem(
          task: task,
          onToggleComplete: () => _toggleTaskCompletion(task.id),
          onDelete: () => _deleteTask(task.id),
        );
      },
    );
  }

  /// Widget untuk tampilan ketika tidak ada tugas
  Widget _buildEmptyState() {
    String message;
    IconData icon;
    
    switch (_currentFilter) {
      case TaskFilter.completed:
        message = 'Belum ada tugas yang selesai';
        icon = Icons.check_circle_outline;
        break;
      case TaskFilter.incomplete:
        message = 'Semua tugas sudah selesai!';
        icon = Icons.celebration;
        break;
      default:
        message = 'Belum ada tugas.\nTambah tugas pertama Anda!';
        icon = Icons.assignment_outlined;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  /// Mendapatkan daftar tugas berdasarkan filter yang dipilih
  List<Task> _getFilteredTasks() {
    final List<Task> allTasks = _taskService.tasks;
    
    switch (_currentFilter) {
      case TaskFilter.completed:
        return allTasks.where((task) => task.isCompleted).toList();
      case TaskFilter.incomplete:
        return allTasks.where((task) => !task.isCompleted).toList();
      default:
        return allTasks;
    }
  }

  /// Menampilkan dialog untuk menambah tugas baru
  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) => AddTaskDialog(
        onTaskAdded: _addTask,
      ),
    );
  }

  /// Menambahkan tugas baru
  Future<void> _addTask(Task task) async {
    try {
      await _taskService.addTask(task);
      setState(() {}); // Refresh UI
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error menambah tugas: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// Mengubah status selesai/belum selesai tugas
  Future<void> _toggleTaskCompletion(String taskId) async {
    try {
      await _taskService.toggleTaskCompletion(taskId);
      setState(() {}); // Refresh UI
      
      // Tampilkan feedback
      final task = _taskService.getTaskById(taskId);
      if (task != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              task.isCompleted 
                  ? 'Tugas "${task.title}" selesai!' 
                  : 'Tugas "${task.title}" dibuka kembali',
            ),
            backgroundColor: task.isCompleted ? Colors.green : Colors.orange,
            duration: const Duration(seconds: 1),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error mengubah status tugas: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// Menghapus tugas
  Future<void> _deleteTask(String taskId) async {
    try {
      final task = _taskService.getTaskById(taskId);
      await _taskService.deleteTask(taskId);
      setState(() {}); // Refresh UI
      
      // Tampilkan konfirmasi penghapusan
      if (task != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Tugas "${task.title}" dihapus'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error menghapus tugas: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}

/// Enum untuk filter jenis tugas
enum TaskFilter {
  all,        // Semua tugas
  completed,  // Tugas yang sudah selesai
  incomplete, // Tugas yang belum selesai
}
