import 'package:dio/dio.dart';
import '../models/auth_response.dart'; // Если создал модель

class AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSource(this._dio);

  Future<AuthResponse> login({
    required String username,
    required String password,
  }) async {
    final response = await _dio.post(
      '/oauth2/token',
      data: {
        'username': username,
        'password': password,
        'grant_type': 'password',
      },
      options: Options(contentType: Headers.formUrlEncodedContentType),
    );
    
    // Возвращаем распарсенную модель
    return AuthResponse.fromJson(response.data);
  }
}