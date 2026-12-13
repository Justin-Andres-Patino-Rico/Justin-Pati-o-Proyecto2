import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Tarjeta redondeada con borde fino: la pieza base de la interfaz.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    final forma = BorderRadius.circular(18);
    return Material(
      color: p.superficie,
      borderRadius: forma,
      child: InkWell(
        borderRadius: forma,
        onTap: onTap,
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: forma,
            border: Border.all(color: p.borde),
          ),
          child: child,
        ),
      ),
    );
  }
}
