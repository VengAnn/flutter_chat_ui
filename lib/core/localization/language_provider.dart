import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_localizations.dart';
import '../services/service_locator.dart';

const String _languageKey = 'app_language';

/// Language state notifier
class LanguageNotifier extends StateNotifier<AppLanguage> {
  LanguageNotifier() : super(AppLanguage.english) {
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final prefs = ServiceLocator.prefs;
    final code = prefs.getString(_languageKey);
    if (code != null) {
      state = AppLanguage.fromCode(code);
    }
  }

  Future<void> setLanguage(AppLanguage language) async {
    state = language;
    final prefs = ServiceLocator.prefs;
    await prefs.setString(_languageKey, language.code);
  }

  void toggleLanguage() {
    if (state == AppLanguage.english) {
      setLanguage(AppLanguage.khmer);
    } else {
      setLanguage(AppLanguage.english);
    }
  }
}

/// Language provider
final languageProvider = StateNotifierProvider<LanguageNotifier, AppLanguage>((
  ref,
) {
  return LanguageNotifier();
});

/// Current locale provider
final localeProvider = Provider<Locale>((ref) {
  final language = ref.watch(languageProvider);
  return language.locale;
});
