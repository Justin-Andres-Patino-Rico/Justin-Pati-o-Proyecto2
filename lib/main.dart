import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'providers/coleccion_providers.dart';
import 'providers/objeto_providers.dart';

/// Inicializa los servicios y registra los proveedores de estado de la aplicación.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        // La lista de colecciones se carga al arrancar la aplicación.
        ChangeNotifierProvider(create: (_) => ColeccionProvider()..cargar()),
        ChangeNotifierProvider(create: (_) => ObjetoProvider()),
      ],
      child: const VitrinaApp(),
    ),
  );
}