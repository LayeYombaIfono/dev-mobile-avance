# hamila_sante

Application de suivi de grossesse.

## HAMILA SANTÉ – Guide d’installation et d’utilisation

# 1. Prérequis

    Flutter SDK : Version ≥ 3.0.0 et < 4.0.0 → https://docs.flutter.dev/get-started/install
    Dart SDK : Inclus avec Flutter
    Android Studio ou VS Code avec extensions Flutter/Dart
    Firebase CLI (si vous utilisez Firebase)
    Un émulateur Android/iOS ou un appareil physique

# 2. Installation du projet

    Cloner le dépôt :
    git clone <URL_DU_PROJET>
    cd hamila_sante

# Installer les dépendances :

    flutter pub get

## Configurer Firebase :

    Créez un projet Firebase.
    Ajoutez les fichiers google-services.json (Android) et GoogleService-Info.plist (iOS).
    Activez Authentication, Firestore, Storage, Messaging.

## Activer la génération des localisations :

    flutter gen-l10n

### Structure des dépendances

    UI & Design : google_fonts, flutter_svg, animations, lottie
    State Management : flutter_riverpod, provider
    Firebase : firebase_core, firebase_auth, cloud_firestore, firebase_storage, firebase_messaging
    Base locale : sqflite, path
    Navigation : go_router
    Internationalisation : flutter_localizations, intl
    Calendrier : table_calendar
    Formulaires : form_validator
    Autres : uuid, shared_preferences

## Lancer l’application

    Mode debug :
    flutter run

## Mode release

    flutter build apk   # Pour Android
    flutter build ios   # Pour iOS

## Utilisation

    Connexion / Inscription via Firebase Auth
    Suivi de grossesse : Stockage des données dans Firestore + mode offline avec sqflite
    Notifications push : Configurer Firebase Cloud Messaging
    Multilingue : Basé sur intl et flutter_localizations
    UI personnalisée : Fonts Inter & RobotoMono, animations Lottie
