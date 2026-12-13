import 'package:flutter_test/flutter_test.dart';
import 'package:vitrina/utils/validadores.dart';

void main() {
  group('Validadores.nombre', () {
    test('vacío o solo espacios', () {
      expect(Validadores.nombre(''), 'El nombre es obligatorio');
      expect(Validadores.nombre('   '), 'El nombre es obligatorio');
      expect(Validadores.nombre(null), 'El nombre es obligatorio');
    });
    test('demasiado largo', () {
      expect(Validadores.nombre('a' * 61, max: 60), isNotNull);
    });
    test('correcto', () {
      expect(Validadores.nombre('Pokémon TCG'), isNull);
      expect(Validadores.nombre('a' * 60, max: 60), isNull);
    });
  });

  group('Validadores.precio', () {
    test('es opcional', () {
      expect(Validadores.precio(''), isNull);
      expect(Validadores.precio(null), isNull);
    });
    test('importes válidos', () {
      expect(Validadores.precio('12,50'), isNull);
      expect(Validadores.precio('30'), isNull);
    });
    test('importes no válidos', () {
      expect(Validadores.precio('abc'), isNotNull);
      expect(Validadores.precio('-5'), isNotNull);
    });
  });

  group('Validadores.descripcion', () {
    test('límite de longitud', () {
      expect(Validadores.descripcion('a' * 500), isNull);
      expect(Validadores.descripcion('a' * 501), isNotNull);
      expect(Validadores.descripcion(null), isNull);
    });
  });
}
