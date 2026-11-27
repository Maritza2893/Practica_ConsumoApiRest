import 'package:flutter/material.dart';

class AppTheme {
  static const Color primario = Color(0xFF244B5A);
  static const Color secundario = Color(0xFFB8D4C2);
  static const Color fondo = Color(0xFFF5F3EE);
  static const Color texto = Color(0xFF263238);
  static const Color error = Color(0xFFB94A48);

  static final ThemeData light = _crearTema(false);
  static final ThemeData dark = _crearTema(true);

  static ThemeData _crearTema(bool oscuro) {
    final colores = ColorScheme.fromSeed(
      seedColor: primario,
      brightness: oscuro ? Brightness.dark : Brightness.light,
      primary: oscuro ? secundario : primario,
      onPrimary: oscuro ? primario : Colors.white,
      secondary: secundario,
      onSecondary: texto,
      surface: oscuro ? const Color(0xFF243438) : Colors.white,
      onSurface: oscuro ? Colors.white : texto,
      error: oscuro ? const Color(0xFFEF9A9A) : error,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colores,
      appBarTheme: AppBarTheme(
        backgroundColor: oscuro ? const Color(0xFF243438) : primario,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      textTheme: TextTheme(
        headlineMedium: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: colores.onSurface,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: colores.onSurface,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: colores.onSurface,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: colores.onSurface,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          color: colores.onSurfaceVariant,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colores.surface,
        prefixIconColor: colores.primary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: colores.outlineVariant,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: colores.primary,
            width: 2,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colores.primary,
        foregroundColor: colores.onPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colores.primary,
      ),
    );
  }
}
