import 'package:shared_preferences/shared_preferences.dart';

import 'storage_service.dart';
import 'network_service.dart';

/// Service locator for dependency injection
class ServiceLocator {
  ServiceLocator._();

  static late final SharedPreferences _prefs;
  static late final StorageService _storageService;
  static late final NetworkService _networkService;

  /// Initialize all services
  static Future<void> init() async {
    // Initialize SharedPreferences
    _prefs = await SharedPreferences.getInstance();

    // Initialize Storage Service
    _storageService = StorageService(_prefs);

    // Initialize Network Service
    _networkService = NetworkService();
  }

  /// Get SharedPreferences instance
  static SharedPreferences get prefs => _prefs;

  /// Get Storage Service
  static StorageService get storage => _storageService;

  /// Get Network Service
  static NetworkService get network => _networkService;
}
