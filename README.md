# Flutter Clean Architecture Template

A production-ready Flutter template featuring **Clean Architecture**, **BLoC/Cubit** state management, **Equatable** for value equality, and **Mason** for feature scaffolding.

[![License: MIT][license_badge]][license_link]

---

## Quick Start

### 1. Clone & Rename

```bash
git clone https://github.com/Abdullah-Zeb-0301/flutter-clean-architecture-template.git my_project
cd my_project
./rename_project.sh my_project_name
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Run

```bash
flutter run --flavor development
```

---

## Project Structure

```
lib/
├── bootstrap.dart              # App initialization
├── exports.dart                # Centralized imports
├── main.dart                   # App entry point
├── core/                       # Shared services & utilities
│   ├── api_service/
│   ├── app_preferences/
│   ├── di/                     # Dependency injection (GetIt)
│   ├── enums/
│   ├── locale/
│   ├── models/
│   └── notifications/
├── features/                   # Feature modules
│   ├── customer/               # Customer user type
│   └── business/               # Business user type
├── go_router/                  # Routing
├── constants/                  # App constants
├── config/                     # Configuration
└── utils/                      # Utility functions
```

---

## Flavors

The template supports 3 flavors:

```bash
# Development
flutter run --flavor development --target lib/main_development.dart

# Staging
flutter run --flavor staging --target lib/main_staging.dart

# Production
flutter run --flavor production --target lib/main_production.dart
```

---

## Feature Generation with Mason

Generate features using the included Mason brick:

```bash
# Setup (one-time)
dart pub global activate mason_cli
export PATH="$PATH":"$HOME/.pub-cache/bin"
mason init
```

Then add to `mason.yaml`:
```yaml
bricks:
  feature:
    git:
      url: https://github.com/syedarhams/clean-arch-brick.git
```

Install and generate:
```bash
mason get
mason make feature --feature_name user_profile --output-dir lib/features/customer
```

---

## Architecture

### Clean Architecture Layers

- **Presentation**: UI, Cubit, Views, Widgets
- **Domain**: Business logic, Repository interfaces, Entities
- **Data**: API calls, Local storage, Repository implementations

### State Management

Uses **BLoC/Cubit** with **Equatable** for value equality:

```dart
class UserState extends Equatable {
  const UserState({this.user, this.isLoading = false});

  final User? user;
  final bool isLoading;

  @override
  List<Object?> get props => [user, isLoading];
}
```

---

## Dependency Injection

Services are registered in `lib/core/di/injector.dart` using **GetIt**:

```dart
final injector = GetIt.instance;

Future<void> setupServiceLocator() async {
  injector.registerSingleton<ApiService>(ApiService());
}
```

---

## Testing

```bash
flutter test
```

Generate coverage report:
```bash
very_good test --coverage
```

---

## Localization

Add new strings to `lib/l10n/arb/app_en.arb` and generate:

```bash
flutter gen-l10n
```

Usage in code:
```dart
Text(context.l10n.appTitle)
```

---

## Key Dependencies

| Package | Purpose |
|---------|---------|
| `flutter_bloc` | State management |
| `equatable` | Value equality |
| `get_it` | Dependency injection |
| `dio` | HTTP client |
| `hive_flutter` | Local storage |
| `go_router` | Navigation |
| `firebase_core` | Firebase |
| `intl` | Localization |

---

## Configuration

Update API credentials in `lib/config/api_environment.dart`:

```dart
enum ApiEnvironment {
  production(
    baseUrl: 'https://your-api-url.com/',
    mapboxAPIKey: 'YOUR_KEY',
    // ...
  ),
  // ...
}
```

---

## License

[MIT License][license_link]

[license_badge]: https://img.shields.io/badge/license-MIT-blue.svg
[license_link]: https://opensource.org/licenses/MIT
