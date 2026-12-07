import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_api.dart';
import '../theme.dart';
import '../widgets/nova_header.dart';
import '../widgets/product_card.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Product>> _future;
  final _controller = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = ProductApi.fetchProducts();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _reload() => setState(() => _future = ProductApi.fetchProducts());

  void _clear() {
    _controller.clear();
    setState(() => _query = '');
  }

  void _open(Product product) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => DetailPage(product: product)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Product>>(
        future: _future,
        builder: (context, snapshot) {
          return CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: NovaHeader()),
              SliverToBoxAdapter(
                child: _SearchBand(
                  controller: _controller,
                  hasText: _query.isNotEmpty,
                  onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
                  onClear: _clear,
                ),
              ),
              ..._content(context, snapshot),
            ],
          );
        },
      ),
    );
  }

  List<Widget> _content(BuildContext context, AsyncSnapshot<List<Product>> snapshot) {
    if (snapshot.connectionState != ConnectionState.done) {
      return const [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: CircularProgressIndicator(color: NovaColors.secondary),
          ),
        ),
      ];
    }

    if (snapshot.hasError) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: _Message(
            icon: Icons.wifi_off_rounded,
            title: 'No pudimos cargar los productos',
            text: 'Revisa tu conexión a internet e inténtalo de nuevo.',
            actionLabel: 'Reintentar',
            onAction: _reload,
          ),
        ),
      ];
    }

    final all = snapshot.data ?? const <Product>[];
    final items = _query.isEmpty
        ? all
        : all.where((p) => p.title.toLowerCase().contains(_query)).toList();

    if (items.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: _query.isEmpty
              ? const _Message(
                  icon: Icons.inventory_2_outlined,
                  title: 'Aún no hay productos',
                  text: 'Vuelve a intentarlo en unos minutos.',
                )
              : _Message(
                  icon: Icons.search_off_rounded,
                  title: 'Sin resultados',
                  text: 'No encontramos productos con "$_query". Prueba con otro nombre.',
                  actionLabel: 'Borrar búsqueda',
                  onAction: _clear,
                ),
        ),
      ];
    }

    final side = pageSide(context);
    return [
      SliverPadding(
        padding: EdgeInsets.fromLTRB(side, 24, side, 40),
        sliver: SliverGrid(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 260,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.74,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, i) => ProductCard(
              product: items[i],
              onTap: () => _open(items[i]),
            ),
            childCount: items.length,
          ),
        ),
      ),
    ];
  }
}

class _SearchBand extends StatelessWidget {
  final TextEditingController controller;
  final bool hasText;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const _SearchBand({
    required this.controller,
    required this.hasText,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14);
    return Container(
      width: double.infinity,
      color: NovaColors.primary,
      padding: EdgeInsets.symmetric(horizontal: pageSide(context), vertical: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Catálogo',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: NovaColors.white,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Buscar productos por nombre',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: hasText
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        tooltip: 'Borrar búsqueda',
                        onPressed: onClear,
                      )
                    : null,
                filled: true,
                fillColor: NovaColors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
                border: OutlineInputBorder(borderRadius: radius, borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(
                  borderRadius: radius,
                  borderSide: const BorderSide(color: NovaColors.accent, width: 2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Message extends StatelessWidget {
  final IconData icon;
  final String title;
  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _Message({
    required this.icon,
    required this.title,
    required this.text,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: NovaColors.secondary),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(text, textAlign: TextAlign.center),
            if (actionLabel != null) ...[
              const SizedBox(height: 20),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: NovaColors.primary,
                  foregroundColor: NovaColors.white,
                ),
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
