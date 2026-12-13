import 'package:flutter/material.dart';

/// Todos los pares texto/fondo se han comprobado con contraste mínimo 4,5:1 (WCAG AA).
class AppPaleta {
  const AppPaleta({
    required this.esOscura,
    required this.fondo,
    required this.superficie,
    required this.superficieAlta,
    required this.borde,
    required this.texto,
    required this.textoSuave,
    required this.primario,
    required this.primarioTexto,
    required this.dorado,
    required this.positivo,
    required this.negativo,
    required this.sobreNegativo,
  });

  final bool esOscura;
  final Color fondo;
  final Color superficie;
  final Color superficieAlta;
  final Color borde;
  final Color texto;
  final Color textoSuave;

  /// Color de relleno de botones (el texto encima es blanco).
  final Color primario;

  /// Variante del primario para texto, iconos y bordes sobre el fondo.
  final Color primarioTexto;
  final Color dorado;
  final Color positivo;
  final Color negativo;

  /// Color del texto que va sobre un relleno [negativo] (botón de eliminar).
  final Color sobreNegativo;

  static const AppPaleta oscura = AppPaleta(
    esOscura: true,
    fondo: Color(0xFF12141A),
    superficie: Color(0xFF1C1F29),
    superficieAlta: Color(0xFF252937),
    borde: Color(0xFF2E3345),
    texto: Color(0xFFF2F3F7),
    textoSuave: Color(0xFF8B90A0),
    primario: Color(0xFF6657E0),
    primarioTexto: Color(0xFF9A8DF7),
    dorado: Color(0xFFF4B942),
    positivo: Color(0xFF2ECC8F),
    negativo: Color(0xFFFF5C6C),
    sobreNegativo: Color(0xFF1B0509),
  );

  static const AppPaleta clara = AppPaleta(
    esOscura: false,
    fondo: Color(0xFFF5F6FA),
    superficie: Color(0xFFFFFFFF),
    superficieAlta: Color(0xFFECEEF5),
    borde: Color(0xFFDDE0EA),
    texto: Color(0xFF1B1E28),
    textoSuave: Color(0xFF5E6478),
    primario: Color(0xFF5B4BD6),
    primarioTexto: Color(0xFF5B4BD6),
    dorado: Color(0xFF9A6B00),
    positivo: Color(0xFF137A50),
    negativo: Color(0xFFC62F42),
    sobreNegativo: Color(0xFFFFFFFF),
  );

  /// Paleta que corresponde al tema actual (claro u oscuro).
  static AppPaleta de(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? oscura : clara;
}

/// Temas Material 3 de la aplicación.
class AppTheme {
  const AppTheme._();

  static ThemeData oscuro() => _construir(AppPaleta.oscura, Brightness.dark);

  static ThemeData claro() => _construir(AppPaleta.clara, Brightness.light);

  static ThemeData _construir(AppPaleta p, Brightness brillo) {
    final esquema = ColorScheme(
      brightness: brillo,
      primary: p.primario,
      onPrimary: Colors.white,
      secondary: p.dorado,
      onSecondary: p.esOscura ? const Color(0xFF1B1400) : Colors.white,
      error: p.negativo,
      onError: p.sobreNegativo,
      surface: p.superficie,
      onSurface: p.texto,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: esquema,
      scaffoldBackgroundColor: p.fondo,
    );
  }
}