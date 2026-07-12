import 'package:fruithub/core/repos/product_repo/product_repo.dart';
import 'package:fruithub/core/repos/product_repo/product_repo_impl.dart';
import 'package:fruithub/core/services/supabase_auth_services.dart';
import 'package:fruithub/features/Home/Data/repos/home_repo_impl.dart';
import 'package:fruithub/features/Home/domain/home_repo.dart';
import 'package:fruithub/features/auth/Data/repos/auth_repo_impl.dart';
import 'package:fruithub/features/auth/domain/auth_repo.dart';
import 'package:get_it/get_it.dart';

import 'databaseservice.dart';
import 'supabase_services.dart';

final getIt = GetIt.instance;

/// Registers app services.
void setup() {
  if (!getIt.isRegistered<SupabaseAuthServices>()) {
    getIt.registerLazySingleton<SupabaseAuthServices>(
      () => SupabaseAuthServices(),
    );
  }

  if (!getIt.isRegistered<DatabaseService>()) {
    getIt.registerLazySingleton<DatabaseService>(() => SupabaseServices());
  }

  if (!getIt.isRegistered<AuthRepo>()) {
    getIt.registerLazySingleton<AuthRepo>(
      () => AuthRepoImpl(
        supabaseAuthServices: getIt<SupabaseAuthServices>(),
        databaseService: getIt<DatabaseService>(),
      ),
    );
  }

  if (!getIt.isRegistered<HomeRepo>()) {
    getIt.registerLazySingleton<HomeRepo>(
      () => HomeRepoImpl(databaseService: getIt<DatabaseService>()),
    );
  }
  if (!getIt.isRegistered<ProductRepo>()) {
    getIt.registerLazySingleton<ProductRepo>(
      () => ProductRepoImpl(databaseService: getIt<DatabaseService>()),
    );
  }
}
