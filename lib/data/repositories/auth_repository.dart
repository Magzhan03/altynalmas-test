import 'package:flutter_application/data/api/auth_interceptor.dart';
import 'package:flutter_application/data/datasources/auth_remote_data_source.dart';

class AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthInterceptor _authInterceptor;

  AuthRepository(this._remoteDataSource, this._authInterceptor);

  Future<bool> login({required String username, required String password}) async {
    try {
      // 1. Вызываем метод у DataSource (Repository не знает про Dio и эндпоинты)
      final authResponse = await _remoteDataSource.login(
        username: username,
        password: password,
      );

      // 2. Сохраняем токен через интерцептор
      // Предполагаем, что DataSource вернул модель или Map с полем accessToken
      await _authInterceptor.setToken(authResponse.accessToken);
      
      return true;
    } catch (e) {
      // Здесь можно поймать конкретные ошибки (например, NoNetworkException)
      return false;
    }
  }
}