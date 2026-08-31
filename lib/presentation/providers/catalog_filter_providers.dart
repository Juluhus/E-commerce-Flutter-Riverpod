import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/catalog_filters.dart';
import '../../domain/entities/product.dart';
import 'product_providers.dart';

final catalogQueryProvider =
    NotifierProvider<CatalogQueryNotifier, CatalogQuery>(
  CatalogQueryNotifier.new,
);

class CatalogQueryNotifier extends Notifier<CatalogQuery> {
  @override
  CatalogQuery build() => const CatalogQuery();

  void setSearch(String value) {
    state = state.copyWith(search: value);
  }

  void setCategory(ProductCategory category) {
    state = state.copyWith(category: category);
  }

  void setSort(ProductSort sort) {
    state = state.copyWith(sort: sort);
  }

  void reset() {
    state = const CatalogQuery();
  }
}

final filteredProductsProvider = Provider<AsyncValue<List<Product>>>((ref) {
  final productsAsync = ref.watch(productsProvider);
  final query = ref.watch(catalogQueryProvider);

  return productsAsync.whenData((products) {
    Iterable<Product> result = products;

    final search = query.search.trim().toLowerCase();
    if (search.isNotEmpty) {
      result = result.where((product) {
        return product.name.toLowerCase().contains(search) ||
            product.description.toLowerCase().contains(search) ||
            product.category.toLowerCase().contains(search);
      });
    }

    if (query.category != ProductCategory.all) {
      result = result.where(
        (product) => product.category == query.category.label,
      );
    }

    final sorted = result.toList();
    switch (query.sort) {
      case ProductSort.priceAsc:
        sorted.sort((a, b) => a.price.compareTo(b.price));
      case ProductSort.priceDesc:
        sorted.sort((a, b) => b.price.compareTo(a.price));
      case ProductSort.nameAsc:
        sorted.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      case ProductSort.ratingDesc:
        sorted.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return sorted;
  });
});
