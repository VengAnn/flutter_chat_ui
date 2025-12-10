import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Supported app languages
enum AppLanguage {
  english('en', 'English', 'English'),
  khmer('km', 'ខ្មែរ', 'Khmer');

  final String code;
  final String name;
  final String englishName;

  const AppLanguage(this.code, this.name, this.englishName);

  Locale get locale => Locale(code);

  static AppLanguage fromCode(String code) {
    return AppLanguage.values.firstWhere(
      (lang) => lang.code == code,
      orElse: () => AppLanguage.english,
    );
  }
}

/// App localization service
class AppLocalizations {
  final Locale locale;
  late Map<String, dynamic> _translations;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// Load translations from JSON
  Future<bool> load() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/translations/${locale.languageCode}.json',
      );
      _translations = json.decode(jsonString) as Map<String, dynamic>;
      return true;
    } catch (e) {
      debugPrint('Error loading translations: $e');
      _translations = {};
      return false;
    }
  }

  /// Get translation by key (supports nested keys with dot notation)
  /// Example: t('auth.welcome_back') or t('common.ok')
  String t(String key, {Map<String, String>? args}) {
    final keys = key.split('.');
    dynamic value = _translations;

    for (final k in keys) {
      if (value is Map<String, dynamic> && value.containsKey(k)) {
        value = value[k];
      } else {
        return key; // Return key if translation not found
      }
    }

    String result = value.toString();

    // Replace placeholders like {count}, {time} etc.
    if (args != null) {
      args.forEach((argKey, argValue) {
        result = result.replaceAll('{$argKey}', argValue);
      });
    }

    return result;
  }

  /// Quick access to common translations
  String get appName => t('app_name');

  // Common
  String get ok => t('common.ok');
  String get cancel => t('common.cancel');
  String get save => t('common.save');
  String get delete => t('common.delete');
  String get edit => t('common.edit');
  String get close => t('common.close');
  String get back => t('common.back');
  String get next => t('common.next');
  String get done => t('common.done');
  String get retry => t('common.retry');
  String get loading => t('common.loading');
  String get error => t('common.error');
  String get success => t('common.success');
  String get search => t('common.search');
  String get settings => t('common.settings');
  String get profile => t('common.profile');
  String get logout => t('common.logout');
  String get login => t('common.login');
  String get register => t('common.register');

  /// Check if current language is Khmer
  bool get isKhmer => locale.languageCode == 'km';

  /// Check if current language is English
  bool get isEnglish => locale.languageCode == 'en';
}

/// Localization delegate
class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLanguage.values.any((lang) => lang.code == locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

/// Extension for easy access
extension LocalizationContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
  String tr(String key, {Map<String, String>? args}) => l10n.t(key, args: args);
}
