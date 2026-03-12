import 'package:dio/dio.dart';

import 'auth_interceptor.dart';

/// Configured Dio client with base URL, timeouts, and auth interceptor.
Dio createDioClient({required String baseUrl, AuthInterceptor? authInterceptor}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  dio.interceptors.add(authInterceptor ?? AuthInterceptor());
  dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));

  return dio;
}
