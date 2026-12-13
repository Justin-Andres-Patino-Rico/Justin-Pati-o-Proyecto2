import 'package:flutter/foundation.dart';

import '../data/modelos/objeto.dart';
import '../data/repositorios/objeto_repositorio.dart';

/// Estado de los objetos de la colección que se está viendo.
class ObjetoProvider extends ChangeNotifier {
  ObjetoProvider([ObjetoRepositorio? repositorio])
      : _repositorio = repositorio ?? ObjetoRepositorio();

  final ObjetoRepositorio _repositorio;

  List<Objeto> _objetos = const [];
  bool _cargando = false;
  String? _error;
  int? _coleccionActual;

  List<Objeto> get objetos => _objetos;
  bool get cargando => _cargando;
  String? get error => _error;

  /// Carga los objetos de una colección. Si se cambia de colección se vacía la
  /// lista anterior para no mostrar objetos ajenos mientras se carga.
  Future<void> cargar(int coleccionId) async {
    if (_coleccionActual != coleccionId) {
      _objetos = const [];
      _coleccionActual = coleccionId;
    }
    _cargando = true;
    _error = null;
    notifyListeners();
    try {
      _objetos = await _repositorio.listarPorColeccion(coleccionId);
    } catch (_) {
      _error = 'No se pudieron cargar los objetos.';
    }
    _cargando = false;
    notifyListeners();
  }

  Future<Objeto?> obtener(int id) => _repositorio.obtener(id);

  /// Crea o modifica un objeto y recarga la lista de su colección.
  Future<void> guardar(Objeto objeto) async {
    await _repositorio.guardar(objeto);
    await cargar(objeto.coleccionId);
  }

  Future<void> eliminar(Objeto objeto) async {
    await _repositorio.eliminar(objeto.id!);
    await cargar(objeto.coleccionId);
  }
}