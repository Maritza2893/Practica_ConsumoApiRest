
import 'package:flutter/material.dart';

class AppTheme {
  // PALETA DE COLORES
  static const Color primario = Color(0xFF244B5A);
  static const Color secundario = Color(0xFFB8D4C2);
  static const Color fondo = Color(0xFFF5F3EE);
  static const Color texto = Color(0xFF263238);
  static const Color error = Color(0xFFB94A48);

  // Colores para el modo oscuro
  static const Color fondoOscuro = Color(0xFF152125);
  static const Color superficieOscura = Color(0xFF243438);

  // TEMA CLARO
  static final ThemeData light = _crearTema(false);

  // TEMA OSCURO
  static final ThemeData dark = _crearTema(true);

  // CONFIGURACIÓN GENERAL DEL TEMA
  static ThemeData _crearTema(bool oscuro) {
    final ColorScheme colores = ColorScheme.fromSeed(
      seedColor: primario,
      brightness: oscuro ? Brightness.dark : Brightness.light,
      primary: oscuro ? secundario : primario,
      onPrimary: oscuro ? primario : Colors.white,
      secondary: secundario,
      onSecondary: texto,
      surface: oscuro ? superficieOscura : Colors.white,
      onSurface: oscuro ? Colors.white : texto,
      error: oscuro ? const Color(0xFFEF9A9A) : error,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colores,

      // Fondo de las pantallas
      scaffoldBackgroundColor: oscuro ? fondoOscuro : fondo,

      // Encabezados
      appBarTheme: AppBarTheme(
        backgroundColor: oscuro
            ? superficieOscura
            : primario,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),

      // Tipografía
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: colores.onSurface,
        ),
        headlineMedium: TextStyle(
          fontSize: 24,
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
      ),

      // Campos de texto
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colores.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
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
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: colores.error,
          ),
        ),
      ),

      // Botones elevados
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colores.primary,
          foregroundColor: colores.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Botones rellenos
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colores.primary,
          foregroundColor: colores.onPrimary,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      // Botones con borde
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colores.primary,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          side: BorderSide(
            color: colores.primary,
          ),
        ),
      ),

      // Botón flotante
      floatingActionButtonTheme:
          FloatingActionButtonThemeData(
        backgroundColor: colores.primary,
        foregroundColor: colores.onPrimary,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),

      // Iconos
      iconTheme: IconThemeData(
        color: colores.primary,
        size: 24,
      ),

      // Mensajes de confirmación
      snackBarTheme: SnackBarThemeData(
        backgroundColor: oscuro
            ? secundario
            : primario,
        contentTextStyle: TextStyle(
          color: oscuro ? texto : Colors.white,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),

      // Indicadores de carga
      progressIndicatorTheme:
          ProgressIndicatorThemeData(
        color: colores.primary,
      ),
    );
  }
}
