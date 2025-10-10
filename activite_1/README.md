# Application Flutter – Émissions de Streaming

# Description
    Ce projet Flutter intitulé « Application d'émissions de streaming » a 
    pour objectif de développer une application mobile complète permettant d’afficher 
    une liste d’émissions de streaming sous forme de grille réactive, avec animations
    Hero et navigation entre les pages.

# Structure du projet
    lib/
    ┣ main.dart
    ┣ pages/
    ┃ ┣ mapremiere_page.dart
    ┃ ┣ partie_grille_image.dart
    ┃ ┣ identification_streaming.dart
    ┃ ┗ album_streaming.dart
    assets/
    ┗ images/
    pubspec.yaml

# Configuration requise
    Prérequis techniques
    Flutter SDK ≥ 3.0.0
    Dart ≥ 3.0
    Un émulateur Android / iOS ou un appareil réel

# Dépendances utilisées
    dependencies:
    flutter:
    cupertino_icons: ^1.0.8
    responsive_grid: ^2.4.4

# Installation et exécution
    1 - Cloner ou extraire le projet
        git clone https://github.com/LayeYombaIfono/dev-mobile-avance
        cd activite_1

    2 - Installer les dépendances
        flutter pub get
    
    3 - Lancer l’application
        flutter run

# Architecture des classes
    1 - main.dart → Classe MyApp
        Type : StatelessWidget
        Rôle : Point d’entrée du projet.
        Configure le thème global, le titre et la page 
        d’accueil (MapremierePage).

    2 - mapremiere_page.dart → Classe MapremierePage
        Type : StatefulWidget
        Rôle : Page d’accueil principale.
        Contient :
            Une AppBar avec titre et icônes
            Le corps (PartieGrilleImage)
            Une BottomNavigationBar (Accueil, Recherche, Profil)
        Permet à l’utilisateur de parcourir la grille d’émissions.

    3 - partie_grille_image.dart → Classe PartieGrilleImage
        Type : StatelessWidget
        Rôle : Afficher les émissions sous forme de grille responsive.
        Utilise le package responsive_grid pour s’adapter à la taille de l’écran.
        Chaque élément de la grille est un IdentificationStreaming.
    
    4. identification_streaming.dart → Classe IdentificationStreaming
        Type : StatelessWidget
        Rôle : Représente une carte individuelle d’émission de streaming.
        Contient :
        Une image (Hero)
        Le nom de l’émission
        Le nom de la chaîne radio
        Lorsqu’on appuie sur une carte, l’application ouvre la page AlbumStreaming.
    
    5. album_streaming.dart → Classe AlbumStreaming
        Type : StatelessWidget
        Rôle : Page de détails d’une émission.
        Affiche :
            L’image avec animation Hero
            Les informations de l’émission
            Une liste dynamique de diffusions récentes (ListView.builder)
        Illustration concrète de la navigation et des animations Hero.

# Auteurs et informations
    Développeur : Laye Yomba IFONO
    Formation : Développement mobile – Niveau approfondi (Programme D-Clic / Francophonie)
    Année : 2025
    Activité : Numéro 1 – Application d’émissions de streaming