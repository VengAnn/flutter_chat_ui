import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Font families for the app
/// - English: Poppins (clean, modern, great for UI)
/// - Khmer: Battambang (native Khmer font)
class AppFonts {
  AppFonts._();

  /// English font family
  static const String english = 'Poppins';

  /// Khmer font family (Battambang)
  static const String khmer = 'Battambang';

  /// Get font family based on locale
  static String forLocale(String languageCode) {
    return languageCode == 'km' ? khmer : english;
  }
}

/// Reusable text styles for the app
///
/// Usage:
/// ```dart
/// Text('Hello', style: AppTextStyles.h1)
/// Text('Hello', style: AppTextStyles.bodyLarge.bold)
/// Text('Hello', style: AppTextStyles.bodyMedium.primary)
/// Text('សួស្តី', style: AppTextStyles.h1.khmer)
/// ```
class AppTextStyles {
  AppTextStyles._();

  // ============== Font Families ==============
  static const String fontFamily = 'Poppins';
  static const String fontFamilyKhmer = 'Battambang';

  // ============== Font Weights ==============
  static const FontWeight thin = FontWeight.w100;
  static const FontWeight extraLight = FontWeight.w200;
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
  static const FontWeight extraBold = FontWeight.w800;
  static const FontWeight black = FontWeight.w900;

  // ============== Display Styles ==============
  static const TextStyle displayLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 57,
    fontWeight: regular,
    height: 1.12,
    letterSpacing: -0.25,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 45,
    fontWeight: regular,
    height: 1.16,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 36,
    fontWeight: regular,
    height: 1.22,
  );

  // ============== Headline Styles ==============
  static const TextStyle h1 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: bold,
    height: 1.25,
    letterSpacing: -0.5,
  );

  static const TextStyle h2 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    fontWeight: bold,
    height: 1.29,
    letterSpacing: -0.25,
  );

  static const TextStyle h3 = TextStyle(
    fontSize: 24,
    fontWeight: semiBold,
    height: 1.33,
  );

  static const TextStyle h4 = TextStyle(
    fontSize: 20,
    fontWeight: semiBold,
    height: 1.4,
  );

  static const TextStyle h5 = TextStyle(
    fontSize: 18,
    fontWeight: semiBold,
    height: 1.44,
  );

  static const TextStyle h6 = TextStyle(
    fontSize: 16,
    fontWeight: semiBold,
    height: 1.5,
  );

  // ============== Title Styles ==============
  static const TextStyle titleLarge = TextStyle(
    fontSize: 22,
    fontWeight: medium,
    height: 1.27,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: medium,
    height: 1.5,
    letterSpacing: 0.15,
  );

  static const TextStyle titleSmall = TextStyle(
    fontSize: 14,
    fontWeight: medium,
    height: 1.43,
    letterSpacing: 0.1,
  );

  // ============== Body Styles ==============
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: regular,
    height: 1.5,
    letterSpacing: 0.15,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: regular,
    height: 1.43,
    letterSpacing: 0.25,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: regular,
    height: 1.33,
    letterSpacing: 0.4,
  );

  // ============== Label Styles ==============
  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: medium,
    height: 1.43,
    letterSpacing: 0.1,
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: medium,
    height: 1.33,
    letterSpacing: 0.5,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: 10,
    fontWeight: medium,
    height: 1.6,
    letterSpacing: 0.5,
  );

  // ============== Caption & Overline ==============
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: regular,
    height: 1.33,
    letterSpacing: 0.4,
    color: AppColors.grey500,
  );

  static const TextStyle overline = TextStyle(
    fontSize: 10,
    fontWeight: medium,
    height: 1.6,
    letterSpacing: 1.5,
  );

  // ============== Button Styles ==============
  static const TextStyle buttonLarge = TextStyle(
    fontSize: 16,
    fontWeight: semiBold,
    height: 1.5,
    letterSpacing: 0.5,
  );

  static const TextStyle buttonMedium = TextStyle(
    fontSize: 14,
    fontWeight: semiBold,
    height: 1.43,
    letterSpacing: 0.5,
  );

  static const TextStyle buttonSmall = TextStyle(
    fontSize: 12,
    fontWeight: semiBold,
    height: 1.33,
    letterSpacing: 0.5,
  );

  // ============== Link Styles ==============
  static const TextStyle link = TextStyle(
    fontSize: 14,
    fontWeight: medium,
    height: 1.43,
    color: AppColors.primary,
    decoration: TextDecoration.underline,
  );

  // ============== Input Styles ==============
  static const TextStyle inputText = TextStyle(
    fontSize: 16,
    fontWeight: regular,
    height: 1.5,
  );

  static const TextStyle inputHint = TextStyle(
    fontSize: 16,
    fontWeight: regular,
    height: 1.5,
    color: AppColors.grey400,
  );

  static const TextStyle inputLabel = TextStyle(
    fontSize: 14,
    fontWeight: medium,
    height: 1.43,
  );

  static const TextStyle inputError = TextStyle(
    fontSize: 12,
    fontWeight: regular,
    height: 1.33,
    color: AppColors.error,
  );

  // ============== Chat Styles ==============
  static const TextStyle chatMessage = TextStyle(
    fontSize: 15,
    fontWeight: regular,
    height: 1.4,
  );

  static const TextStyle chatTime = TextStyle(
    fontSize: 11,
    fontWeight: regular,
    height: 1.2,
    color: AppColors.grey400,
  );

  static const TextStyle chatName = TextStyle(
    fontSize: 14,
    fontWeight: semiBold,
    height: 1.4,
  );
}

