import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/connectivity_provider.dart';
import '../services/connectivity_service.dart';
import '../themes/app_colors.dart';
import '../themes/app_text_styles.dart';

/// Widget that shows a banner when offline
class ConnectivityBanner extends ConsumerWidget {
  final Widget child;

  const ConnectivityBanner({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectivityAsync = ref.watch(connectivityStatusProvider);

    return Column(
      children: [
        connectivityAsync.when(
          data: (status) {
            if (status.isDisconnected) {
              return _buildOfflineBanner();
            }
            return const SizedBox.shrink();
          },
          loading: () => const SizedBox.shrink(),
          error: (_, _) => const SizedBox.shrink(),
        ),
        Expanded(child: child),
      ],
    );
  }

  Widget _buildOfflineBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      color: AppColors.error,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.wifi_off_rounded, color: AppColors.white, size: 18),
          const SizedBox(width: 8),
          Text(
            'No internet connection',
            style: AppTextStyles.labelMedium.copyWith(color: AppColors.white),
          ),
        ],
      ),
    );
  }
}

/// Mixin for checking connectivity in StatefulWidgets
mixin ConnectivityMixin<T extends StatefulWidget> on State<T> {
  final _connectivityService = ConnectivityService.instance;

  Future<bool> checkConnection({
    bool showSnackBar = true,
    String? message,
  }) async {
    final isConnected = await _connectivityService.isConnected;

    if (!isConnected && showSnackBar && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message ?? 'No internet connection'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }

    return isConnected;
  }
}
