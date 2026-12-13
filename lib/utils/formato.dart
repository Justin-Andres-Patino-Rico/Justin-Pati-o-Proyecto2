/// Formatos de dinero, fechas y textos comunes. No depende de ninguna librería externa.
class Formato {
  const Formato._();

  /// Céntimos a texto con moneda: 128450 -> "1.284,50 €".
  static String euros(int centimos) {
    final negativo = centimos < 0;
    final absoluto = centimos.abs();
    final enteros = absoluto ~/ 100;
    final decimales = (absoluto % 100).toString().padLeft(2, '0');
    return '${negativo ? '-' : ''}${_conMiles(enteros)},$decimales €';
  }

  /// Céntimos a texto editable, sin miles ni moneda: 1250 -> "12,50".
  static String centimosATexto(int centimos) {
    return '${centimos ~/ 100},${(centimos % 100).toString().padLeft(2, '0')}';
  }

  /// Texto escrito por el usuario a céntimos. Acepta coma o punto decimal y
  /// hasta 2 decimales. Devuelve null si no es un importe válido (o es negativo).
  ///
  /// Se hace con enteros y no con double para evitar errores de redondeo.
  static int? aCentimos(String texto) {
    var t = texto.trim().replaceAll(' ', '').replaceAll('€', '');
    if (t.isEmpty) return null;
    if (t.contains(',')) {
      // "1.284,50": el punto son miles y la coma son decimales
      t = t.replaceAll('.', '').replaceAll(',', '.');
    }
    if (!RegExp(r'^\d+(\.\d{0,2})?$').hasMatch(t)) return null;
    final partes = t.split('.');
    if (partes[0].length > 9) return null;
    final enteros = int.parse(partes[0]);
    final decimales = partes.length > 1 ? partes[1].padRight(2, '0') : '00';
    return enteros * 100 + int.parse(decimales);
  }

  /// 12/03/2025
  static String fecha(DateTime d) {
    final dd = d.day.toString().padLeft(2, '0');
    final mm = d.month.toString().padLeft(2, '0');
    return '$dd/$mm/${d.year}';
  }

  /// 2025-03-12 (formato con el que se guarda en la base de datos)
  static String fechaIso(DateTime d) {
    final dd = d.day.toString().padLeft(2, '0');
    final mm = d.month.toString().padLeft(2, '0');
    return '${d.year}-$mm-$dd';
  }

  /// "1 objeto" / "5 objetos"
  static String objetos(int n) => n == 1 ? '1 objeto' : '$n objetos';

  static String _conMiles(int n) {
    final s = n.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buffer.write('.');
      buffer.write(s[i]);
    }
    return buffer.toString();
  }
}
