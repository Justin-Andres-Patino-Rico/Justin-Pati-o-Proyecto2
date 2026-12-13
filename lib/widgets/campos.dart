import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Aspecto común de los campos de formulario: relleno, esquinas redondeadas y
/// borde de color al enfocar (zona táctil cómoda y buen contraste).
InputDecoration decoracionCampo(
  BuildContext context, {
  required String etiqueta,
  String? ayuda,
  Widget? sufijo,
}) {
  final p = AppPaleta.de(context);
  OutlineInputBorder borde(Color color, [double ancho = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: color, width: ancho),
      );
  return InputDecoration(
    labelText: etiqueta,
    hintText: ayuda,
    suffixIcon: sufijo,
    filled: true,
    fillColor: p.superficie,
    labelStyle: TextStyle(color: p.textoSuave),
    hintStyle: TextStyle(color: p.textoSuave),
    border: borde(p.borde),
    enabledBorder: borde(p.borde),
    focusedBorder: borde(p.primarioTexto, 2),
    errorBorder: borde(p.negativo),
    focusedErrorBorder: borde(p.negativo, 2),
  );
}

/// Título pequeño de sección dentro de un formulario.
class TituloSeccion extends StatelessWidget {
  const TituloSeccion(this.texto, {super.key});

  final String texto;

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(
        texto.toUpperCase(),
        style: TextStyle(
          color: p.textoSuave,
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}
