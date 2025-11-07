import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/product/product_bloc.dart';
import '../blocs/product/product_event.dart';
import '../blocs/product/product_state.dart';
import '../widgets/products_widgets.dart';
import 'package:ai_native/l10n/app_localizations.dart';
import 'package:ai_native/helpers/error_messages.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounceTimer;
  

  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(const LoadProducts());

    // Add listener for real-time search with debounce
    _searchController.addListener(() {
      final query = _searchController.text.trim();

      // Cancel previous timer
      _debounceTimer?.cancel();

      // Set new timer with 300ms delay
      _debounceTimer = Timer(const Duration(milliseconds: 300), () {
        final bloc = context.read<ProductBloc>();
        final currentState = bloc.state;

        if (query.length >= 3) {
          bloc.add(SearchProducts(query));
        } else {
          // Only reload products when exiting search mode (was searching before)
          if (currentState is ProductLoaded &&
              currentState.searchQuery != null) {
            bloc.add(const LoadProducts());
          }
          // Otherwise do nothing on focus/tap or short input
        }
      });
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.productsTitle),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<ProductBloc>().add(const RefreshProducts());
            },
          ),
        ],
      ),
      body: Column(
        children: [
          ProductSearchField(controller: _searchController),
          // Analiza AI została usunięta
          SearchResultsInfo(searchController: _searchController),
          Expanded(
            child: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                if (state is ProductInitial) {
                  return Center(
                    child: Text(
                      AppLocalizations.of(context).refreshInstruction,
                    ),
                  );
                } else if (state is ProductLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ProductError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red[300],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.errorTitle,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            mapProductErrorMessage(state.message, l10n),
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            context.read<ProductBloc>().add(
                              const LoadProducts(),
                            );
                          },
                          child: Text(l10n.tryAgain),
                        ),
                      ],
                    ),
                  );
                } else if (state is ProductEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l10n.emptyProductsTitle,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.emptyProductsMessage,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  );
                } else if (state is ProductLoaded) {
                  return ProductGrid(
                    products: state.products,
                    onAddToOrder: (p) {},
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  
}
