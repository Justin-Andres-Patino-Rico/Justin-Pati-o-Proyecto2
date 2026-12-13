import 'package:flutter/material.dart';

/// Tipos de colección disponibles y sus iconos.
class TipoColeccion {
  const TipoColeccion._();

  static const String cartas = 'Cartas';
  static const String vinilos = 'Vinilos';
  static const String figuras = 'Figuras';
  static const String videojuegos = 'Videojuegos';
  static const String libros = 'Libros y cómics';
  static const String otros = 'Otros';

  /// Tipos disponibles para mostrar en formularios y filtros.
  static const List<String> todos = [cartas, vinilos, figuras, videojuegos, libros, otros];

  /// Devuelve el icono asociado al tipo de colección.
  static IconData icono(String tipo) {
    switch (tipo) {
      case cartas:
        return Icons.style;
      case vinilos:
        return Icons.album;
      case figuras:
        return Icons.toys;
      case videojuegos:
        return Icons.sports_esports;
      case libros:
        return Icons.menu_book;
      default:
        return Icons.inventory_2;
    }
  }
}

/// Colores que el usuario puede asignar a una colección (valores ARGB).
class ColoresColeccion {
  const ColoresColeccion._();

  static const int porDefecto = 0xFF6657E0;

  static const List<int> todos = [
    0xFF6657E0, // violeta
    0xFFF4B942, // dorado
    0xFF2ECC8F, // verde
    0xFFFF5C6C, // rojo
    0xFF3DA9FC, // azul
    0xFFFF8A4C, // naranja
    0xFFB05CF0, // lila
    0xFF5FD0D0, // turquesa
  ];
}