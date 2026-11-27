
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
      brightness: oscuro
          ? Brightness.dark
          : Brightness.light,
      primary: oscuro ? secundario : primario,
      onPrimary: oscuro ? primario : Colors.white,
      secondary: secundario,
      onSecondary: texto,
      surface: oscuro
          ? const Color(0xFF243438)
          : Colors.white,
      onSurface: oscuro ? Colors.white : texto,
      error: oscuro
          ? const Color(0xFFEF9A9A)
          : error,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colores,
      scaffoldBackgroundColor: oscuro
          ? const Color(0xFF152125)
          : fondo,
    );
  }
}
