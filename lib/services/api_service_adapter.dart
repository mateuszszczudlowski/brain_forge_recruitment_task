import 'api_service.dart';
import 'i_api_service.dart';
import '../models/product.dart';

class ApiServiceAdapter implements IApiService {
  const ApiServiceAdapter();

  @override
  Future<List<Product>> getProducts({int limit = 50}) {
    return ApiService.getProducts(limit: limit);
  }

  @override
  Future<Product> getProduct(int id) {
    return ApiService.getProduct(id);
  }

  @override
  Future<List<Product>> searchProducts(String query) {
    return ApiService.searchProducts(query);
  }

  @override
  Future<List<String>> getCategories() {
    return ApiService.getCategories();
  }

  @override
  Future<List<Product>> getProductsByCategory(String category, {int limit = 50}) {
    return ApiService.getProductsByCategory(category, limit: limit);
  }
}