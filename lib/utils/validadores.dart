import 'formato.dart';

/// Validaciones de los formularios. Devuelven el mensaje de error o null si es correcto.
class Validadores {
  const Validadores._();

  /// Comprueba que el nombre no esté vacío y no supere el máximo permitido.
  static String? nombre(String? valor, {int max = 60}) {
    final t = (valor ?? '').trim();
    if (t.isEmpty) return 'El nombre es obligatorio';
    if (t.length > max) return 'El nombre no puede superar los $max caracteres';
    return null;
  }

  /// Comprueba que la descripción no supere el máximo permitido.
  static String? descripcion(String? valor, {int max = 500}) {
    if ((valor ?? '').length > max) {
      return 'La descripción no puede superar los $max caracteres';
    }
    return null;
  }

  /// El precio es opcional; si se escribe debe ser un importe válido.
  static String? precio(String? valor) {
    final t = (valor ?? '').trim();
    if (t.isEmpty) return null;
    return Formato.aCentimos(t) == null
        ? 'Introduce un precio válido (por ejemplo 12,50)'
        : null;
  }
}
