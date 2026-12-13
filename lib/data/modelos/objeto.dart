import '../../utils/formato.dart';
import 'estado_objeto.dart';

/// Un objeto coleccionable que pertenece a una colección (HU-05 a HU-11).
class Objeto {
  const Objeto({
    this.id,
    required this.coleccionId,
    required this.nombre,
    this.descripcion,
    this.cantidad = 1,
    this.precioCompraCent,
    this.fechaCompra,
    this.lugarCompra,
    this.estado = EstadoObjeto.excelente,
    required this.creadoEn,
  });

  final int? id;
  final int coleccionId;
  final String nombre;
  final String? descripcion;
  final int cantidad;

  /// Precio de compra de UNA unidad, en céntimos.
  final int? precioCompraCent;
  final DateTime? fechaCompra;
  final String? lugarCompra;
  final EstadoObjeto estado;
  final DateTime creadoEn;

  /// Coste total de compra (precio por cantidad), o null si no se indicó precio.
  int? get costeTotalCent =>
      precioCompraCent == null ? null : precioCompraCent! * cantidad;

  /// Convierte el objeto al formato almacenado en SQLite.
  Map<String, Object?> toMap() => {
        'id': id,
        'coleccion_id': coleccionId,
        'nombre': nombre,
        'descripcion': descripcion,
        'cantidad': cantidad,
        'precio_compra_cent': precioCompraCent,
        'fecha_compra': fechaCompra == null ? null : Formato.fechaIso(fechaCompra!),
        'lugar_compra': lugarCompra,
        'estado': estado.codigo,
        'creado_en': creadoEn.toIso8601String(),
      };

  /// Crea un objeto a partir de una fila de la base de datos.
  factory Objeto.fromMap(Map<String, Object?> m) {
    final fecha = m['fecha_compra'] as String?;
    return Objeto(
      id: m['id'] as int?,
      coleccionId: m['coleccion_id'] as int,
      nombre: m['nombre'] as String,
      descripcion: m['descripcion'] as String?,
      cantidad: m['cantidad'] as int,
      precioCompraCent: m['precio_compra_cent'] as int?,
      fechaCompra: fecha == null ? null : DateTime.parse(fecha),
      lugarCompra: m['lugar_compra'] as String?,
      estado: EstadoObjeto.desde(m['estado'] as String?),
      creadoEn: DateTime.parse(m['creado_en'] as String),
    );
  }
}