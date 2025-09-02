import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppLocalization {
  static Iterable<Locale> getSupportedLocales() {
    return [
      Locale('en', 'US'),
      Locale('es', 'ES'), // Add more as needed
    ];
  }

  static Iterable<LocalizationsDelegate> getLocalizationsDelegates() {
    return [
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ];
  }

  static Locale? getLocale() {
    return null; // Set to specific locale if needed, e.g., Locale('en', 'US')
  }

  static LocaleResolutionCallback? getLocaleResolutionCallback() {
    return (locale, supportedLocales) {
      for (var supportedLocale in supportedLocales) {
        if (locale != null &&
            locale.languageCode == supportedLocale.languageCode &&
            locale.countryCode == supportedLocale.countryCode) {
          return supportedLocale;
        }
      }
      return supportedLocales.first; // Fallback to first supported locale
    };
  }
}
