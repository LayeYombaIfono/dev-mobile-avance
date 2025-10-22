import 'package:flutter/cupertino.dart';

class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        'Votre magazine numérique, votre source d\'inspiration:\n Le monde numérique : Un moteur de transformation globale .\nLe numérique est aujourd’hui au cœur de toutes les transformations de notre société. En quelques années, il a bouleversé notre manière de communiquer, de travailler, d’apprendre et même de consommer. Internet, les smartphones, les réseaux sociaux et les applications en ligne ont rendu le monde plus connecté que jamais.',
        style: TextStyle(fontSize: 12),
        textAlign: TextAlign.justify,
      ),
    );
  }
}
