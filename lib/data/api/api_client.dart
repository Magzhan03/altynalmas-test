import 'package:dio/dio.dart';
import 'package:flutter_application/data/api/auth_interceptor.dart';
import 'package:flutter_application/core/config/env.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:flutter/foundation.dart';

class ApiClient {
  late final Dio dio;
  final AuthInterceptor authInterceptor;

  ApiClient({required this.authInterceptor}) {
    dio = Dio(
      BaseOptions(
        baseUrl: Env.apiUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.addAll([
      authInterceptor,
      // Логируем запросы только в режиме разработки (Debug)
      if (kDebugMode)
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: false,
          error: true,
          compact: true,
        ),
    ]);
  }
}