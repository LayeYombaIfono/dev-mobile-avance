import 'package:activite_1/pages/partie_grille_image.dart';
import 'package:flutter/material.dart';

/// ---------------------------------------------------------------------------
/// Classe : MapremierePage
/// Type : StatefulWidget
///
/// Cette classe représente la **page d'accueil** de l'application.
/// Elle contient :
///   - Une barre d'application (AppBar)
///   - Une grille d'émissions de streaming (PartieGrilleImage)
///   - Une barre de navigation en bas de l'écran (BottomNavigationBar)
///
/// L’utilisateur peut visualiser la grille principale et naviguer entre
/// les différentes sections (Accueil, Recherche, Profil).
/// ---------------------------------------------------------------------------
class MapremierePage extends StatefulWidget {
  const MapremierePage({super.key});

  @override
  State<MapremierePage> createState() => _MapremierePageState();
}

/// ---------------------------------------------------------------------------
/// État associé à la page [MapremierePage].
/// Gère notamment la sélection de l’onglet actif dans la BottomNavigationBar.
/// ---------------------------------------------------------------------------
class _MapremierePageState extends State<MapremierePage> {
  int _selectedIndex = 0; // Index du bouton actuellement sélectionné

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre supérieure de l’application
      appBar: AppBar(
        title: const Text(
          "Vos émissions en streaming",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        leading: IconButton(
          onPressed: () {
            // TODO: Implémenter la fonction de recherche
          },
          icon: const Icon(Icons.search),
        ),
        backgroundColor: Colors.amber,
        actions: [
          IconButton(
            onPressed: () {
              // TODO: Implémenter le bouton de liste
            },
            icon: const Icon(Icons.list),
          ),
        ],
      ),

      // Corps de la page : contient la grille d’émissions
      body: Container(
        margin: const EdgeInsets.all(8),
        child: const PartieGrilleImage(),
      ),

      // Barre de navigation inférieure
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFFF8F8F8),
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.black54,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        currentIndex: _selectedIndex,
        onTap: (index) {
          // Met à jour la sélection de l’icône active
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, size: 30),
            label: "Accueil",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search, size: 30),
            label: "Rechercher",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 30),
            label: "Profil",
          ),
        ],
      ),
    );
  }
}
