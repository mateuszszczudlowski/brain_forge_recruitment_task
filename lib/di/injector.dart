import 'package:get_it/get_it.dart';
import '../services/i_api_service.dart';
import '../services/api_service_adapter.dart';
import '../repositories/product_repository.dart';

final GetIt getIt = GetIt.instance;

void setupDI() {
  // Services
  getIt.registerLazySingleton<IApiService>(() => const ApiServiceAdapter());

  // Repositories
  getIt.registerLazySingleton<IProductRepository>(
    () => ProductRepository(api: getIt<IApiService>()),
  );
}