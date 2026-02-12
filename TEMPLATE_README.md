# Muebly - Flutter Clean Architecture Template

A production-ready Flutter project template featuring **Clean Architecture**, **BLoC/Cubit** state management, **Equatable** for value equality, and the **Mason brick** for feature scaffolding.

---

## Quick Start

### 1. Clone the Template

```bash
git clone https://github.com/syedarhams/muebly.git my_project_name
cd my_project_name
```

### 2. Rename Project

Run the rename script to replace all `muebly` references with your project name:

```bash
./rename_project.sh my_project_name
```

This updates:
- Project directory
- `pubspec.yaml`
- iOS and Android native projects
- All Dart imports
- Test files

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the App

```bash
flutter run
```

---

## Project Structure

```
lib/
├── bootstrap.dart              # App initialization
├── exports.dart                # Centralized imports
├── main.dart                   # App entry point
├── core/                       # Shared services and utilities
│   ├── api_service/           # HTTP client (Dio)
│   ├── app_preferences/       # Local storage (Hive)
│   ├── di/                    # Dependency injection (GetIt)
│   ├── enums/
│   ├── locale/                # Localization (Cubit)
│   ├── models/                # API response models
│   └── notifications/         # Firebase & local notifications
├── features/                   # Feature modules by user type
│   ├── customer/
│   │   └── customer_onboarding/
│   │       ├── data/
│   │       │   └── repositories/
│   │       ├── domain/
│   │       │   └── repositories/
│   │       └── presentation/
│   │           ├── cubit/
│   │           ├── views/
│   │           └── widgets/
│   └── business/              # Future business user features
├── go_router/                 # Routing configuration
└── constants/                 # App-wide constants (colors, text styles)
```

---

## Feature Generation with Mason

Generate a new feature with the included Mason brick:

### Setup (one-time)

```bash
dart pub global activate mason_cli
export PATH="$PATH":"$HOME/.pub-cache/bin"  # Add to ~/.zshrc or ~/.bashrc
mason init
```

Then add to `mason.yaml`:
```yaml
bricks:
  feature:
    git:
      url: https://github.com/syedarhams/clean-arch-brick.git
```

Install:
```bash
mason get
```

### Generate a Feature

**Interactive mode:**
```bash
mason make feature --output-dir lib/features/customer
```

**Inline mode:**
```bash
mason make feature --feature_name user_profile --output-dir lib/features/customer
```

This generates:
```
user_profile/
├── data/repositories/
│   └── user_profile_repository_impl.dart
├── domain/repositories/
│   └── user_profile_repository.dart
└── presentation/
    ├── cubit/
    │   ├── cubit.dart
    │   └── state.dart
    ├── views/
    └── widgets/
```

---

## Architecture Layers

### Domain Layer (`domain/`)
- **Repositories (abstract)**: Define contracts for data operations
- **Entities**: Business logic data models
- **Use Cases**: Business logic orchestration (optional)

### Data Layer (`data/`)
- **Repositories (impl)**: Implement domain repositories
- **Data Sources**: API calls, local database queries
- **Models**: Maps API responses to entities

### Presentation Layer (`presentation/`)
- **Cubit**: State management logic
- **State**: Equatable state classes
- **Views**: Full-screen widgets
- **Widgets**: Reusable UI components

---

## Key Technologies

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_bloc` | ^9.1.1 | BLoC/Cubit state management |
| `equatable` | ^2.0.7 | Value equality without `==` override |
| `get_it` | ^8.0.3 | Service locator / Dependency injection |
| `dio` | ^5.8.0 | HTTP client |
| `hive_flutter` | ^1.1.0 | Local key-value storage |
| `go_router` | ^16.0.0 | Navigation and routing |
| `firebase_core` | ^3.15.0 | Firebase initialization |
| `intl` | ^0.20.2 | Localization (i18n) |

---

## Dependency Injection

Services are registered in `/lib/core/di/injector.dart`:

```dart
import 'package:get_it/get_it.dart';

