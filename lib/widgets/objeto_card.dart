import 'package:flutter/material.dart';

import '../data/modelos/objeto.dart';
import '../theme/app_theme.dart';
import '../utils/formato.dart';
import 'app_card.dart';
import 'estado_chip.dart';

/// Tarjeta de un objeto en la lista de su colección (HU-08).
class ObjetoCard extends StatelessWidget {
  const ObjetoCard({super.key, required this.objeto, required this.alAbrir});

  final Objeto objeto;
  final VoidCallback alAbrir;

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    final tema = Theme.of(context).textTheme;
    final precio = objeto.precioCompraCent;
    return AppCard(
      onTap: alAbrir,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: p.superficieAlta,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(Icons.image_outlined, color: p.textoSuave),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  objeto.nombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tema.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: p.texto),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    EstadoChip(estado: objeto.estado),
                    if (objeto.cantidad > 1) ...[
                      const SizedBox(width: 8),
                      Text('x${objeto.cantidad}', style: tema.bodySmall?.copyWith(color: p.textoSuave)),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                precio == null ? '\u2014' : Formato.euros(precio),
                style: tema.titleMedium?.copyWith(fontWeight: FontWeight.w700, color: p.texto),
              ),
              if (objeto.cantidad > 1 && objeto.costeTotalCent != null)
                Text(
                  'Total ${Formato.euros(objeto.costeTotalCent!)}',
                  style: tema.bodySmall?.copyWith(color: p.textoSuave),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
