import '../models/user_model.dart';
import '../services/network_service.dart';
import '../services/storage_service.dart';
import '../constants/api_endpoints.dart';
import '../constants/app_constants.dart';
import '../repositories/auth_repository.dart';

/// Auth repository implementation
class AuthRepositoryImpl implements AuthRepository {
  final NetworkService _networkService;
  final StorageService _storageService;

  AuthRepositoryImpl({
    required NetworkService networkService,
    required StorageService storageService,
  }) : _networkService = networkService,
       _storageService = storageService;

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _networkService.post(
      ApiEndpoints.login,
      data: {'email': email, 'password': password},
    );

    final data = response.data as Map<String, dynamic>;
    final token = data['token'] as String;
    final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);

    // Store token
    await _storageService.setString(AppConstants.tokenKey, token);

    return user;
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await _networkService.post(
      ApiEndpoints.register,
      data: {'name': name, 'email': email, 'password': password},
    );

    final data = response.data as Map<String, dynamic>;
    final token = data['token'] as String;
    final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);

    // Store token
    await _storageService.setString(AppConstants.tokenKey, token);

    return user;
  }

  @override
  Future<void> logout() async {
    try {
      await _networkService.post(ApiEndpoints.logout);
    } finally {
      // Clear local storage
      await _storageService.remove(AppConstants.tokenKey);
      await _storageService.remove(AppConstants.userKey);
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    final token = _storageService.getString(AppConstants.tokenKey);
    if (token == null) return null;

    final response = await _networkService.get(ApiEndpoints.profile);
    final data = response.data as Map<String, dynamic>;
    return UserModel.fromJson(data);
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = _storageService.getString(AppConstants.tokenKey);
    return token != null;
  }

  @override
  Future<String> refreshToken() async {
    final response = await _networkService.post(ApiEndpoints.refreshToken);
    final data = response.data as Map<String, dynamic>;
    final token = data['token'] as String;

    await _storageService.setString(AppConstants.tokenKey, token);
    return token;
  }
}
