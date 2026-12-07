import 'package:flutter/material.dart';

import '../theme.dart';

/// Logotipo de NOVA Store (assets/logo.png). Si el archivo no carga,
/// muestra el nombre como texto.
class NovaLogo extends StatelessWidget {
  final double height;
  const NovaLogo({super.key, this.height = 40});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/logo.png',
      height: height,
      semanticLabel: 'NOVA Store',
      errorBuilder: (context, error, stack) => Text(
        'NOVA Store',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: NovaColors.primary,
            ),
      ),
    );
  }
}
