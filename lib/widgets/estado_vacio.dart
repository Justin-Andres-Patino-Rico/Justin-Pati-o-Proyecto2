import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Pantalla de "no hay datos" (o de error): icono, mensaje y, si se quiere, un botón.
class EstadoVacio extends StatelessWidget {
  const EstadoVacio({
    super.key,
    required this.icono,
    required this.titulo,
    required this.mensaje,
    this.textoBoton,
    this.alPulsar,
  });

  final IconData icono;
  final String titulo;
  final String mensaje;
  final String? textoBoton;
  final VoidCallback? alPulsar;

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    final tema = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(color: p.superficieAlta, shape: BoxShape.circle),
              child: Icon(icono, size: 40, color: p.primarioTexto),
            ),
            const SizedBox(height: 16),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: tema.titleLarge?.copyWith(fontWeight: FontWeight.w700, color: p.texto),
            ),
            const SizedBox(height: 8),
            Text(
              mensaje,
              textAlign: TextAlign.center,
              style: tema.bodyMedium?.copyWith(color: p.textoSuave),
            ),
            if (textoBoton != null && alPulsar != null) ...[
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: alPulsar,
                icon: const Icon(Icons.add),
                label: Text(textoBoton!),
                style: FilledButton.styleFrom(
                  backgroundColor: p.primario,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
