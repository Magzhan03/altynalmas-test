import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_application/core/config/env.dart';
// Добавь пакет: flutter pub add flutter_secure_storage
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthInterceptor extends Interceptor {
  final FlutterSecureStorage _storage;
  String? _bearerToken;

  AuthInterceptor(this._storage);

  @override
  void onRequest(
    RequestOptions options, 
    RequestInterceptorHandler handler,
  ) async {
    // 1. Если это запрос на логин
    if (options.path.contains('/oauth2/token')) {
      final authString = '${Env.basicAuthUsername}:${Env.basicAuthPassword}';
      final encoded = base64.encode(utf8.encode(authString));
      options.headers['Authorization'] = 'Basic $encoded';
      return handler.next(options);
    }

    // 2. Если токена нет в памяти, пробуем взять из защищенного хранилища
    _bearerToken ??= await _storage.read(key: 'auth_token');

    // 3. Добавляем токен, если он есть
    if (_bearerToken != null) {
      options.headers['Authorization'] = 'Bearer $_bearerToken';
    }

    return handler.next(options);
  }

  // Метод для сохранения токена (вызываем из репозитория при успехе)
  Future<void> setToken(String token) async {
    _bearerToken = token;
    await _storage.write(key: 'auth_token', value: token);
  }

  // Метод для очистки (вызываем при Logout)
  Future<void> clearToken() async {
    _bearerToken = null;
    await _storage.delete(key: 'auth_token');
  }
}