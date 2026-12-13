import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Selector de una opción entre varias, mostrado como chips (tipo de colección,
/// estado de conservación...).
class SelectorChips<T> extends StatelessWidget {
  const SelectorChips({
    super.key,
    required this.opciones,
    required this.seleccionada,
    required this.etiqueta,
    required this.alCambiar,
    this.icono,
  });

  final List<T> opciones;
  final T seleccionada;
  final String Function(T) etiqueta;
  final ValueChanged<T> alCambiar;
  final IconData Function(T)? icono;

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final opcion in opciones)
          ChoiceChip(
            avatar: icono == null
                ? null
                : Icon(
                    icono!(opcion),
                    size: 18,
                    color: opcion == seleccionada ? Colors.white : p.textoSuave,
                  ),
            label: Text(etiqueta(opcion)),
            selected: opcion == seleccionada,
            onSelected: (_) => alCambiar(opcion),
            showCheckmark: false,
            selectedColor: p.primario,
            backgroundColor: p.superficieAlta,
            side: BorderSide(color: opcion == seleccionada ? p.primario : p.borde),
            labelStyle: TextStyle(
              color: opcion == seleccionada ? Colors.white : p.texto,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}
