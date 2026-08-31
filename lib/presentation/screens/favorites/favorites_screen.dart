import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_strings.dart';
import '../../providers/favorites_providers.dart';
import '../../providers/product_providers.dart';
import '../../widgets/async_value_widget.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/loading_skeleton.dart';
import '../../widgets/product_grid.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoriteProductsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.favorites)),
      body: AsyncValueWidget(
        value: favorites,
        loading: const LoadingSkeleton(),
        onRetry: () => ref.read(productsProvider.notifier).retry(),
        data: (products) {
          if (products.isEmpty) {
            return EmptyState(
              icon: Icons.favorite_border,
              title: AppStrings.emptyFavorites,
              subtitle: AppStrings.emptyFavoritesHint,
              action: FilledButton(
                onPressed: () => context.go('/'),
                child: const Text('Découvrir le catalogue'),
              ),
            );
          }

          return ProductGrid(products: products);
        },
      ),
    );
  }
}
