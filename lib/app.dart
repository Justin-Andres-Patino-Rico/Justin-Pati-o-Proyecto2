import 'package:flutter/material.dart';

import 'screens/inicio_shell.dart';
import 'theme/app_theme.dart';

/// Aplicación raíz: define el tema (claro y oscuro, según el sistema) y la pantalla inicial.
class VitrinaApp extends StatelessWidget {
  const VitrinaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vitrina',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.claro(),
      darkTheme: AppTheme.oscuro(),
      themeMode: ThemeMode.system,
      home: const InicioShell(),
    );
  }
}