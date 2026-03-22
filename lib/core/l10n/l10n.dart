// Placeholder until flutter gen-l10n is run locally.
// Run: flutter gen-l10n
// Then replace this file's export with:
//   export 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('es'),
  ];

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appTitle': 'Flutter Boilerplate',
      'login': 'Login',
      'signInWithGoogle': 'Sign in with Google',
      'home': 'Home',
      'settings': 'Settings',
      'logout': 'Logout',
      'darkMode': 'Dark Mode',
      'language': 'Language',
      'welcome': 'Welcome',
    },
    'es': {
      'appTitle': 'Flutter Boilerplate',
      'login': 'Iniciar Sesión',
      'signInWithGoogle': 'Iniciar sesión con Google',
      'home': 'Inicio',
      'settings': 'Configuración',
      'logout': 'Cerrar Sesión',
      'darkMode': 'Modo Oscuro',
      'language': 'Idioma',
      'welcome': 'Bienvenido',
    },
  };

  String get appTitle => _localizedValues[locale.languageCode]!['appTitle']!;
  String get login => _localizedValues[locale.languageCode]!['login']!;
  String get signInWithGoogle => _localizedValues[locale.languageCode]!['signInWithGoogle']!;
  String get home => _localizedValues[locale.languageCode]!['home']!;
  String get settings => _localizedValues[locale.languageCode]!['settings']!;
  String get logout => _localizedValues[locale.languageCode]!['logout']!;
  String get darkMode => _localizedValues[locale.languageCode]!['darkMode']!;
  String get language => _localizedValues[locale.languageCode]!['language']!;
  String get welcome => _localizedValues[locale.languageCode]!['welcome']!;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      ['en', 'es'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