/// Extension for easy text style modifications
extension TextStyleX on TextStyle {
  // ============== Weight Modifiers ==============
  TextStyle get thin => copyWith(fontWeight: FontWeight.w100);
  TextStyle get extraLight => copyWith(fontWeight: FontWeight.w200);
  TextStyle get light => copyWith(fontWeight: FontWeight.w300);
  TextStyle get regular => copyWith(fontWeight: FontWeight.w400);
  TextStyle get medium => copyWith(fontWeight: FontWeight.w500);
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);
  TextStyle get bold => copyWith(fontWeight: FontWeight.w700);
  TextStyle get extraBold => copyWith(fontWeight: FontWeight.w800);
  TextStyle get black => copyWith(fontWeight: FontWeight.w900);

  // ============== Size Modifiers ==============
  TextStyle size(double size) => copyWith(fontSize: size);
  TextStyle get xs => copyWith(fontSize: 10);
  TextStyle get sm => copyWith(fontSize: 12);
  TextStyle get md => copyWith(fontSize: 14);
  TextStyle get lg => copyWith(fontSize: 16);
  TextStyle get xl => copyWith(fontSize: 18);
  TextStyle get xxl => copyWith(fontSize: 20);

  // ============== Color Modifiers ==============
  TextStyle withColor(Color color) => copyWith(color: color);
  TextStyle get primary => copyWith(color: AppColors.primary);
  TextStyle get secondary => copyWith(color: AppColors.secondary);
  TextStyle get white => copyWith(color: AppColors.white);
  TextStyle get black_ => copyWith(color: AppColors.black);
  TextStyle get grey => copyWith(color: AppColors.grey500);
  TextStyle get greyLight => copyWith(color: AppColors.grey400);
  TextStyle get greyDark => copyWith(color: AppColors.grey700);
  TextStyle get error => copyWith(color: AppColors.error);
  TextStyle get success => copyWith(color: AppColors.success);
  TextStyle get warning => copyWith(color: AppColors.warning);
  TextStyle get info => copyWith(color: AppColors.info);

  // ============== Style Modifiers ==============
  TextStyle get italic => copyWith(fontStyle: FontStyle.italic);
  TextStyle get underline => copyWith(decoration: TextDecoration.underline);
  TextStyle get lineThrough => copyWith(decoration: TextDecoration.lineThrough);
  TextStyle get overlined => copyWith(decoration: TextDecoration.overline);

  // ============== Height & Spacing ==============
  TextStyle withHeight(double height) => copyWith(height: height);
  TextStyle withSpacing(double spacing) => copyWith(letterSpacing: spacing);
  TextStyle get tight => copyWith(height: 1.1);
  TextStyle get relaxed => copyWith(height: 1.6);
  TextStyle get loose => copyWith(height: 2.0);

  // ============== Opacity ==============
  TextStyle withAlpha(double alpha) =>
      copyWith(color: color?.withValues(alpha: alpha));
  TextStyle get subtle => withAlpha(0.6);
  TextStyle get muted => withAlpha(0.4);

  // ============== Responsive ==============
  TextStyle responsive(double factor) =>
      copyWith(fontSize: (fontSize ?? 14) * factor);

  // ============== Font Family ==============
  /// Switch to Khmer font (Battambang)
  TextStyle get khmer => copyWith(
    fontFamily: AppTextStyles.fontFamilyKhmer,
    height: 1.6, // Khmer needs more line height
  );

  /// Switch to English font (Poppins)
  TextStyle get english => copyWith(fontFamily: AppTextStyles.fontFamily);

  /// Set font based on language code
  TextStyle forLanguage(String languageCode) {
    if (languageCode == 'km') {
      return khmer;
    }
    return english;
  }
}
