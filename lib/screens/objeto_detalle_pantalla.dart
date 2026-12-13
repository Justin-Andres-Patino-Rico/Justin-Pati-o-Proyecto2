import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/modelos/objeto.dart';
import '../providers/coleccion_providers.dart';
import '../providers/objeto_providers.dart';
import '../theme/app_theme.dart';
import '../utils/formato.dart';
import '../widgets/app_card.dart';
import '../widgets/dialogos.dart';
import '../widgets/estado_chip.dart';
import '../widgets/estado_vacio.dart';
import 'objeto_form_pantalla.dart';

/// Toda la información de un objeto (HU-09), con acceso a editarlo (HU-10) y eliminarlo (HU-11).
class ObjetoDetallePantalla extends StatefulWidget {
  const ObjetoDetallePantalla({super.key, required this.objetoId});

  final int objetoId;

  @override
  State<ObjetoDetallePantalla> createState() => _ObjetoDetallePantallaState();
}

class _ObjetoDetallePantallaState extends State<ObjetoDetallePantalla> {
  Objeto? _objeto;
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final objeto = await context.read<ObjetoProvider>().obtener(widget.objetoId);
    if (!mounted) return;
    setState(() {
      _objeto = objeto;
      _cargando = false;
    });
  }

  Future<void> _editar() async {
    final o = _objeto;
    if (o == null) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ObjetoFormPantalla(coleccionId: o.coleccionId, original: o),
      ),
    );
    if (mounted) await _cargar();
  }

  Future<void> _eliminar() async {
    final o = _objeto;
    if (o == null) return;
    final objetos = context.read<ObjetoProvider>();
    final colecciones = context.read<ColeccionProvider>();
    final mensajero = ScaffoldMessenger.of(context);
    final navegador = Navigator.of(context);
    final confirmado = await confirmar(
      context,
      titulo: 'Eliminar objeto',
      mensaje: 'Se eliminará «${o.nombre}». Esta acción no se puede deshacer.',
      textoConfirmar: 'Eliminar',
      destructivo: true,
    );
    if (!confirmado) return;
    await objetos.eliminar(o);
    await colecciones.cargar();
    navegador.pop();
    mensajero.showSnackBar(SnackBar(content: Text('Objeto «${o.nombre}» eliminado')));
  }

  @override
  Widget build(BuildContext context) {
    final o = _objeto;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del objeto'),
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        actions: [
          if (o != null) ...[
            IconButton(tooltip: 'Editar', icon: const Icon(Icons.edit_outlined), onPressed: _editar),
            IconButton(tooltip: 'Eliminar', icon: const Icon(Icons.delete_outline), onPressed: _eliminar),
          ],
        ],
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : o == null
              ? const EstadoVacio(
                  icono: Icons.search_off,
                  titulo: 'Objeto no encontrado',
                  mensaje: 'Es posible que se haya eliminado.',
                )
              : _contenido(context, o),
    );
  }

  Widget _contenido(BuildContext context, Objeto o) {
    final p = AppPaleta.de(context);
    final tema = Theme.of(context).textTheme;
    final sinDescripcion = o.descripcion == null || o.descripcion!.isEmpty;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        Text(
          o.nombre,
          style: tema.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: p.texto),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            EstadoChip(estado: o.estado),
            const SizedBox(width: 10),
            Text('Cantidad: ${o.cantidad}', style: tema.bodyMedium?.copyWith(color: p.textoSuave)),
          ],
        ),
        const SizedBox(height: 20),
        _Seccion(
          titulo: 'Descripción',
          hijos: [
            Text(
              sinDescripcion ? 'Sin descripción' : o.descripcion!,
              style: tema.bodyMedium?.copyWith(color: sinDescripcion ? p.textoSuave : p.texto),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _Seccion(
          titulo: 'Datos de compra',
          hijos: [
            _Fila('Precio por unidad', o.precioCompraCent == null ? '\u2014' : Formato.euros(o.precioCompraCent!)),
            if (o.cantidad > 1 && o.costeTotalCent != null)
              _Fila('Coste total (${o.cantidad} uds.)', Formato.euros(o.costeTotalCent!)),
            _Fila('Fecha de compra', o.fechaCompra == null ? '\u2014' : Formato.fecha(o.fechaCompra!)),
            _Fila('Lugar de compra', (o.lugarCompra == null || o.lugarCompra!.isEmpty) ? '\u2014' : o.lugarCompra!),
          ],
        ),
      ],
    );
  }
}

class _Seccion extends StatelessWidget {
  const _Seccion({required this.titulo, required this.hijos});

  final String titulo;
  final List<Widget> hijos;

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    return SizedBox(
      width: double.infinity,
      child: AppCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo.toUpperCase(),
              style: TextStyle(
                color: p.textoSuave,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 10),
            ...hijos,
          ],
        ),
      ),
    );
  }
}

class _Fila extends StatelessWidget {
  const _Fila(this.etiqueta, this.valor);

  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    final tema = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(etiqueta, style: tema.bodyMedium?.copyWith(color: p.textoSuave)),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              valor,
              textAlign: TextAlign.end,
              style: tema.bodyMedium?.copyWith(fontWeight: FontWeight.w700, color: p.texto),
            ),
          ),
        ],
      ),
    );
  }
}
