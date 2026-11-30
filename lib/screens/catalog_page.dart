
import 'package:flutter/material.dart';

import '../data/sample_products.dart';
import '../widgets/product_tile.dart';
import '../widgets/product_card.dart';
import 'product_detail_page.dart';

class CatalogPage extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const CatalogPage({
    super.key,
    required this.isDarkMode,
    required this.onThemeToggle,
  });

  void openProduct(BuildContext context, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailPage(
          product: sampleProducts[index],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gaming Catalog'),
        actions: [
          IconButton(
            tooltip: isDarkMode
                ? 'Switch to light mode'
                : 'Switch to dark mode',
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: onThemeToggle,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          if (width < 600) {
            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: sampleProducts.length,
              itemBuilder: (context, index) {
                final product = sampleProducts[index];

                return ProductTile(
                  product: product,
                  onTap: () => openProduct(context, index),
                );
              },
            );
          }

          final columns = width < 840 ? 2 : 3;

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: sampleProducts.length,
            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemBuilder: (context, index) {
              final product = sampleProducts[index];

              return ProductCard(
                product: product,
                onTap: () => openProduct(context, index),
              );
            },
          );
        },
      ),
    );
  }
}
