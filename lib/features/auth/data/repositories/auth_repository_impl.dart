import '../../../../core/errors/app_failure.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required AuthRemoteDataSource remoteDataSource})
      : _remote = remoteDataSource;

  final AuthRemoteDataSource _remote;

  @override
  Future<User> login(String email, String password) async {
    final response = await _remote.login(email, password);
    final token = response.accessToken;
    final user = response.user;
    if (token == null || user == null) {
      throw const AuthFailure('Invalid response from server');
    }
    await _remote.saveTokens(
      accessToken: token,
      refreshToken: response.refreshToken,
    );
    await _remote.saveUserId(user.id);
    return user.toEntity();
  }

  @override
  Future<void> logout() async {
    await _remote.clearTokens();
  }

  @override
  Future<User?> getCurrentUser() async {
    final model = await _remote.getCurrentUser();
    return model?.toEntity();
  }

  @override
  Future<bool> isLoggedIn() async {
    final user = await getCurrentUser();
    return user != null;
  }
}
