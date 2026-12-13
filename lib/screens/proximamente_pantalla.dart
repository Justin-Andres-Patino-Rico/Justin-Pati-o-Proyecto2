import 'package:flutter/material.dart';

import '../widgets/estado_vacio.dart';

/// Pantalla provisional de las secciones que se construirán en sprints posteriores.
class ProximamentePantalla extends StatelessWidget {
  const ProximamentePantalla({
    super.key,
    required this.titulo,
    required this.icono,
    required this.mensaje,
  });

  final String titulo;
  final IconData icono;
  final String mensaje;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: EstadoVacio(icono: icono, titulo: 'Próximamente', mensaje: mensaje),
    );
  }
}
