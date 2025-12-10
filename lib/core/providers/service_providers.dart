import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/service_locator.dart';
import '../services/network_service.dart';
import '../services/storage_service.dart';

/// Network service provider
final networkServiceProvider = Provider<NetworkService>((ref) {
  return ServiceLocator.network;
});

/// Storage service provider
final storageServiceProvider = Provider<StorageService>((ref) {
  return ServiceLocator.storage;
});
