# Architecture App - Clean Architecture Flutter

Une application Flutter construite avec une architecture clean minimaliste, démontrant les meilleures pratiques de développement mobile.

## 🏗️ Architecture

Cette application suit les principes de **Clean Architecture** avec trois couches principales :

### Core
Fonctionnalités transversales et infrastructure
- Gestion d'erreurs (Exceptions, Failures)
- Client réseau (Dio + PrettyDioLogger)
- Stockage (Hive + FlutterSecureStorage)
- Use cases de base

### Shared
Éléments réutilisables à travers l'application
- Thème et couleurs (Material 3)
- Routing (GoRouter)
- Widgets communs
- Constantes
- Localisation (EasyLocalization)

### Features
Fonctionnalités métier organisées par module
- **Auth** : Authentification complète (Domain, Data, Presentation)
- **Home** : Écran d'accueil d'exemple

## 📦 Packages Utilisés

| Package | Version | Usage |
|---------|---------|-------|
| flutter_bloc | ^8.1.6 | Gestion d'état |
| dio | ^5.7.0 | Requêtes HTTP |
| go_router | ^14.6.2 | Navigation |
| easy_localization | ^3.0.7 | Internationalisation |
| pretty_dio_logger | ^1.4.0 | Logging réseau |
| hive | ^2.2.3 | Base de données locale |
| flutter_secure_storage | ^9.2.2 | Stockage sécurisé |
| get_it | ^8.0.2 | Injection de dépendances |
| dartz | ^0.10.1 | Programmation fonctionnelle |
| equatable | ^2.0.5 | Comparaison d'objets |

## 🚀 Démarrage Rapide

### Prérequis
- Flutter SDK ^3.9.2
- Dart ^3.9.2

### Installation

```bash
# Cloner le projet
git clone <votre-repo>

# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

## 📁 Structure du Projet

```
lib/
├── core/                    # Couche infrastructure
│   ├── error/              # Gestion d'erreurs
│   ├── network/            # Client API
│   ├── storage/            # Services de stockage
│   └── usecase/            # Use case de base
├── features/               # Fonctionnalités métier
│   └── auth/              # Module authentification
│       ├── data/          # Couche données
│       ├── domain/        # Couche métier
│       └── presentation/  # Couche UI
├── shared/                # Éléments partagés
│   ├── constants/
│   ├── router/
│   ├── theme/
│   └── widgets/
├── injection_container.dart  # Configuration DI
└── main.dart                # Point d'entrée
```

## 🎯 Principes Architecturaux

### Séparation des Responsabilités
- **Domain** : Logique métier pure (indépendante du framework)
- **Data** : Implémentation concrète (API, cache, BDD)
- **Presentation** : Interface utilisateur et gestion d'état

### Flux de Données
```
UI → BLoC → UseCase → Repository → DataSource → API/Cache
```

### Injection de Dépendances
Utilisation de GetIt pour l'IoC (Inversion of Control)

## 🌐 Localisation

L'application supporte plusieurs langues :
- 🇬🇧 Anglais (en)
- 🇫🇷 Français (fr)

Fichiers de traduction : `assets/translations/{locale}.json`

## 🧪 Tests

```bash
# Analyse statique
flutter analyze

# Build de vérification
flutter build apk --debug
```

## 🔧 Configuration

### API Base URL
Modifier dans `lib/shared/constants/app_constants.dart` :
```dart
static const String baseUrl = 'https://votre-api.com';
```

### Thème
Personnaliser dans `lib/shared/theme/` :
- `app_colors.dart` - Palette de couleurs
- `app_theme.dart` - Configuration thème clair/sombre

## 📚 Documentation

Pour une documentation détaillée de l'implémentation, consultez :
- [Plan d'implémentation](/.gemini/antigravity/brain/implementation_plan.md)
- [Walkthrough](/.gemini/antigravity/brain/walkthrough.md)

## 🤝 Contribuer

1. Créer une nouvelle feature sous `lib/features/`
2. Suivre la structure Domain → Data → Presentation
3. Enregistrer les dépendances dans `injection_container.dart`
4. Ajouter les routes dans `app_router.dart`

## 📝 License

Ce projet est un template d'architecture. Libre d'utilisation.

---

**Note** : Ceci est un projet template démontrant une architecture clean. Adaptez-le selon vos besoins spécifiques.
