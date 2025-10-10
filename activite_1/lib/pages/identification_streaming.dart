import 'package:activite_1/pages/album_streaming.dart';
import 'package:flutter/material.dart';

/// ---------------------------------------------------------------------------
/// Classe : IdentificationStreaming
/// Type : StatelessWidget
///
/// Cette classe représente un **élément individuel** d’émission de streaming.
/// Chaque carte affiche :
/**
 *  - une image (imageStream)
 *  - le nom de l’émission (nomStream)
 *  - la chaîne radio correspondante (chaineRadio)
 *
 * Lorsque l’utilisateur appuie sur la carte, il est redirigé vers une
 * page de détails [AlbumStreaming] grâce à un `Navigator.push()`.
 *
 * L’image utilise un widget [Hero] pour permettre une transition
 * fluide (animation entre les deux pages).
 */

/// ---------------------------------------------------------------------------
class IdentificationStreaming extends StatelessWidget {
  /// Tag unique utilisé pour l’animation Hero.
  final String tagStream;

  /// Chemin de l’image (dans le dossier assets/images).
  final String imageStream;

  /// Nom de l’émission affichée.
  final String nomStream;

  /// Nom de la chaîne radio.
  final String chaineRadio;

  /// Constructeur avec paramètres requis.
  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // ---------------------------------------------------------------------
      // Détecte le clic de l’utilisateur sur la carte de streaming.
      // Lorsqu’on appuie, la navigation s’effectue vers la page AlbumStreaming
      // en lui passant les informations de cette émission.
      // ---------------------------------------------------------------------
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AlbumStreaming(
              tagStreaming: tagStream,
              imageStream: imageStream,
              nomString: nomStream,
              chaineRadio: chaineRadio,
            ),
          ),
        );
      },

      // ---------------------------------------------------------------------
      // Conteneur principal de la carte de streaming.
      // Il inclut une ombre légère et des coins arrondis.
      // ---------------------------------------------------------------------
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          boxShadow: const [BoxShadow(color: Colors.white, blurRadius: 2)],
        ),

        // ClipRRect permet d’arrondir les coins internes (image + texte)
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Column(
            children: [
              // -----------------------------------------------------------------
              // Widget Hero :
              // Crée une animation de transition fluide de l’image entre
              // cette page et la page AlbumStreaming.
              // -----------------------------------------------------------------
              Hero(
                tag: tagStream, // tag unique venant de PartieGrilleImage
                child: Image.asset(imageStream, fit: BoxFit.cover),
              ),

              // -----------------------------------------------------------------
              // Conteneur texte :
              // Affiche le nom de l’émission et la chaîne radio.
              // -----------------------------------------------------------------
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.white,
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // alignement à gauche
                  children: [
                    Text(
                      nomStream,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      chaineRadio,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
