import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/app_failure.dart';
import '../models/user_model.dart';

/// Response shape from your Spring Boot auth (adjust to match backend).
class LoginResponse {
  LoginResponse({this.accessToken, this.refreshToken, this.user});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      user: json['user'] != null
          ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
          : null,
    );
  }

  final String? accessToken;
  final String? refreshToken;
  final UserModel? user;
}

class AuthRemoteDataSource {
  AuthRemoteDataSource({
    required Dio dio,
    FlutterSecureStorage? storage,
  })  : _dio = dio,
        _storage = storage ?? const FlutterSecureStorage();

  final Dio _dio;
  final FlutterSecureStorage _storage;

  Future<LoginResponse> login(String email, String password) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiConstants.loginPath,
        data: {'email': email, 'password': password},
      );
      final data = response.data;
      if (data == null) throw const AuthFailure('Invalid response');
      return LoginResponse.fromJson(data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw const AuthFailure('Invalid email or password');
      }
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        throw const NetworkFailure();
      }
      final msg = e.response?.data is Map
          ? (e.response!.data as Map)['message']?.toString()
          : null;
      throw AuthFailure(msg ?? e.message ?? 'Login failed');
    }
  }

  Future<void> saveTokens({
    required String accessToken,
    String? refreshToken,
  }) async {
    await _storage.write(key: StorageConstants.jwtKey, value: accessToken);
    if (refreshToken != null) {
      await _storage.write(
          key: StorageConstants.refreshTokenKey, value: refreshToken);
    }
  }

  Future<void> saveUserId(String userId) async {
    await _storage.write(key: StorageConstants.userIdKey, value: userId);
  }

  Future<void> clearTokens() async {
    await _storage.delete(key: StorageConstants.jwtKey);
    await _storage.delete(key: StorageConstants.refreshTokenKey);
    await _storage.delete(key: StorageConstants.userIdKey);
  }

  Future<UserModel?> getCurrentUser() async {
    try {
      final response =
          await _dio.get<Map<String, dynamic>>(ApiConstants.mePath);
      final data = response.data;
      if (data == null) return null;
      return UserModel.fromJson(data);
    } on DioException catch (_) {
      return null;
    }
  }
}
