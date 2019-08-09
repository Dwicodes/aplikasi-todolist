import 'package:flutter/material.dart';
import 'pages/home_page.dart';

/// Entry point utama aplikasi To-Do List
/// Aplikasi sederhana untuk mengelola tugas harian
void main() {
  runApp(const TodoApp());
}

/// Widget utama aplikasi
class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      /// Konfigurasi dasar aplikasi
      title: 'To-Do List App',
      debugShowCheckedModeBanner: false,
      
      /// Tema aplikasi menggunakan Material Design
      theme: ThemeData(
        /// Skema warna utama aplikasi
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        
        /// Font family untuk konsistensi tipografi
        fontFamily: 'Roboto',
        
        /// Konfigurasi AppBar theme
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        
        /// Konfigurasi card theme
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        
        /// Konfigurasi floating action button theme
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        
        /// Konfigurasi input decoration theme
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.blue, width: 2),
          ),
        ),
        
        /// Menggunakan Material 3 design system
        useMaterial3: true,
      ),
      
      /// Halaman utama aplikasi
      home: const HomePage(),
    );
  }
}
