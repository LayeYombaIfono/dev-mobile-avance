import 'package:activite_1/pages/identification_streaming.dart';
import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

/// ---------------------------------------------------------------------------
/// Classe : PartieGrilleImage
/// Type : StatelessWidget
///
/// Cette classe représente la **grille principale** d’émissions de streaming
/// affichée sur la page d’accueil.
///
/// Elle utilise le package `responsive_grid` pour afficher automatiquement
/// les éléments sous forme de grille responsive (qui s’adapte à la taille
/// de l’écran, du téléphone ou de la tablette).
///
/// Chaque élément de la grille correspond à un widget [IdentificationStreaming],
/// qui contient l’image, le nom et la chaîne radio d’une émission.
/// ---------------------------------------------------------------------------
class PartieGrilleImage extends StatelessWidget {
  const PartieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
    // -----------------------------------------------------------------------
    // Définition de la liste des émissions à afficher.
    // Chaque élément contient :
    //  - image : le chemin de l’image (dans le dossier assets/images)
    //  - nom : le titre ou le nom de l’émission
    //  - chaine : le nom de la radio correspondante
    // -----------------------------------------------------------------------
    final radioList = [
      {
        'image': 'assets/images/image4.jpg',
        'nom': 'Africatone',
        'chaine': 'Radio 1',
      },
      {
        'image': 'assets/images/image1.jpg',
        'nom': 'Nouvelle Afrique',
        'chaine': 'Radio 2',
      },
      {
        'image': 'assets/images/image5.jpg',
        'nom': 'Nouvelle de la Guinée',
        'chaine': 'Radio 3',
      },
      {
        'image': 'assets/images/image3.jpg',
        'nom': 'Radio de la nature',
        'chaine': 'Radio 4',
      },
      {
        'image': 'assets/images/image2.jpg',
        'nom': 'Nature de la nature',
        'chaine': 'Radio 5',
      },
      {
        'image': 'assets/images/image1.jpg',
        'nom': 'Bateaux de la mer',
        'chaine': 'Radio 6',
      },
    ];

    // -----------------------------------------------------------------------
    // ResponsiveGridList :
    // Ce widget permet d’afficher les éléments de manière responsive.
    //
    // - desiredItemWidth : largeur souhaitée pour chaque carte
    // - minSpacing : espacement minimal entre les cartes
    // - children : la liste des widgets à afficher (ici les IdentificationStreaming)
    //
    // Chaque IdentificationStreaming reçoit :
    //  - un tagStream (unique pour éviter les conflits de Hero)
    //  - le chemin de l’image
    //  - le nom de l’émission
    //  - la chaîne radio
    // -----------------------------------------------------------------------
    return ResponsiveGridList(
      desiredItemWidth: 170, // largeur des cartes
      minSpacing: 10, // espacement entre les éléments
      children: [
        for (var i = 0; i < radioList.length; i++)
          IdentificationStreaming(
            tagStream: '${radioList[i]['image']}_$i', // tag unique pour Hero
            imageStream: radioList[i]['image']!,
            nomStream: radioList[i]['nom']!,
            chaineRadio: radioList[i]['chaine']!,
          ),
      ],
    );
  }
}
