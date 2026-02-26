import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; // ✅ Import ajouté

class AppLocale {
  // ✅ Tous les membres doivent être static
  static const Locale localeParDefaut = Locale('fr', 'FR'); // ✅ const et static
  
  // Les langues supportées
  static const List<Locale> toutesLesLocales = [ // ✅ const et static
    Locale('fr', 'FR'),
    Locale('en', 'US'),
    Locale('ar', 'SA'),
  ];
  
  // Les delegations de localization permettent à l'application si elle est en arabe la direction de l'écriture
  // cupertino: flutter définit sa propre interface permet de gérer le fenêtre de confirmation et pour android on utilise material
  static const List<LocalizationsDelegate<dynamic>> delegates = [ // ✅ const et static
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];
  
  // Résolution de la locale par défaut
  static Locale resolutionLocaleParDefaut(
    Locale? locale,
    Iterable<Locale> supportedLocales,
  ) {
    if (locale != null) {
      for (Locale supportedLocale in supportedLocales) {
        if (supportedLocale.languageCode == locale.languageCode && 
            supportedLocale.countryCode == locale.countryCode) {
          return supportedLocale;
        }
      }
    }
    return localeParDefaut; // ✅ Maintenant accessible car static
  }
}