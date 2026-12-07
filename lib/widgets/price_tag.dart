import 'package:flutter/material.dart';

import '../theme.dart';

class PriceTag extends StatelessWidget {
  final double price;
  final bool large;
  const PriceTag({super.key, required this.price, this.large = false});

  @override
  Widget build(BuildContext context) {
    final style = (large
            ? Theme.of(context).textTheme.headlineSmall
            : Theme.of(context).textTheme.titleSmall)
        ?.copyWith(fontWeight: FontWeight.w800, color: NovaColors.text);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: large ? 16 : 10, vertical: large ? 8 : 5),
      decoration: BoxDecoration(
        color: NovaColors.accent,
        borderRadius: BorderRadius.circular(large ? 12 : 8),
      ),
      child: Text('\$${price.toStringAsFixed(2)}', style: style),
    );
  }
}
