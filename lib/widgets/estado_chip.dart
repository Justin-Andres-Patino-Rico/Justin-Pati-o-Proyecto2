import 'package:flutter/material.dart';

import '../data/modelos/estado_objeto.dart';
import '../theme/app_theme.dart';

/// Etiqueta de color con el estado de conservación de un objeto.
class EstadoChip extends StatelessWidget {
  const EstadoChip({super.key, required this.estado});

  final EstadoObjeto estado;

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    final Color color = switch (estado) {
      EstadoObjeto.sellado => p.primarioTexto,
      EstadoObjeto.mint => p.positivo,
      EstadoObjeto.excelente => p.dorado,
      EstadoObjeto.bueno => p.textoSuave,
      EstadoObjeto.usado => p.negativo,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(38),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        estado.etiqueta,
        style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 12),
      ),
    );
  }
}
