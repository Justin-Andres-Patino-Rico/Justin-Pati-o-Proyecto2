/// Representa una colección de objetos y sus totales calculados.
class Coleccion {
  const Coleccion({
    this.id,
    required this.nombre,
    required this.tipo,
    required this.color,
    required this.creadoEn,
    this.numObjetos = 0,
    this.costeTotalCent = 0,
  });

  final int? id;
  final String nombre;
  final String tipo;

  /// Color ARGB elegido por el usuario.
  final int color;
  final DateTime creadoEn;

  /// Datos calculados por la consulta de la lista (no se guardan en la tabla).
  final int numObjetos;
  final int costeTotalCent;

  /// Convierte la colección al formato almacenado en SQLite.
  Map<String, Object?> toMap() => {
        'id': id,
        'nombre': nombre,
        'tipo': tipo,
        'color': color,
        'creado_en': creadoEn.toIso8601String(),
      };

  /// Crea una colección a partir de una fila de la base de datos.
  factory Coleccion.fromMap(Map<String, Object?> m) => Coleccion(
        id: m['id'] as int?,
        nombre: m['nombre'] as String,
        tipo: m['tipo'] as String,
        color: m['color'] as int,
        creadoEn: DateTime.parse(m['creado_en'] as String),
        numObjetos: (m['num_objetos'] as int?) ?? 0,
        costeTotalCent: (m['coste_total_cent'] as int?) ?? 0,
      );
}