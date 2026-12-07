import 'package:flutter/material.dart';

import '../models/product.dart';
import '../theme.dart';
import '../widgets/nova_header.dart';
import '../widgets/price_tag.dart';

class DetailPage extends StatelessWidget {
  final Product product;
  const DetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final side = pageSide(context);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const NovaHeader(showBack: true),
            Padding(
              padding: EdgeInsets.fromLTRB(side, 32, side, 48),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final image = _ImagePanel(product: product);
                  final info = _Info(product: product);

                  if (constraints.maxWidth >= 800) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 5, child: image),
                        const SizedBox(width: 48),
                        Expanded(flex: 5, child: info),
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [image, const SizedBox(height: 24), info],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImagePanel extends StatelessWidget {
  final Product product;
  const _ImagePanel({required this.product});

  @override
  Widget build(BuildContext context) {
    final url = product.images.isNotEmpty ? product.images.first : product.thumbnail;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: NovaColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: AspectRatio(
        aspectRatio: 1,
        child: Hero(
          tag: 'product-${product.id}',
          child: Image.network(
            url,
            fit: BoxFit.contain,
            
            loadingBuilder: (context, child, progress) => progress == null
                ? child
                : Image.network(product.thumbnail, fit: BoxFit.contain),
            errorBuilder: (context, error, stack) => const Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                color: NovaColors.secondary,
                size: 56,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final Product product;
  const _Info({required this.product});

  String _pretty(String slug) {
    final text = slug.replaceAll('-', ' ');
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (product.category.isNotEmpty)
          Text(
            _pretty(product.category),
            style: t.titleSmall?.copyWith(
              color: NovaColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        const SizedBox(height: 8),
        Text(
          product.title,
          style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w800, height: 1.2),
        ),
        if (product.brand != null) ...[
          const SizedBox(height: 6),
          Text(product.brand!, style: t.titleMedium),
        ],
        const SizedBox(height: 16),
        Row(
          children: [
            const Icon(Icons.star_rounded, color: NovaColors.accent, size: 22),
            const SizedBox(width: 4),
            Text(
              product.rating.toStringAsFixed(1),
              style: t.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 20),
        PriceTag(price: product.price, large: true),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(product.description, style: t.bodyLarge?.copyWith(height: 1.6)),
        ),
      ],
    );
  }
}
