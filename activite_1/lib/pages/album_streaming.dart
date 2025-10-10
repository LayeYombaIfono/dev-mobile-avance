import 'package:flutter/material.dart';

/// ---------------------------------------------------------------------------
/// Classe : AlbumStreaming
/// Type : StatelessWidget
///
/// Cette classe représente la **page de détails d'une émission de streaming**.
/// Elle affiche :
///   - Une image avec une animation Hero
///   - Le nom de l’émission et la chaîne radio
///   - Une liste de diffusions récentes
///
/// L’objectif est de permettre une transition fluide depuis la grille principale
/// vers cette page de détails, tout en affichant des informations claires.
/// ---------------------------------------------------------------------------
class AlbumStreaming extends StatelessWidget {
  /// Tag unique utilisé pour l’animation Hero.
  final String tagStreaming;

  /// Chemin de l’image (dans assets/images).
  final String imageStream;

  /// Nom de l’émission de streaming.
  final String nomString;

  /// Nom de la chaîne radio correspondante.
  final String chaineRadio;

  /// Constructeur : reçoit les informations à afficher.
  const AlbumStreaming({
    super.key,
    required this.tagStreaming,
    required this.imageStream,
    required this.nomString,
    required this.chaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ---------------------------------------------------------------------
      // Barre supérieure (AppBar) : contient le titre et deux icônes.
      // ---------------------------------------------------------------------
      appBar: AppBar(
        title: Text(
          nomString,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.deepPurple,

        // Bouton retour vers la page précédente
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),

        // Icône d’action (ex. : partage)
        actions: [
          IconButton(
            onPressed: () {
              // TODO: ajouter une fonction de partage
            },
            icon: const Icon(Icons.share, color: Colors.white),
          ),
        ],
      ),

      // ---------------------------------------------------------------------
      // Corps de la page
      // ---------------------------------------------------------------------
      body: Column(
        children: [
          // ---------------------------------------------------------------
          // Image principale avec animation Hero
          // ---------------------------------------------------------------
          Hero(
            tag: tagStreaming,
            child: Image.asset(imageStream, fit: BoxFit.cover),
          ),

          // ---------------------------------------------------------------
          // Zone d’informations sur l’émission
          // ---------------------------------------------------------------
          Container(
            width: double.infinity,
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nomString,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                Text(
                  chaineRadio,
                  style: const TextStyle(fontSize: 14, color: Colors.white70),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Diffusions récentes',
                  style: TextStyle(fontSize: 10, color: Colors.white70),
                ),
              ],
            ),
          ),

          // ---------------------------------------------------------------
          // Liste des diffusions récentes (générées dynamiquement)
          // ---------------------------------------------------------------
          Expanded(
            child: ListView.builder(
              itemCount: 3, // Exemple : 3 diffusions
              itemBuilder: (_, index) {
                return Container(
                  margin: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: const [
                      BoxShadow(color: Colors.white, blurRadius: 2),
                    ],
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.volume_up,
                      color: Colors.deepPurple,
                    ),
                    title: Text('Diffusion ${index + 1}'),
                    subtitle: Text('Date: 2025-0${index + 1}-15'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
