import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../domain/entities/product.dart';
import 'product_card.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({
    super.key,
    required this.products,
    this.padding = const EdgeInsets.fromLTRB(16, 8, 16, 24),
    this.physics = const AlwaysScrollableScrollPhysics(),
  });

  final List<Product> products;
  final EdgeInsets padding;
  final ScrollPhysics physics;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 1100
            ? 4
            : width >= AppConstants.tabletBreakpoint
                ? AppConstants.tabletGridColumns
                : AppConstants.minGridColumns;

        return GridView.builder(
          padding: padding,
          physics: physics,
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 16,
            crossAxisSpacing: 12,
            childAspectRatio: 0.68,
          ),
          itemBuilder: (context, index) {
            return ProductCard(product: products[index]);
          },
        );
      },
    );
  }
}
