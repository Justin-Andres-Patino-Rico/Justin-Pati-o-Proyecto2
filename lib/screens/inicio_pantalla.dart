import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/coleccion_providers.dart';
import '../theme/app_theme.dart';
import '../utils/formato.dart';
import '../widgets/app_card.dart';

/// Resumen general. En este sprint muestra lo que el usuario ha pagado; el valor
/// actual y los gráficos de evolución se añaden en los sprints 2 y 3.
class InicioPantalla extends StatelessWidget {
  const InicioPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    final tema = Theme.of(context).textTheme;
    final datos = context.watch<ColeccionProvider>();
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Mi vitrina',
              style: tema.headlineMedium?.copyWith(fontWeight: FontWeight.w800, color: p.texto),
            ),
            const SizedBox(height: 4),
            Text('Tu colección, a un vistazo', style: tema.bodyMedium?.copyWith(color: p.textoSuave)),
            const SizedBox(height: 20),
            AppCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'COSTE TOTAL DE COMPRA',
                    style: TextStyle(
                      color: p.textoSuave,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    Formato.euros(datos.costeTotalCent),
                    style: tema.headlineLarge?.copyWith(fontWeight: FontWeight.w800, color: p.texto),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Lo que has pagado por todos tus objetos',
                    style: tema.bodySmall?.copyWith(color: p.textoSuave),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _Dato(etiqueta: 'Colecciones', valor: '${datos.colecciones.length}')),
                const SizedBox(width: 12),
                Expanded(child: _Dato(etiqueta: 'Objetos', valor: '${datos.totalObjetos}')),
              ],
            ),
            const SizedBox(height: 16),
            AppCard(
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: p.primarioTexto),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'El valor actual y los gráficos de evolución llegarán en los próximos sprints. '
                      'Por ahora ves lo que has gastado.',
                      style: tema.bodySmall?.copyWith(color: p.textoSuave),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  const _Dato({required this.etiqueta, required this.valor});

  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    final tema = Theme.of(context).textTheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(etiqueta, style: tema.bodySmall?.copyWith(color: p.textoSuave)),
          const SizedBox(height: 4),
          Text(valor, style: tema.headlineSmall?.copyWith(fontWeight: FontWeight.w800, color: p.texto)),
        ],
      ),
    );
  }
}
