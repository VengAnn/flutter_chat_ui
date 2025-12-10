import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../localization/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        connectivityAsync.when(
          data: (status) {
            if (status.isDisconnected) {
              return _buildOfflineBanner(l10n);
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

  Widget _buildOfflineBanner(AppLocalizations? l10n) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      color: AppColors.error,
      child: SafeArea(
        bottom: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              color: AppColors.white,
              size: 18,
            ),
            const SizedBox(width: 8),
            Text(
              l10n?.noInternet ?? 'No internet connection',
              style: AppTextStyles.labelMedium.copyWith(color: AppColors.white),
            ),
          ],
        ),
      ),
    );
  }
}

/// Wrapper scaffold with connectivity banner
class ConnectivityScaffold extends ConsumerWidget {
  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Color? backgroundColor;
  final bool extendBodyBehindAppBar;

  const ConnectivityScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.backgroundColor,
    this.extendBodyBehindAppBar = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connectivityAsync = ref.watch(connectivityStatusProvider);
    final l10n = AppLocalizations.of(context);
    final isOffline =
        connectivityAsync.whenOrNull(data: (status) => status.isDisconnected) ??
        false;

    return Scaffold(
      backgroundColor: backgroundColor,
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      appBar: appBar,
      body: Column(
        children: [
          if (isOffline) _buildOfflineBanner(l10n),
          Expanded(child: body),
        ],
      ),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }

  Widget _buildOfflineBanner(AppLocalizations? l10n) {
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
            l10n?.noInternet ?? 'No internet connection',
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
