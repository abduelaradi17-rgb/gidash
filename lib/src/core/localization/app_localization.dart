import 'package:flutter/material.dart';

class AppLocalization {
  AppLocalization(this.locale);

  final Locale locale;

  static AppLocalization of(BuildContext context) {
    return AppLocalization(Localizations.localeOf(context));
  }

  bool get isArabic => locale.languageCode == 'ar';

  String get appName => 'جيداش';
  String get phoneNumberLabel => 'رقم الهاتف';
  String get otpLabel => 'رمز التحقق';
  String get loginTitle => 'تسجيل الدخول';
  String get loginButton => 'دخول';
  String get feedTitle => 'إعلانات اليوم';
}
