import 'package:flutter_application/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_application/data/repositories/auth_repository.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_application/data/api/api_client.dart';
import 'package:flutter_application/data/api/auth_interceptor.dart';
// import 'package:flutter_application/data/repositories/auth_repository.dart';

final getIt = GetIt.instance;

void setupLocator() {
  // Настройка для Web: без этого в Chrome будет белый экран
  const secureStorage = FlutterSecureStorage(
    webOptions: WebOptions(
      dbName: 'my_app_db',
      publicKey: 'secure_storage_key',
    ),
  );

  // 1. Интерцептор
  getIt.registerSingleton<AuthInterceptor>(AuthInterceptor(secureStorage));
  
  // 2. ApiClient
  getIt.registerSingleton<ApiClient>(
    ApiClient(authInterceptor: getIt<AuthInterceptor>()),
  );

  // 3. Data Source
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<ApiClient>().dio),
  );

  // 4. Repository
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      getIt<AuthRemoteDataSource>(),
      getIt<AuthInterceptor>(),
    ),
  );
  
  print("Локатор — ОК"); // Добавь это здесь, чтобы увидеть в консоли
}