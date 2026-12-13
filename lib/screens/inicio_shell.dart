import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'colecciones_pantalla.dart';
import 'inicio_pantalla.dart';
import 'proximamente_pantalla.dart';

/// Estructura principal: barra de navegación inferior con los cuatro destinos
/// previstos en el diseño (Inicio, Colecciones, Deseos y Ajustes).
class InicioShell extends StatefulWidget {
  const InicioShell({super.key});

  @override
  State<InicioShell> createState() => _InicioShellState();
}

class _InicioShellState extends State<InicioShell> {
  int _indice = 0;

  static const List<Widget> _paginas = [
    InicioPantalla(),
    ColeccionesPantalla(),
    ProximamentePantalla(
      titulo: 'Deseos',
      icono: Icons.favorite_border,
      mensaje: 'Aquí guardarás los objetos que quieres conseguir, con su precio objetivo. Llegará en el Sprint 4.',
    ),
    ProximamentePantalla(
      titulo: 'Ajustes',
      icono: Icons.settings_outlined,
      mensaje: 'Aquí podrás elegir el tema, la moneda y proteger la app con PIN. Llegará en el Sprint 4.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    return Scaffold(
      body: IndexedStack(index: _indice, children: _paginas),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: (i) => setState(() => _indice = i),
        backgroundColor: p.superficie,
        indicatorColor: p.primario.withAlpha(70),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.collections_bookmark_outlined),
            selectedIcon: Icon(Icons.collections_bookmark),
            label: 'Colecciones',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Deseos',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Ajustes',
          ),
        ],
      ),
    );
  }
}
