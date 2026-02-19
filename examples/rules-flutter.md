# Project Rules — Flutter / BLoC Example

> Example rules.md for a Flutter app using Clean Architecture, BLoC state management, and GetIt DI.

## Project Overview

Multi-flavor AI wisdom companion Flutter app. 6 separate apps deployed from a single codebase, each representing a different spiritual tradition (Stoicism, Zen, Sufism, Taoism, Yoga, Earth Traditions).

## Agent Rules File

```
path: CLAUDE.md
```

## Architecture

Clean Architecture with feature-based organization. Three layers per feature:

1. **Presentation** — BLoC (events + states), Screens, Widgets
2. **Domain** — Entities (Freezed models), Repository interfaces, Use Cases
3. **Data** — Repository implementations, Data Sources (Firestore, Hive), DTOs

Data flow: User action -> BLoC Event -> BLoC calls Repository -> Repository calls DataSource -> DataSource hits Firebase/API -> Result flows back: Repository -> BLoC -> State -> UI rebuilds.

## Project Layout

```
lib/
├── main_{flavor}.dart              # 6 entry points
├── app/
│   ├── app.dart                    # Root MaterialApp
│   ├── routes.dart                 # Route constants + RouteGenerator
│   └── di/injection.dart           # GetIt DI setup
├── core/
│   ├── config/
│   │   ├── flavor_config.dart      # Abstract FlavorConfig interface
│   │   └── flavors/                # 6 concrete config implementations
│   ├── design_system/
│   │   ├── tokens/                 # Spacing, colors, shadows, radii, durations
│   │   └── components/             # Reusable design system components
│   └── theme/app_theme.dart        # Light/dark themes from FlavorConfig
├── features/
│   └── {feature}/
│       ├── data/                   # DataSources, Models, Repository impls
│       ├── domain/                 # Entities, Repository interfaces
│       └── presentation/
│           ├── blocs/              # {feature}_bloc.dart, _event.dart, _state.dart
│           ├── screens/            # Full-page screens
│           └── widgets/            # Feature-specific widgets
└── shared/
    ├── services/                   # Cross-feature services
    └── widgets/                    # Reusable widgets (2+ features)

test/                               # Mirrors feature structure
docs/
  specs/                            # Spec files
  IMPLEMENTATION_PLAN.md            # Progress tracker
  ARCHITECTURE_STANDARDS.md         # BLoC patterns, DI conventions
  WIDGET_REGISTRY.md                # Shared widget registry
assets/
  translations/features/            # Per-feature translation files (edit these)
  translations/en.json              # GENERATED — merged, do not edit
```

## State Management

BLoC pattern with `flutter_bloc`.

- Events are a sealed class in `{feature}_event.dart`
- States are a sealed class in `{feature}_state.dart`
- BLoC class in `{feature}_bloc.dart`
- Event naming: past-tense for completed actions, present-tense for requests
- All states carry enough data to render their corresponding UI
- Error states carry a user-facing message string
- BLoC is provided via `BlocProvider` at the route level

## Dependency Injection

GetIt with manual registration in `lib/app/di/injection.dart`.

Registration order: external deps -> data sources -> repositories -> services -> BLoCs.

```dart
getIt.registerFactory(() => FeatureBloc(repository: getIt()));
```

## Naming Conventions

- Files: `snake_case.dart`
- Classes: `PascalCase`
- Use "Flavor" (not "Religion"), "Wisdom" (not "Prayer")
- Feature folders: `snake_case`
- BLoC files: `{feature}_bloc.dart`, `{feature}_event.dart`, `{feature}_state.dart`

## Key Frameworks & Libraries

- State: `flutter_bloc`
- DI: `get_it`
- Models: `freezed` + `json_serializable`
- Backend: Firebase (Auth, Firestore, Functions, Analytics, Crashlytics)
- Local storage: Hive CE, SharedPreferences, flutter_secure_storage
- HTTP: Dio
- Localization: `easy_localization` with JSON
- Monetization: RevenueCat (`purchases_flutter`)
- Fonts: `google_fonts`

## Commands

### Install Dependencies
```bash
flutter pub get
```

### Run Tests
```bash
flutter test
flutter test test/path/to/test_file.dart
flutter test --coverage
```

### Build
```bash
flutter build apk --release --flavor stoicDaily -t lib/main_stoic_daily.dart
flutter build ipa --release --flavor stoicDaily -t lib/main_stoic_daily.dart
```

### Run / Dev Server
```bash
flutter run --flavor stoicDaily -t lib/main_stoic_daily.dart
```

### Lint / Analyze
```bash
flutter analyze
```

### Code Generation
```bash
dart run build_runner build --delete-conflicting-outputs
```

### Other Commands
```bash
dart format .
dart run scripts/merge_translations.dart
```

## Architecture Documentation

```
docs:
  - docs/ARCHITECTURE_STANDARDS.md
```

## Component / Widget Registry

```
registry: docs/WIDGET_REGISTRY.md
```

## Localization

- Package: `easy_localization`
- Source files: `assets/translations/features/{feature}/{locale}.json` (edit these)
- Generated files: `assets/translations/{locale}.json` (NEVER edit directly)
- Merge command: `dart run scripts/merge_translations.dart`
- Key format: `feature_name.key_name`
- Supported locales: en, es

## File Paths

```
specs_dir: docs/specs/
implementation_plan: docs/IMPLEMENTATION_PLAN.md
spec_registry: ralph/SPEC_REGISTRY.md
```

## Additional Rules

- Never use `git add -A` or `git add .` — always stage specific files
- Feature-specific widgets go in `features/{feature}/presentation/widgets/`, not `shared/widgets/`
- Stage both feature JSON files AND generated merged JSON files when adding translations
- Use `context.flavorTheme` for accessing FlavorThemeData theme extension
- Platform: Android (minSdk 23, targetSdk 35) + iOS
- Runtime: Dart 3.10.4 / Flutter 3.38.5 (stable)
