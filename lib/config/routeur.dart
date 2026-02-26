import 'package:app_dbe6/views/page_acceuil.dart';
import 'package:app_dbe6/views/page_boutique.dart';
import 'package:app_dbe6/views/page_compteur.dart';
import 'package:app_dbe6/views/page_erreur.dart';
import 'package:app_dbe6/views/page_profil.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  //Definir les routes de l'application
  static const String routeAccueil='/page-acceuil';
  static const String pageCompteur='/page-compteur';
  static const String pageBoutique='/page-boutique';
  static const String pageProfil='/page-profil';

  // //Map des route de l'application
  // static Map<String,WidgetBuilder> toutesLesRoutes={
  //   routeAccueil:(context)=>const PageAcceuil(),
  //   pageCompteur:(context)=>const PageCompteur(),
  //   pageBoutique:(context)=>const PageBoutique(),
  //   pageProfil:(context)=>const PageProfil(),
  // };
  //generer dynamiquement les routes pour utiliser les parametres

  static Route<dynamic> genererLesRouteDynamiquement(RouteSettings settings){
    switch(settings.name){
      case routeAccueil:
        return MaterialPageRoute(builder: (context)=> PageAccueil());
      case pageCompteur:
        return MaterialPageRoute(builder: (context)=> PageCompteur());
      case pageBoutique:
        return MaterialPageRoute(builder: (context)=> PageBoutique());
      case pageProfil:
        return MaterialPageRoute(
          builder: (context){
          if(settings.arguments is Map<String,dynamic>){
            final donneRecu = settings.arguments as Map<String,dynamic>;
            return PageProfil(userData:donneRecu);
          }else{
            return PageErreur(message:'Donnees utilisateur manquantes ou invalide.');
          }

          },
        );
        default:
        return MaterialPageRoute(
          builder: (context) => const PageAccueil());//Laisser le systheme gerer les routes inconnues

    }
    
  }

}