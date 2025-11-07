import 'package:activite_5_notes_etudiants/model/etudiant.dart';
import 'package:activite_5_notes_etudiants/pages/page_accueil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'calculateMoyenne retourne la moyenne correcte pour la liste fournie',
    () {
      // utilise l'instance de PageAccueil et sa liste d'exemple
      final pageAccueil = PageAccueil();
      final etudiants = pageAccueil.etudiants;
      final moyenne = pageAccueil.calculateMoyenne(etudiants);
      // calcul manuel: (17.25+16.5+11.75+12.75+13.5) = 71.75 / 5 = 14.35
      expect(moyenne, closeTo(14.35, 0.0001));
    },
  );
  test('calculateMoyenne gere une seule valeur', () {
    final page = PageAccueil();
    final single = [Etudiant(nom: 'X', moyenne: 10.0)];
    final moyenne = page.calculateMoyenne(single);
    expect(moyenne, 10.0);
  });
}
