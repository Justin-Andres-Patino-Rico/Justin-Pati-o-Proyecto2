import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/modelos/coleccion.dart';
import '../providers/coleccion_providers.dart';
import '../theme/app_theme.dart';
import '../widgets/coleccion_card.dart';
import '../widgets/dialogos.dart';
import '../widgets/estado_vacio.dart';
import 'coleccion_form_pantalla.dart';
import 'objetos_pantalla.dart';

/// Lista de colecciones (HU-02) con acceso a crear (HU-01), editar (HU-03) y eliminar (HU-04).
class ColeccionesPantalla extends StatelessWidget {
  const ColeccionesPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    final datos = context.watch<ColeccionProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Colecciones'),
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormulario(context),
        icon: const Icon(Icons.add),
        label: const Text('Nueva colección'),
        backgroundColor: p.primario,
        foregroundColor: Colors.white,
      ),
      body: _cuerpo(context, datos),
    );
  }

  Widget _cuerpo(BuildContext context, ColeccionProvider datos) {
    if (datos.cargando && datos.colecciones.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (datos.error != null) {
      return EstadoVacio(
        icono: Icons.error_outline,
        titulo: 'Algo ha salido mal',
        mensaje: datos.error!,
        textoBoton: 'Reintentar',
        alPulsar: () => context.read<ColeccionProvider>().cargar(),
      );
    }
    if (datos.colecciones.isEmpty) {
      return EstadoVacio(
        icono: Icons.collections_bookmark_outlined,
        titulo: 'Aún no tienes colecciones',
        mensaje: 'Crea una colección para empezar a guardar tus objetos: cartas, vinilos, figuras...',
        textoBoton: 'Crear mi primera colección',
        alPulsar: () => _abrirFormulario(context),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      itemCount: datos.colecciones.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final c = datos.colecciones[i];
        return ColeccionCard(
          coleccion: c,
          alAbrir: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => ObjetosPantalla(coleccion: c)),
          ),
          alEditar: () => _abrirFormulario(context, original: c),
          alEliminar: () => _eliminar(context, c),
        );
      },
    );
  }

  void _abrirFormulario(BuildContext context, {Coleccion? original}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => ColeccionFormPantalla(original: original)),
    );
  }

  Future<void> _eliminar(BuildContext context, Coleccion c) async {
    final proveedor = context.read<ColeccionProvider>();
    final mensajero = ScaffoldMessenger.of(context);
    final mensaje = c.numObjetos == 0
        ? 'Se eliminará «${c.nombre}». Esta acción no se puede deshacer.'
        : 'Se eliminará «${c.nombre}» y sus ${c.numObjetos} objetos. Esta acción no se puede deshacer.';
    final confirmado = await confirmar(
      context,
      titulo: 'Eliminar colección',
      mensaje: mensaje,
      textoConfirmar: 'Eliminar',
      destructivo: true,
    );
    if (!confirmado) return;
    await proveedor.eliminar(c.id!);
    mensajero.showSnackBar(SnackBar(content: Text('Colección «${c.nombre}» eliminada')));
  }
}
