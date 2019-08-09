/// Model untuk representasi data tugas (Task)
/// Berisi struktur data dan method untuk serialisasi JSON
class Task {
  /// ID unik untuk setiap tugas
  final String id;
  
  /// Judul tugas (wajib)
  final String title;
  
  /// Deskripsi tugas (opsional)
  final String? description;
  
  /// Status apakah tugas sudah selesai atau belum
  final bool isCompleted;
  
  /// Waktu pembuatan tugas
  final DateTime createdAt;

  /// Constructor untuk membuat instance Task baru
  Task({
    required this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    required this.createdAt,
  });

  /// Method untuk membuat salinan Task dengan beberapa field yang diubah
  /// Berguna untuk memperbarui status tugas tanpa membuat object baru
  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Konversi Task ke Map untuk disimpan ke SharedPreferences
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Membuat Task dari Map yang diambil dari SharedPreferences
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      isCompleted: json['isCompleted'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  /// Override method toString untuk debugging
  @override
  String toString() {
    return 'Task(id: $id, title: $title, description: $description, isCompleted: $isCompleted, createdAt: $createdAt)';
  }

  /// Override operator == untuk membandingkan Task
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Task && other.id == id;
  }

  /// Override hashCode untuk mendukung perbandingan object
  @override
  int get hashCode => id.hashCode;
}
