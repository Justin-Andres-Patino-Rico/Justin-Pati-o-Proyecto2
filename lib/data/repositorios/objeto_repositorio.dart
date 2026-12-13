import '../base_datos.dart';
import '../errores.dart';
import '../modelos/objeto.dart';

/// Todo el SQL de la tabla `objetos`.
class ObjetoRepositorio {
  /// Objetos de una colección, ordenados por nombre (HU-08).
  Future<List<Objeto>> listarPorColeccion(int coleccionId) async {
    final db = await BaseDatos.instancia.db;
    final filas = await db.query(
      'objetos',
      where: 'coleccion_id = ?',
      whereArgs: [coleccionId],
      orderBy: 'nombre COLLATE NOCASE',
    );
    return filas.map(Objeto.fromMap).toList();
  }

  /// Un objeto concreto (HU-09), o null si ya no existe.
  Future<Objeto?> obtener(int id) async {
    final db = await BaseDatos.instancia.db;
    final filas = await db.query('objetos', where: 'id = ?', whereArgs: [id], limit: 1);
    return filas.isEmpty ? null : Objeto.fromMap(filas.first);
  }

  /// Crea (HU-05) o modifica (HU-10) un objeto.
  Future<int> guardar(Objeto o) async {
    if (o.nombre.trim().isEmpty) {
      throw const ErrorValidacion('El nombre es obligatorio');
    }
    if (o.cantidad < 1) {
      throw const ErrorValidacion('La cantidad mínima es 1');
    }
    final db = await BaseDatos.instancia.db;
    final datos = o.toMap()..remove('id');
    if (o.id == null) {
      return db.insert('objetos', datos);
    }
    await db.update('objetos', datos, where: 'id = ?', whereArgs: [o.id]);
    return o.id!;
  }

  /// Elimina un objeto (HU-11).
  Future<void> eliminar(int id) async {
    final db = await BaseDatos.instancia.db;
    await db.delete('objetos', where: 'id = ?', whereArgs: [id]);
  }
}