final injector = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Register API service
  injector.registerSingleton<ApiService>(ApiService());

  // Register repositories
  injector.registerSingleton<UserRepository>(
    UserRepositoryImpl(apiService: injector()),
  );
}
```

**Usage in Cubits:**
```dart
class UserProfileCubit extends Cubit<UserProfileState> {
  UserProfileCubit({required this.repository})
    : super(const UserProfileState());

  final UserRepository repository;
}
```

---

## State Management Pattern

### Cubit (Simple State)

```dart
// state.dart
class UserProfileState extends Equatable {
  const UserProfileState({
    this.isLoading = false,
    this.user,
    this.error,
  });

  final bool isLoading;
  final User? user;
  final String? error;

  UserProfileState copyWith({
    bool? isLoading,
    User? user,
    String? error,
  }) {
    return UserProfileState(
      isLoading: isLoading ?? this.isLoading,
      user: user ?? this.user,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [isLoading, user, error];
}
```

```dart
// cubit.dart
class UserProfileCubit extends Cubit<UserProfileState> {
  UserProfileCubit({required this.repository})
    : super(const UserProfileState());

  final UserRepository repository;

  Future<void> fetchUserProfile(String userId) async {
    emit(state.copyWith(isLoading: true));
    try {
      final user = await repository.getUser(userId);
      emit(state.copyWith(user: user, isLoading: false));
    } catch (e) {
      emit(state.copyWith(error: e.toString(), isLoading: false));
    }
  }
}
```

### Usage in Widget

```dart
class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserProfileCubit, UserProfileState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.error != null) {
          return Center(child: Text('Error: ${state.error}'));
        }

        return Column(
          children: [
            Text(state.user?.name ?? 'User'),
            Text(state.user?.email ?? ''),
          ],
        );
      },
    );
  }
}
```

---

## Localization

Strings are managed with the `intl` package. Update `lib/l10n/app_en.arb`:

```json
{
  "appTitle": "Muebly",
  "welcomeMessage": "Welcome to {name}!",
  "@welcomeMessage": {
    "description": "Welcome message with placeholder",
    "placeholders": {
      "name": {
        "type": "String"
      }
    }
  }
}
```

Generate translations:
```bash
flutter pub run intl_utils:generate
```

Usage in code:
```dart
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

Text(AppLocalizations.of(context)!.appTitle)
```

---

## Firebase Setup

### Android

Update `android/app/build.gradle`:
```gradle
dependencies {
  implementation platform('com.google.firebase:firebase-bom:32.3.1')
  implementation 'com.google.firebase:firebase-core'
  implementation 'com.google.firebase:firebase-messaging'
}
```

### iOS

Update `ios/Podfile`:
```ruby
pod 'Firebase/Core'
pod 'Firebase/Messaging'
```

Initialize in `bootstrap.dart`:
```dart
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

---

## Testing

Run unit and widget tests:

```bash
flutter test
```

---

## Building for Release

### Android

```bash
flutter build apk --release
# or for App Bundle
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

---

## Troubleshooting

### Mason brick not found
```bash
export PATH="$PATH":"$HOME/.pub-cache/bin"
mason get
```

### Package name not updated everywhere
Run the rename script again:
```bash
./rename_project.sh my_new_name
```

### Build cache issues
```bash
flutter clean
flutter pub get
flutter run
```

---

## Contributing

When adding new features:
1. Use the Mason brick to generate the feature structure
2. Implement domain layer first (repositories, entities)
3. Implement data layer (repository impl, data sources)
4. Implement presentation layer (cubit, state, UI)
5. Add tests

---

## License

This template is open source and available under the MIT License.

---

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [BLoC Library](https://bloclibrary.dev/)
- [Clean Architecture Guide](https://resocoder.com/flutter-clean-architecture)
- [Mason Documentation](https://docs.brickhub.dev/)
