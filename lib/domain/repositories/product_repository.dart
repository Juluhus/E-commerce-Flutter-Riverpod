import '../entities/product.dart';

abstract class ProductRepository {
  Future<List<Product>> fetchProducts({required bool forceError});

  Future<Product> fetchProductById(String id, {required bool forceError});
}
