import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Cuadro de confirmación (por ejemplo antes de borrar). Devuelve true si el usuario confirma.
/// Si [destructivo] es true, el botón de confirmar se muestra en rojo.
Future<bool> confirmar(
  BuildContext context, {
  required String titulo,
  required String mensaje,
  String textoConfirmar = 'Confirmar',
  bool destructivo = false,
}) async {
  final p = AppPaleta.de(context);
  final resultado = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: p.superficie,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(titulo),
      content: Text(mensaje),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          style: FilledButton.styleFrom(
            backgroundColor: destructivo ? p.negativo : p.primario,
            foregroundColor: destructivo ? p.sobreNegativo : Colors.white,
          ),
          child: Text(textoConfirmar),
        ),
      ],
    ),
  );
  return resultado ?? false;
}
