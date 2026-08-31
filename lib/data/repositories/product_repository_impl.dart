import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(this._dataSource);

  final ProductLocalDataSource _dataSource;

  @override
  Future<List<Product>> fetchProducts({required bool forceError}) async {
    final models = await _dataSource.fetchProducts(forceError: forceError);
    return models.map((model) => model.toEntity()).toList(growable: false);
  }

  @override
  Future<Product> fetchProductById(
    String id, {
    required bool forceError,
  }) async {
    final model = await _dataSource.fetchProductById(
      id,
      forceError: forceError,
    );
    return model.toEntity();
  }
}
