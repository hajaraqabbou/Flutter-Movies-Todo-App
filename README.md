# MovieTask - Flutter App

*Plan your day. Enjoy your movies.*

## Présentation

MovieTask est une application réalisée dans le cadre du module Développement Mobile, combinant la gestion des tâches quotidiennes et la découverte de films via l'API TMDB.

## Technologies utilisées

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)
![TMDB](https://img.shields.io/badge/TMDB-API-01B4E4)

## Fonctionnalités

- Connexion et navigation entre les interfaces.
- Ajout, suppression et validation des tâches.
- Suivi dynamique de la progression.
- Consultation des films populaires via une API REST.
- Affichage en grille et en mode individuel.
- Pagination dynamique jusqu'à 500 pages.

## Structure du projet

    lib/
    ├── models/
    │   ├── movie.dart
    │   ├── task.dart
    │   └── user.dart
    ├── views/
    │   ├── home_page.dart
    │   ├── login_page.dart
    │   ├── movies_page.dart
    │   └── todo_page.dart
    └── main.dart
Cette organisation permet de séparer les modèles de données des interfaces utilisateur.

## Aperçu de l'application

### Page de connexion
<img width="792" height="756" alt="Capture d’écran 2026-12-09 151047" src="https://github.com/user-attachments/assets/6276419f-7fef-447f-917b-840614aa393d" />

### Page d'accueil
<img width="793" height="759" alt="Capture d’écran 2026-12-09 151234" src="https://github.com/user-attachments/assets/87141220-0067-4f9d-8506-14d2ff3b30db" />

### Menu de navigation
<img width="795" height="760" alt="Capture d’écran 2026-12-09 151219" src="https://github.com/user-attachments/assets/955262b8-6e5a-4727-b3ec-b6c1d919864a" />

### Gestion des tâches et progression
<img width="797" height="762" alt="Capture d’écran 2026-12-09 151943" src="https://github.com/user-attachments/assets/0ae6f10a-9a51-451c-89bc-be927dedb224" />

### Découverte des films
<img width="794" height="759" alt="Capture d’écran 2026-12-09 151349" src="https://github.com/user-attachments/assets/ceb4d87c-ad42-42a6-aaab-3bd296fb74e8" />

### Pagination dynamique
<img width="401" height="130" alt="Capture d’écran 2026-12-09 151450" src="https://github.com/user-attachments/assets/1fc15fad-aca6-41f7-84b9-d62ed12eed13" />

### Affichage individuel d'un film
<img width="793" height="762" alt="Capture d’écran 2026-12-09 151514" src="https://github.com/user-attachments/assets/fc92c9f0-68e9-4818-a1f7-56b0eaebbdc3" />

## Démonstration vidéo

Présentation de la navigation, de la gestion des tâches et de la découverte des films.

https://github.com/user-attachments/assets/3df1797e-b6cf-4c5e-8ebc-5667cc22f2a3

## Exécution

Après avoir cloné le projet :

    flutter pub get
    flutter run --dart-define=TMDB_API_KEY=VOTRE_CLE_API

Une clé API personnelle [TMDB](https://www.themoviedb.org/) est nécessaire pour afficher les films.

## Source des données

Les informations et les affiches des films sont fournies par [The Movie Database (TMDB)](https://www.themoviedb.org/).


---

**Année universitaire 2026/2027**
