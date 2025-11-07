import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:ai_native/blocs/product/product_bloc.dart';
import 'package:ai_native/blocs/product/product_event.dart';
import 'package:ai_native/screens/products_screen.dart';
import 'package:ai_native/repositories/product_repository.dart';
import 'package:ai_native/models/product.dart';
import 'package:ai_native/l10n/app_localizations.dart';

class _FakeProductRepo implements IProductRepository {
  @override
  Future<List<Product>> getProducts({int limit = 50}) async => [
        const Product(
          id: 1,
          title: 'Phone X',
          price: 799.0,
          description: 'A great phone',
          image: null,
        )
      ];

  @override
  Future<List<Product>> searchProducts(String query) async => [
        const Product(
          id: 2,
          title: 'Phone Y',
          price: 699.0,
          description: 'Another phone',
          image: null,
        )
      ];

  @override
  Future<Product> getProduct(int id) async => const Product(
        id: 2,
        title: 'Phone Y',
        price: 699.0,
        description: 'Another phone',
        image: null,
      );

  @override
  Future<List<String>> getCategories() async => ['smartphones', 'laptops'];

  @override
  Future<List<Product>> getProductsByCategory(String category, {int limit = 50}) async => [
        const Product(
          id: 3,
          title: 'Laptop Z',
          price: 1299.0,
          description: 'Work laptop',
          image: null,
        )
      ];
}

void main() {
  testWidgets('Searching updates the product list', (tester) async {
    final bloc = ProductBloc(_FakeProductRepo());
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('pl'), Locale('en')],
        locale: const Locale('pl'),
        home: BlocProvider.value(
          value: bloc..add(const LoadProducts()),
          child: const ProductsScreen(),
        ),
      ),
    );

    await tester.pump();

    // Initial load shows product
    expect(find.text('Phone X'), findsOneWidget);

    // Enter search query
    final searchField = find.byType(TextField).first;
    await tester.enterText(searchField, 'Pho');

    // Wait for debounce
    await tester.pump(const Duration(milliseconds: 350));

    // After search, list should update
    expect(find.text('Phone Y'), findsOneWidget);
  });
}