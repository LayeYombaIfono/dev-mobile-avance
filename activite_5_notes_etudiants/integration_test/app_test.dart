import 'package:activite_5_notes_etudiants/pages/detail_page.dart';
import 'package:activite_5_notes_etudiants/pages/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Flow intégration: calcul moyenne et navigation détails', (
    WidgetTester tester,
  ) async {
    // Monte l'application complète
    await tester.pumpWidget(
      MaterialApp(
        home: PageAccueil(),
        routes: {'/details': (context) => DetailPage()},
      ),
    );

    // 1) Calcul de la moyenne et vérification du dialogue
    expect(find.text('Calculer la moyenne de la classe'), findsOneWidget);
    await tester.tap(find.text('Calculer la moyenne de la classe'));
    await tester.pumpAndSettle();
    expect(find.textContaining('La moyenne des étudiants est'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    // 2) Navigation vers la page de détails via le premier item
    await tester.tap(find.byType(ListTile).first);
    await tester.pumpAndSettle();

    expect(find.textContaining("Détails de l'étudiant"), findsOneWidget);
    expect(find.textContaining("Nom de l'étudiant"), findsOneWidget);
    expect(find.textContaining('Moyenne'), findsOneWidget);
  });
}
