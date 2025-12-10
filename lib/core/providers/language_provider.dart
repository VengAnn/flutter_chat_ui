import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/service_locator.dart';

/// Key used to store the selected language in SharedPreferences
const String _languageKey = 'app_language';

/// Enum representing supported languages in the app.
/// Each language has a code (for Locale) and display name.
enum AppLanguage {
  /// English language - uses 'en' locale code
  english('en', 'English'),

  /// Khmer language - uses 'km' locale code
  khmer('km', 'ភាសាខ្មែរ');

  /// The locale code (e.g., 'en', 'km') used by Flutter's Locale
  final String code;

  /// The display name shown to users in language selection UI
  final String name;

  /// Constructor requiring both code and name
  const AppLanguage(this.code, this.name);

  /// Converts this AppLanguage to a Flutter Locale object
  Locale get locale => Locale(code);

  /// Factory method to get AppLanguage from a locale code string.
  /// Returns english as default if code is not found.
  static AppLanguage fromCode(String code) {
    return AppLanguage.values.firstWhere(
      (lang) => lang.code == code,
      orElse: () => AppLanguage.english,
    );
  }
}

/// StateNotifier that manages the current app language.
/// Handles loading saved language from storage and persisting changes.
class LanguageNotifier extends StateNotifier<AppLanguage> {
  /// Constructor - starts with English and loads saved preference
  LanguageNotifier() : super(AppLanguage.english) {
    _loadSavedLanguage();
  }

  /// Loads the previously saved language from SharedPreferences.
  /// If no language was saved, keeps the default (English).
  Future<void> _loadSavedLanguage() async {
    final prefs = ServiceLocator.prefs;
    final code = prefs.getString(_languageKey);
    if (code != null) {
      state = AppLanguage.fromCode(code);
    }
  }

  /// Changes the app language and saves it to SharedPreferences.
  /// [language] - The new language to set
  Future<void> setLanguage(AppLanguage language) async {
    state = language;
    final prefs = ServiceLocator.prefs;

    await prefs.setString(_languageKey, language.code);
  }

  /// Toggles between English and Khmer languages.
  /// Useful for a simple language switch button.
  void toggleLanguage() {
    if (state == AppLanguage.english) {
      setLanguage(AppLanguage.khmer);
    } else {
      setLanguage(AppLanguage.english);
    }
  }
}

/// Provider that exposes the LanguageNotifier for state management.
/// Use ref.watch(languageProvider) to get current AppLanguage.
/// Use ref.read(languageProvider.notifier) to call setLanguage/toggleLanguage.
final languageProvider = StateNotifierProvider<LanguageNotifier, AppLanguage>((
  ref,
) {
  return LanguageNotifier();
});

/// Provider that converts the current AppLanguage to a Locale.
/// Used by MaterialApp's locale property for localization.
final localeProvider = Provider<Locale>((ref) {
  final language = ref.watch(languageProvider);
  return language.locale;
});
