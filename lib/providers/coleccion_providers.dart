import 'package:flutter/foundation.dart';

import '../data/modelos/coleccion.dart';
import '../data/repositorios/coleccion_repositorio.dart';

/// Estado de la lista de colecciones. Las pantallas lo observan y se redibujan
/// solas cuando cambia (patrón Provider).
class ColeccionProvider extends ChangeNotifier {
  ColeccionProvider([ColeccionRepositorio? repositorio])
      : _repositorio = repositorio ?? ColeccionRepositorio();

  final ColeccionRepositorio _repositorio;

  List<Coleccion> _colecciones = const [];
  bool _cargando = true;
  String? _error;

  List<Coleccion> get colecciones => _colecciones;
  bool get cargando => _cargando;
  String? get error => _error;

  /// Número total de objetos de todas las colecciones.
  int get totalObjetos => _colecciones.fold(0, (suma, c) => suma + c.numObjetos);

  /// Coste de compra acumulado de todos los objetos, en céntimos.
  int get costeTotalCent => _colecciones.fold(0, (suma, c) => suma + c.costeTotalCent);

  Future<void> cargar() async {
    _cargando = true;
    _error = null;
    notifyListeners();
    try {
      _colecciones = await _repositorio.listar();
    } catch (_) {
      _error = 'No se pudieron cargar las colecciones.';
    }
    _cargando = false;
    notifyListeners();
  }

  /// Crea o modifica una colección. Lanza [ErrorValidacion] si el nombre está repetido.
  Future<void> guardar(Coleccion coleccion) async {
    await _repositorio.guardar(coleccion);
    await cargar();
  }

  Future<void> eliminar(int id) async {
    await _repositorio.eliminar(id);
    await cargar();
  }
}