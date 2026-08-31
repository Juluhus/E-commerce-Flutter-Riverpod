import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/favorites_local_datasource.dart';
import '../../data/repositories/favorites_repository_impl.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/favorites_repository.dart';
import 'product_providers.dart';
import 'storage_providers.dart';

final favoritesDataSourceProvider = Provider<FavoritesLocalDataSource>((ref) {
  return FavoritesLocalDataSource(ref.watch(sharedPreferencesProvider));
});

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepositoryImpl(ref.watch(favoritesDataSourceProvider));
});

final favoritesProvider =
    AsyncNotifierProvider<FavoritesNotifier, Set<String>>(FavoritesNotifier.new);

class FavoritesNotifier extends AsyncNotifier<Set<String>> {
  @override
  Future<Set<String>> build() {
    return ref.read(favoritesRepositoryProvider).loadFavoriteIds();
  }

  Future<void> toggle(String productId) async {
    final current = {...?state.valueOrNull};
    if (current.contains(productId)) {
      current.remove(productId);
    } else {
      current.add(productId);
    }
    state = AsyncData(current);
    await ref.read(favoritesRepositoryProvider).saveFavoriteIds(current);
  }
}

final isFavoriteProvider = Provider.family<bool, String>((ref, productId) {
  final ids = ref.watch(favoritesProvider).valueOrNull ?? {};
  return ids.contains(productId);
});

final favoriteProductsProvider = Provider<AsyncValue<List<Product>>>((ref) {
  final productsAsync = ref.watch(productsProvider);
  final favoriteIds = ref.watch(favoritesProvider).valueOrNull ?? {};

  return productsAsync.whenData((products) {
    return products.where((product) => favoriteIds.contains(product.id)).toList();
  });
});
