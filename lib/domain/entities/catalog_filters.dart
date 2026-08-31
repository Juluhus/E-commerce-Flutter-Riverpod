enum ProductCategory {
  all('Tous'),
  electronics('Électronique'),
  fashion('Mode'),
  home('Maison'),
  accessories('Accessoires');

  const ProductCategory(this.label);

  final String label;

  static ProductCategory fromLabel(String label) {
    return ProductCategory.values.firstWhere(
      (category) => category.label == label,
      orElse: () => ProductCategory.all,
    );
  }
}

enum ProductSort {
  priceAsc('Prix croissant'),
  priceDesc('Prix décroissant'),
  nameAsc('Nom A → Z'),
  ratingDesc('Meilleure note');

  const ProductSort(this.label);

  final String label;
}

class CatalogQuery {
  const CatalogQuery({
    this.search = '',
    this.category = ProductCategory.all,
    this.sort = ProductSort.nameAsc,
  });

  final String search;
  final ProductCategory category;
  final ProductSort sort;

  CatalogQuery copyWith({
    String? search,
    ProductCategory? category,
    ProductSort? sort,
  }) {
    return CatalogQuery(
      search: search ?? this.search,
      category: category ?? this.category,
      sort: sort ?? this.sort,
    );
  }
}
