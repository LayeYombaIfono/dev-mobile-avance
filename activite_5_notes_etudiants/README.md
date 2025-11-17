# https://github.com/LayeYombaIfono/dev-mobile-avance/tree/feacture/activite-5-debogage-et-test
# activite_5_notes_etudiants

### Rapport de Débogage et de Test — Activité n°5

## Erreur 1 — Mauvais placement des propriétés dans Padding

    Le Padding contenait directement des propriétés de mise en page
    (mainAxisAlignment, crossAxisAlignment, etc.), ce qui provoquait 
    une erreur à l’exécution.

# Solution

    Encapsuler le contenu dans un Column :
    body: Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [...],
    ),
    ),

## Erreur 2 — Mauvaise apostrophe dans le texte du bouton

    Le texte du bouton contenait une apostrophe typographique (’)
    au lieu d’une apostrophe simple ('), provoquant une erreur de syntaxe.

# Solution

    child: const Text('Calculer la moyenne de la classe'),

## Erreur 3 — Calcul de moyenne incorrect

    Dans la fonction calculateMoyenne, la variable total 
    était redéfinie à chaque itération et le cast as int
    provoquait une erreur de type.

# Solution

    double calculateMoyenne(List<Etudiant> etudiants) {
    double total = 0.0;
    for (var etudiant in etudiants) {
    total += etudiant.moyenne;
    }
    return total / etudiants.length;
    }

## Erreur 4 — Organisation du build

    Des incohérences mineures dans la structure du widget
    (par exemple, oubli du const dans certains widgets statiques).

# Solution

    Ajouter le mot-clé const aux widgets statiques.
    title: const Text('Liste des étudiants'),
    const SizedBox(height: 16.0),

## Utilisation des outils de débogage Flutter

# Hot Reload

    Recharge rapide après modification du code
    (Pour tester rapidement les corrections)

# Breakpoints

    Pause à une ligne spécifique
    (Mis sur calculateMoyenne() pour inspecter les valeurs)

# Widget Inspector

    Vérifie la structure du layout
    Vérifié la hiérarchie du Scaffold et du ListView
