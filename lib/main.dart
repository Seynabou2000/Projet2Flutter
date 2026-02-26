import 'package:app_dbe6/config/routeur.dart';
import 'package:app_dbe6/core/constant/app_constants.dart';
import 'package:app_dbe6/core/localization/app_locale.dart';
import 'package:app_dbe6/core/theme/theme_perso.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //Titre de l'application
      title: AppConstants.titreApplication,

      //suopprimer le bugs banner
      debugShowCheckedModeBanner: false,

      //Gérer les routes de l'application
      // routes: Routeur.toutesLesRoutes,
      onGenerateRoute: Routeur.genererLesRouteDynamiquement,
      initialRoute: Routeur.routeAccueil,
      onUnknownRoute: Routeur.genererLesRouteDynamiquement,

      // Theme de l'application
      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,
      themeMode: ThemeMode.system,

      //Localisation de l'application
      locale: AppLocale.localeParDefaut,
      supportedLocales: AppLocale.toutesLesLocales,
      localizationsDelegates: AppLocale.delegates,
      localeResolutionCallback: AppLocale.resolutionLocaleParDefaut,
    );
  }
}
