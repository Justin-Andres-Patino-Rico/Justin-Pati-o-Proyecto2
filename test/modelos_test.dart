import 'package:flutter_test/flutter_test.dart';
import 'package:vitrina/data/modelos/coleccion.dart';
import 'package:vitrina/data/modelos/estado_objeto.dart';
import 'package:vitrina/data/modelos/objeto.dart';
import 'package:vitrina/data/modelos/tipo_coleccion.dart';

void main() {
  group('Coleccion', () {
    test('toMap y fromMap conservan los datos', () {
      final c = Coleccion(
        id: 3,
        nombre: 'Pokémon TCG',
        tipo: TipoColeccion.cartas,
        color: 0xFF6657E0,
        creadoEn: DateTime(2026, 11, 28, 10, 30),
      );
      final mapa = c.toMap();
      expect(mapa['nombre'], 'Pokémon TCG');
      final r = Coleccion.fromMap({...mapa, 'num_objetos': 2, 'coste_total_cent': 5000});
      expect(r.id, 3);
      expect(r.tipo, TipoColeccion.cartas);
      expect(r.color, 0xFF6657E0);
      expect(r.creadoEn, c.creadoEn);
      expect(r.numObjetos, 2);
      expect(r.costeTotalCent, 5000);
    });

    test('sin datos calculados, los totales valen cero', () {
      final r = Coleccion.fromMap({
        'id': 1,
        'nombre': 'Vinilos',
        'tipo': TipoColeccion.vinilos,
        'color': 0xFFF4B942,
        'creado_en': DateTime(2026, 1, 1).toIso8601String(),
      });
      expect(r.numObjetos, 0);
      expect(r.costeTotalCent, 0);
    });
  });

  group('Objeto', () {
    final completo = Objeto(
      id: 7,
      coleccionId: 3,
      nombre: 'Charizard ex',
      descripcion: 'Obsidian Flames',
      cantidad: 3,
      precioCompraCent: 1250,
      fechaCompra: DateTime(2025, 3, 12),
      lugarCompra: 'Tienda de cartas',
      estado: EstadoObjeto.mint,
      creadoEn: DateTime(2026, 11, 28, 10, 30),
    );

    test('toMap y fromMap conservan todos los datos', () {
      final mapa = completo.toMap();
      expect(mapa['fecha_compra'], '2025-03-12');
      expect(mapa['estado'], 'mint');
      final r = Objeto.fromMap(mapa);
      expect(r.id, 7);
      expect(r.coleccionId, 3);
      expect(r.nombre, 'Charizard ex');
      expect(r.descripcion, 'Obsidian Flames');
      expect(r.cantidad, 3);
      expect(r.precioCompraCent, 1250);
      expect(r.fechaCompra, DateTime(2025, 3, 12));
      expect(r.lugarCompra, 'Tienda de cartas');
      expect(r.estado, EstadoObjeto.mint);
      expect(r.creadoEn, completo.creadoEn);
    });

    test('los datos opcionales pueden ser nulos', () {
      final minimo = Objeto(coleccionId: 1, nombre: 'Figura', creadoEn: DateTime(2026, 1, 1));
      final r = Objeto.fromMap(minimo.toMap());
      expect(r.descripcion, isNull);
      expect(r.precioCompraCent, isNull);
      expect(r.fechaCompra, isNull);
      expect(r.lugarCompra, isNull);
      expect(r.cantidad, 1);
      expect(r.estado, EstadoObjeto.excelente);
    });

    test('coste total = precio por cantidad', () {
      expect(completo.costeTotalCent, 3750);
    });

    test('sin precio no hay coste total', () {
      final sinPrecio = Objeto(coleccionId: 1, nombre: 'Figura', creadoEn: DateTime(2026, 1, 1));
      expect(sinPrecio.costeTotalCent, isNull);
    });
  });

  group('EstadoObjeto', () {
    test('se reconoce por su código', () {
      expect(EstadoObjeto.desde('mint'), EstadoObjeto.mint);
      expect(EstadoObjeto.desde('usado'), EstadoObjeto.usado);
    });
    test('un código desconocido o nulo da excelente', () {
      expect(EstadoObjeto.desde('xxx'), EstadoObjeto.excelente);
      expect(EstadoObjeto.desde(null), EstadoObjeto.excelente);
    });
    test('hay cinco estados', () {
      expect(EstadoObjeto.values.length, 5);
    });
  });
}
