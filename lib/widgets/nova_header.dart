import 'package:flutter/material.dart';

import '../theme.dart';
import 'nova_logo.dart';

class NovaHeader extends StatelessWidget {
  final bool showBack;
  const NovaHeader({super.key, this.showBack = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: NovaColors.white,
      padding: EdgeInsets.symmetric(horizontal: pageSide(context), vertical: 12),
      child: Row(
        children: [
          if (showBack) ...[
            IconButton(
              icon: const Icon(Icons.arrow_back),
              color: NovaColors.primary,
              tooltip: 'Volver al catálogo',
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            const SizedBox(width: 8),
          ],
          const NovaLogo(height: 40),
        ],
      ),
    );
  }
}
