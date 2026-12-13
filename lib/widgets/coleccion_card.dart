import 'package:flutter/material.dart';

import '../data/modelos/coleccion.dart';
import '../data/modelos/tipo_coleccion.dart';
import '../theme/app_theme.dart';
import '../utils/formato.dart';
import 'app_card.dart';

/// Tarjeta de una colección en la lista (HU-02), con su menú de editar y eliminar.
class ColeccionCard extends StatelessWidget {
  const ColeccionCard({
    super.key,
    required this.coleccion,
    required this.alAbrir,
    required this.alEditar,
    required this.alEliminar,
  });

  final Coleccion coleccion;
  final VoidCallback alAbrir;
  final VoidCallback alEditar;
  final VoidCallback alEliminar;

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    final tema = Theme.of(context).textTheme;
    final color = Color(coleccion.color);
    return AppCard(
      onTap: alAbrir,
      padding: const EdgeInsets.fromLTRB(14, 14, 6, 14),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color.withAlpha(46),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(TipoColeccion.icono(coleccion.tipo), color: color),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  coleccion.nombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tema.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: p.texto),
                ),
                const SizedBox(height: 2),
                Text(
                  '${coleccion.tipo}  \u00B7  ${Formato.objetos(coleccion.numObjetos)}',
                  style: tema.bodySmall?.copyWith(color: p.textoSuave),
                ),
                const SizedBox(height: 2),
                Text(
                  'Coste de compra: ${Formato.euros(coleccion.costeTotalCent)}',
                  style: tema.bodySmall?.copyWith(color: p.textoSuave),
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            tooltip: 'Más opciones',
            onSelected: (valor) {
              if (valor == 'editar') {
                alEditar();
              } else {
                alEliminar();
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'editar', child: Text('Editar')),
              PopupMenuItem(value: 'eliminar', child: Text('Eliminar')),
            ],
          ),
        ],
      ),
    );
  }
}
