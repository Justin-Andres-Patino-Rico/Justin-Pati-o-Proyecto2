import 'package:flutter_test/flutter_test.dart';
import 'package:vitrina/utils/formato.dart';

void main() {
  group('Formato.euros', () {
    test('formatea miles y decimales', () {
      expect(Formato.euros(128450), '1.284,50 €');
    });
    test('céntimos sueltos', () {
      expect(Formato.euros(5), '0,05 €');
    });
    test('cero', () {
      expect(Formato.euros(0), '0,00 €');
    });
    test('millones', () {
      expect(Formato.euros(123456789), '1.234.567,89 €');
    });
    test('negativo', () {
      expect(Formato.euros(-1250), '-12,50 €');
    });
  });

  group('Formato.aCentimos', () {
    test('entero', () => expect(Formato.aCentimos('85'), 8500));
    test('coma con un decimal', () => expect(Formato.aCentimos('85,5'), 8550));
    test('punto decimal', () => expect(Formato.aCentimos('85.50'), 8550));
    test('con miles y coma', () => expect(Formato.aCentimos('1.284,50'), 128450));
    test('con el símbolo del euro', () => expect(Formato.aCentimos('12,50 €'), 1250));
    test('vacío', () => expect(Formato.aCentimos(''), isNull));
    test('texto no numérico', () => expect(Formato.aCentimos('abc'), isNull));
    test('negativo', () => expect(Formato.aCentimos('-3'), isNull));
    test('más de dos decimales', () => expect(Formato.aCentimos('12,345'), isNull));
  });

  group('Formato.centimosATexto', () {
    test('ida y vuelta', () {
      expect(Formato.centimosATexto(1250), '12,50');
      expect(Formato.aCentimos(Formato.centimosATexto(1250)), 1250);
    });
  });

  group('Formato de fechas y textos', () {
    test('fecha para el usuario', () {
      expect(Formato.fecha(DateTime(2025, 3, 12)), '12/03/2025');
    });
    test('fecha para la base de datos', () {
      expect(Formato.fechaIso(DateTime(2025, 3, 2)), '2025-03-02');
    });
    test('singular y plural de objetos', () {
      expect(Formato.objetos(1), '1 objeto');
      expect(Formato.objetos(0), '0 objetos');
      expect(Formato.objetos(5), '5 objetos');
    });
  });
}
