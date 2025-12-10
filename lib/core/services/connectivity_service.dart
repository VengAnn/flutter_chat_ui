import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';

/// Network connectivity service without external packages
class ConnectivityService {
  ConnectivityService._();

  static final ConnectivityService _instance = ConnectivityService._();
  static ConnectivityService get instance => _instance;

  final _connectivityController =
      StreamController<ConnectivityStatus>.broadcast();
  Stream<ConnectivityStatus> get onConnectivityChanged =>
      _connectivityController.stream;

  Timer? _checkTimer;
  ConnectivityStatus _lastStatus = ConnectivityStatus.unknown;

  /// Start periodic connectivity checking
  void startMonitoring({Duration interval = const Duration(seconds: 5)}) {
    _checkTimer?.cancel();
    _checkTimer = Timer.periodic(interval, (_) => checkConnectivity());
    // Initial check
    checkConnectivity();
  }

  /// Stop monitoring
  void stopMonitoring() {
    _checkTimer?.cancel();
    _checkTimer = null;
  }

  /// Check current connectivity status
  Future<ConnectivityStatus> checkConnectivity() async {
    try {
      // Try to lookup a reliable host
      final result = await InternetAddress.lookup(
        'google.com',
      ).timeout(const Duration(seconds: 5));

      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        _updateStatus(ConnectivityStatus.connected);
        return ConnectivityStatus.connected;
      }
    } on SocketException catch (_) {
      _updateStatus(ConnectivityStatus.disconnected);
      return ConnectivityStatus.disconnected;
    } on TimeoutException catch (_) {
      _updateStatus(ConnectivityStatus.disconnected);
      return ConnectivityStatus.disconnected;
    } catch (e) {
      debugPrint('Connectivity check error: $e');
    }

    _updateStatus(ConnectivityStatus.disconnected);
    return ConnectivityStatus.disconnected;
  }

  /// Check if connected (quick check)
  Future<bool> get isConnected async {
    final status = await checkConnectivity();
    return status == ConnectivityStatus.connected;
  }

  void _updateStatus(ConnectivityStatus status) {
    if (_lastStatus != status) {
      _lastStatus = status;
      _connectivityController.add(status);
    }
  }

  /// Get last known status
  ConnectivityStatus get lastStatus => _lastStatus;

  /// Dispose resources
  void dispose() {
    stopMonitoring();
    _connectivityController.close();
  }
}

/// Connectivity status enum
enum ConnectivityStatus { connected, disconnected, unknown }

/// Extension for easy status checking
extension ConnectivityStatusX on ConnectivityStatus {
  bool get isConnected => this == ConnectivityStatus.connected;
  bool get isDisconnected => this == ConnectivityStatus.disconnected;
  bool get isUnknown => this == ConnectivityStatus.unknown;

  String get message {
    switch (this) {
      case ConnectivityStatus.connected:
        return 'Connected to internet';
      case ConnectivityStatus.disconnected:
        return 'No internet connection';
      case ConnectivityStatus.unknown:
        return 'Checking connection...';
    }
  }
}
