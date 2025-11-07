import 'package:activite_5_notes_etudiants/pages/detail_page.dart';
import 'package:activite_5_notes_etudiants/pages/page_accueil.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion des notes des etudiants',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: PageAccueil(),
      routes: {'/details': (context) => DetailPage()},
    );
  }
}
