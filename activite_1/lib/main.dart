import 'package:activite_1/pages/mapremiere_page.dart';
import 'package:flutter/material.dart';

/// ---------------------------------------------------------------------------
/// Fonction principale (point d'entrée de l'application)
///
/// La fonction `main()` est la première à s’exécuter.
/// Elle appelle `runApp()` pour lancer l’application Flutter
/// et afficher le widget racine [MyApp].
/// ---------------------------------------------------------------------------
void main() {
  runApp(const MyApp());
}

/// ---------------------------------------------------------------------------
/// Classe : MyApp
/// Type : StatelessWidget
///
/// Cette classe est le **widget racine** de l’application Flutter.
/// Elle configure :
///   - le thème général (`ThemeData`)
///   - le titre de l’application
///   - la page d’accueil (`MapremierePage`)
///
/// C’est le point central qui initialise l’interface et le style global.
/// ---------------------------------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Désactive le bandeau "Debug" en haut à droite
      debugShowCheckedModeBanner: false,

      // Titre global de l’application
      title: "Streaming app",

      // Thème général de l’application (couleurs, style de base)
      theme: ThemeData(
        primarySwatch: Colors.blue, // Couleur principale
        scaffoldBackgroundColor: const Color(0xFFF8F8F8), // Couleur du fond
      ),

      // Page d’accueil appelée au démarrage de l’app
      home: const MapremierePage(),
    );
  }
}
