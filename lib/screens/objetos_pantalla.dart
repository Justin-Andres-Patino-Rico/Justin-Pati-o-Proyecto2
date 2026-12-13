import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/modelos/coleccion.dart';
import '../providers/coleccion_providers.dart';
import '../providers/objeto_providers.dart';
import '../theme/app_theme.dart';
import '../utils/formato.dart';
import '../widgets/estado_vacio.dart';
import '../widgets/objeto_card.dart';
import 'objeto_detalle_pantalla.dart';
import 'objeto_form_pantalla.dart';

/// Lista de los objetos de una colección (HU-08), con acceso a añadir uno nuevo (HU-05).
class ObjetosPantalla extends StatefulWidget {
  const ObjetosPantalla({super.key, required this.coleccion});

  final Coleccion coleccion;

  @override
  State<ObjetosPantalla> createState() => _ObjetosPantallaState();
}

class _ObjetosPantallaState extends State<ObjetosPantalla> {
  @override
  void initState() {
    super.initState();
    // Se carga cuando ya se ha dibujado la pantalla, para no notificar durante la construcción.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<ObjetoProvider>().cargar(widget.coleccion.id!);
    });
  }

  void _anadir() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ObjetoFormPantalla(coleccionId: widget.coleccion.id!),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    final tema = Theme.of(context).textTheme;
    final datos = context.watch<ObjetoProvider>();
    // Se toman los totales de la lista de colecciones para que se actualicen al añadir o borrar objetos.
    final actual = context.watch<ColeccionProvider>().colecciones.firstWhere(
          (c) => c.id == widget.coleccion.id,
          orElse: () => widget.coleccion,
        );
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(actual.nombre, maxLines: 1, overflow: TextOverflow.ellipsis),
            Text(
              '${Formato.objetos(actual.numObjetos)}  \u00B7  Coste ${Formato.euros(actual.costeTotalCent)}',
              style: tema.bodySmall?.copyWith(color: p.textoSuave),
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _anadir,
        icon: const Icon(Icons.add),
        label: const Text('Añadir objeto'),
        backgroundColor: p.primario,
        foregroundColor: Colors.white,
      ),
      body: _cuerpo(datos),
    );
  }

  Widget _cuerpo(ObjetoProvider datos) {
    if (datos.cargando && datos.objetos.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (datos.error != null) {
      return EstadoVacio(
        icono: Icons.error_outline,
        titulo: 'Algo ha salido mal',
        mensaje: datos.error!,
        textoBoton: 'Reintentar',
        alPulsar: () => context.read<ObjetoProvider>().cargar(widget.coleccion.id!),
      );
    }
    if (datos.objetos.isEmpty) {
      return EstadoVacio(
        icono: Icons.inventory_2_outlined,
        titulo: 'Esta colección está vacía',
        mensaje: 'Añade tu primer objeto: indica su estado, cuánto te costó y cuándo lo compraste.',
        textoBoton: 'Añadir objeto',
        alPulsar: _anadir,
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      itemCount: datos.objetos.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final o = datos.objetos[i];
        return ObjetoCard(
          objeto: o,
          alAbrir: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => ObjetoDetallePantalla(objetoId: o.id!)),
          ),
        );
      },
    );
  }
}
