import '../models/user_model.dart';

/// Auth repository interface
abstract class AuthRepository {
  /// Login with email and password
  Future<UserModel> login({required String email, required String password});

  /// Register new user
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  });

  /// Logout current user
  Future<void> logout();

  /// Get current authenticated user
  Future<UserModel?> getCurrentUser();

  /// Check if user is authenticated
  Future<bool> isAuthenticated();

  /// Refresh auth token
  Future<String> refreshToken();
}
