import '../models/product.dart';

abstract class IApiService {
  Future<List<Product>> getProducts({int limit = 50});
  Future<Product> getProduct(int id);
  Future<List<Product>> searchProducts(String query);
  Future<List<String>> getCategories();
  Future<List<Product>> getProductsByCategory(String category, {int limit = 50});
}