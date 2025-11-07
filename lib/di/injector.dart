import 'package:get_it/get_it.dart';
import '../services/i_api_service.dart';
import '../services/api_service_adapter.dart';
import '../repositories/product_repository.dart';
import '../services/i_github_api_service.dart';
import '../services/github_api_service_adapter.dart';
import '../repositories/github_repository.dart';

final GetIt getIt = GetIt.instance;

void setupDI() {
  // Services
  getIt.registerLazySingleton<IApiService>(() => const ApiServiceAdapter());
  getIt.registerLazySingleton<IGithubApiService>(() => const GithubApiServiceAdapter());

  // Repositories
  getIt.registerLazySingleton<IProductRepository>(
    () => ProductRepository(api: getIt<IApiService>()),
  );
  getIt.registerLazySingleton<IGithubRepository>(
    () => GithubRepository(api: getIt<IGithubApiService>()),
  );
}