import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ai_native/screens/product_detail_screen.dart';
import 'package:ai_native/repositories/product_repository.dart';
import 'package:ai_native/models/product.dart';
import 'package:ai_native/di/injector.dart';

class _FakeProductRepo implements IProductRepository {
  @override
  Future<List<Product>> getProducts({int limit = 50}) async => [];

  @override
  Future<Product> getProduct(int id) async => const Product(
        id: 1,
        title: 'Test Product',
        price: 99.99,
        description: 'Opis testowego produktu',
        image: null,
      );

  @override
  Future<List<Product>> searchProducts(String query) async => [];

  @override
  Future<List<String>> getCategories() async => ['smartphones', 'laptops'];

  @override
  Future<List<Product>> getProductsByCategory(String category, {int limit = 50}) async => [];
}

void main() {
  setUp(() async {
    await getIt.reset();
    getIt.registerLazySingleton<IProductRepository>(() => _FakeProductRepo());
  });

  testWidgets('ProductDetailScreen shows product title and price', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ProductDetailScreen(productId: 1),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Test Product'), findsOneWidget);
    expect(find.textContaining('\$99.99'), findsOneWidget);
    expect(find.textContaining('Opis testowego produktu'), findsOneWidget);
  });
}