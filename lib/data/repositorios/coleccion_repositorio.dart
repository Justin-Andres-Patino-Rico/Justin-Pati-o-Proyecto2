import '../base_datos.dart';
import '../errores.dart';
import '../modelos/coleccion.dart';

/// Todo el SQL de la tabla `colecciones`. Las pantallas nunca escriben SQL:
/// piden los datos a través de este repositorio (patrón repositorio / DAO).
class ColeccionRepositorio {
  /// Lista de colecciones con su número de objetos y su coste de compra (HU-02).
  Future<List<Coleccion>> listar() async {
    final db = await BaseDatos.instancia.db;
    final filas = await db.rawQuery('''
      SELECT c.*,
             COUNT(o.id) AS num_objetos,
             COALESCE(SUM(o.cantidad * o.precio_compra_cent), 0) AS coste_total_cent
      FROM colecciones c
      LEFT JOIN objetos o ON o.coleccion_id = c.id
      GROUP BY c.id
      ORDER BY c.nombre COLLATE NOCASE
    ''');
    return filas.map(Coleccion.fromMap).toList();
  }

  /// Crea (HU-01) o modifica (HU-03) una colección. No permite nombres repetidos,
  /// sin distinguir mayúsculas de minúsculas.
  Future<int> guardar(Coleccion c) async {
    final db = await BaseDatos.instancia.db;
    final repetida = await db.rawQuery(
      'SELECT 1 FROM colecciones WHERE nombre = ? COLLATE NOCASE AND id <> ?',
      [c.nombre.trim(), c.id ?? -1],
    );
    if (repetida.isNotEmpty) {
      throw const ErrorValidacion('Ya existe una colección con ese nombre');
    }
    final datos = c.toMap()..remove('id');
    if (c.id == null) {
      return db.insert('colecciones', datos);
    }
    await db.update('colecciones', datos, where: 'id = ?', whereArgs: [c.id]);
    return c.id!;
  }

  /// Elimina la colección (HU-04). Sus objetos se borran en cascada.
  Future<void> eliminar(int id) async {
    final db = await BaseDatos.instancia.db;
    await db.delete('colecciones', where: 'id = ?', whereArgs: [id]);
  }
}