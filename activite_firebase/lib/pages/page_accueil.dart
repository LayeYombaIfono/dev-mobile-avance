import 'package:activite_firebase/pages/redacteur_info_page.dart';
import 'package:activite_firebase/widgets/partie_icone.dart';
import 'package:activite_firebase/widgets/partie_rubrique.dart';
import 'package:activite_firebase/widgets/partie_texte.dart';
import 'package:activite_firebase/widgets/partie_titre.dart';
import 'package:flutter/material.dart';

import 'ajout_redacteur_page.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'Magazine Infos',
          style: TextStyle(color: Colors.pink, fontSize: 16),
          textAlign: TextAlign.center,
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            SizedBox(
              height: 60,
              child: const DrawerHeader(
                child: Text(
                  'Menu de Navigation',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            ListTile(
              title: const Text('Ajouter un Rédacteur'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AjoutRedacteurPage()),
                );
              },
            ),
            ListTile(
              title: const Text('Informations des Rédacteurs'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RedacteurInfoPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          const Center(child: PartieTitre()),
          PartieTexte(),
          PartieIcone(),
          PartieRubrique(),
        ],
      ),
    );
  }
}
