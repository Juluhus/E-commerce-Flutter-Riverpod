import '../../core/constants/app_constants.dart';
import '../../core/exceptions/app_exception.dart';
import '../models/product_model.dart';
import 'mock_products.dart';

class ProductLocalDataSource {
  Future<List<ProductModel>> fetchProducts({required bool forceError}) async {
    await Future<void>.delayed(AppConstants.mockNetworkDelay);

    if (forceError) {
      throw const NetworkException();
    }

    return kMockProductsJson.map(ProductModel.fromJson).toList(growable: false);
  }

  Future<ProductModel> fetchProductById(
    String id, {
    required bool forceError,
  }) async {
    final products = await fetchProducts(forceError: forceError);
    return products.firstWhere(
      (product) => product.id == id,
      orElse: () => throw const AppException('Produit introuvable.'),
    );
  }
}
