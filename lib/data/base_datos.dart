import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Acceso único a la base de datos SQLite de Vitrina.
///
/// La base de datos vive en el propio móvil (no hay servidor). Se abre una sola
/// vez y se reutiliza durante toda la ejecución (patrón singleton).
class BaseDatos {
  BaseDatos._();

  static final BaseDatos instancia = BaseDatos._();

  static const String _nombreArchivo = 'vitrina.db';

  /// Versión del esquema. Se subirá en los siguientes sprints (fotos, valoraciones...)
  /// y se añadirá la migración correspondiente en [openDatabase].
  static const int _version = 1;

  Future<Database>? _abierta;

  /// Base de datos abierta (se abre la primera vez que se pide).
  /// Obtiene la conexión abierta a la base de datos y la crea si aún no existe.
  Future<Database> get db => _abierta ??= _abrir();

  Future<Database> _abrir() async {
    final ruta = join(await getDatabasesPath(), _nombreArchivo);
    return openDatabase(
      ruta,
      version: _version,
      onConfigure: _configurar,
      onCreate: _crearTablas,
    );
  }

  /// SQLite no aplica las claves foráneas salvo que se active esta opción en
  /// cada conexión. Sin ella, ON DELETE CASCADE no borraría los objetos de una
  /// colección eliminada.
  Future<void> _configurar(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _crearTablas(Database db, int version) async {
    await db.execute('''
      CREATE TABLE colecciones (
        id        INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre    TEXT    NOT NULL,
        tipo      TEXT    NOT NULL,
        color     INTEGER NOT NULL,
        creado_en TEXT    NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE objetos (
        id                 INTEGER PRIMARY KEY AUTOINCREMENT,
        coleccion_id       INTEGER NOT NULL,
        nombre             TEXT    NOT NULL,
        descripcion        TEXT,
        cantidad           INTEGER NOT NULL DEFAULT 1 CHECK (cantidad >= 1),
        precio_compra_cent INTEGER,
        fecha_compra       TEXT,
        lugar_compra       TEXT,
        estado             TEXT    NOT NULL DEFAULT 'excelente'
                           CHECK (estado IN ('sellado', 'mint', 'excelente', 'bueno', 'usado')),
        creado_en          TEXT    NOT NULL,
        FOREIGN KEY (coleccion_id) REFERENCES colecciones (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('CREATE INDEX idx_objetos_coleccion ON objetos (coleccion_id)');
    await db.execute('CREATE INDEX idx_objetos_nombre ON objetos (nombre)');
  }
}