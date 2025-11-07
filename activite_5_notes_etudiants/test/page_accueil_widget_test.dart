import 'package:activite_5_notes_etudiants/pages/detail_page.dart';
import 'package:activite_5_notes_etudiants/pages/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('PageAccueil affiche la liste des étudiants et le bouton', (
    WidgetTester tester,
  ) async {
    // Monte le widget complet avec MaterialApp pour les routes
    await tester.pumpWidget(
      MaterialApp(
        home: PageAccueil(),
        routes: {'/details': (context) => DetailPage()},
      ),
    );
    // Vérifie le titre/text d'intro
    expect(
      find.text('Liste des étudiants et de leurs moyennes :'),
      findsOneWidget,
    );

    // Vérifie qu'il y a 5 ListTile (un par étudiant)
    expect(find.byType(ListTile), findsNWidgets(5));

    // Trouve et appuie sur le bouton de calcul de moyenne
    expect(find.text('Calculer la moyenne de la classe'), findsOneWidget);
    await tester.tap(find.text('Calculer la moyenne de la classe'));
    await tester.pumpAndSettle();

    // Vérifie l'apparition de la boîte de dialogue contenant la moyenne
    expect(find.textContaining('La moyenne des étudiants est'), findsOneWidget);

    // Vérifie qu'une valeur approchée (14.35) est affichée dans le dialog
    expect(find.textContaining('14.35'), findsOneWidget);

    // Ferme le dialog
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.textContaining('La moyenne des étudiants est'), findsNothing);
  });

  testWidgets('Navigation vers la page de détails fonctionne', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: PageAccueil(),
        routes: {'/details': (context) => DetailPage()},
      ),
    );
    // Tap sur le premier ListTile pour naviguer
    final firstTile = find.byType(ListTile).first;
    await tester.tap(firstTile);
    await tester.pumpAndSettle();

    // Vérifie que la DetailPage affiche le nom et la moyenne
    expect(find.textContaining('Nom de l\'étudiant'), findsOneWidget);
    expect(find.textContaining('Moyenne'), findsOneWidget);
  });
}
