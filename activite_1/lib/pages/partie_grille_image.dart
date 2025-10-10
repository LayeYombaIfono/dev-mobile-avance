import 'package:activite_1/pages/identification_streaming.dart';
import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

class PartieGrilleImage extends StatelessWidget {
  const PartieGrilleImage({super.key});

  @override
  Widget build(BuildContext context) {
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
        'nom': 'Nouvelle de la Guinée ',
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

    return ResponsiveGridList(
      desiredItemWidth: 170,
      minSpacing: 10,
      children: [
        for (var i = 0; i < radioList.length; i++)
          IdentificationStreaming(
            tagStream: '${radioList[i]['image']}_$i', // 🔹 tag unique
            imageStream: radioList[i]['image']!,
            nomStream: radioList[i]['nom']!,
            chaineRadio: radioList[i]['chaine']!,
          ),
      ],
    );
  }
}
