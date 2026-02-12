# Flutter Clean Architecture Template

A production-ready Flutter template with **Clean Architecture**, **BLoC/Cubit** state management, **Equatable** for value equality, and **Mason** for rapid feature scaffolding.

Perfect starting point for scalable Flutter applications.

---

## ✨ Features

- ✓ Clean Architecture (Domain, Data, Presentation)
- ✓ BLoC/Cubit State Management
- ✓ Dependency Injection (GetIt)
- ✓ Type-safe Routing (GoRouter)
- ✓ Localization (intl)
- ✓ Multi-flavor Support (dev/staging/prod)
- ✓ Mason Brick for Feature Generation
- ✓ Local Storage (Hive)
- ✓ HTTP Client (Dio)

---

## Quick Start

### 1. Clone & Setup

```bash
git clone https://github.com/Abdullah-Zeb-0301/flutter-clean-architecture-template.git my_app
cd my_app
./rename_project.sh my_app
```

### 2. Install & Run

```bash
flutter pub get
flutter run --flavor development
```

---

## Project Structure

```
lib/
├── bootstrap.dart           # App initialization & DI setup
├── exports.dart             # Centralized imports
├── main.dart                # Entry point
├── core/                    # Shared services
│   ├── api_service/        # Dio HTTP client
│   ├── app_preferences/    # Hive local storage
│   ├── di/                 # GetIt dependency injection
│   ├── models/             # API response models
│   ├── locale/             # Localization cubit
│   └── notifications/      # Firebase & local notifications
├── features/                # Feature modules
│   ├── customer/           # Customer user type
│   └── business/           # Business user type
├── go_router/              # GoRouter configuration
├── constants/              # Colors, text styles, assets
├── config/                 # API environments, flavors
└── utils/                  # Utilities & extensions
```

---

## Creating Features

Use the included Mason brick to scaffold features:

```bash
# One-time setup
dart pub global activate mason_cli
export PATH="$PATH":"$HOME/.pub-cache/bin"
mason init
```

Add to `mason.yaml`:
```yaml
bricks:
  feature:
    git:
      url: https://github.com/syedarhams/clean-arch-brick.git
```

Generate a feature:
```bash
mason get
mason make feature --feature_name user_profile --output-dir lib/features/customer
```

This creates:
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

## Architecture

### Three-Layer Clean Architecture

**Domain Layer** (Business Logic)
- Abstract repositories
- Entities
- Use cases (optional)

**Data Layer** (Implementation)
- Repository implementations
- API data sources
- Local storage

**Presentation Layer** (UI)
- Cubit for state management
- Equatable state classes
- Widgets & screens

### Example Flow

```
Widget
  ↓
BlocBuilder<MyCubit, MyState>
  ↓
MyCubit.someMethod()
  ↓
repository.getData()
  ↓
API call or local storage
  ↓
emit(state.copyWith(...))
  ↓
Widget rebuilds
```

---

## State Management

Use Cubit with Equatable:

```dart
// state.dart
class UserState extends Equatable {
  const UserState({
    this.user,
    this.isLoading = false,
    this.error,
  });

  final User? user;
  final bool isLoading;
  final String? error;

  UserState copyWith({User? user, bool? isLoading, String? error}) {
    return UserState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [user, isLoading, error];
}
```

```dart
// cubit.dart
class UserCubit extends Cubit<UserState> {
  UserCubit({required this.repository})
    : super(const UserState());

  final UserRepository repository;

  Future<void> fetchUser(String id) async {
    emit(state.copyWith(isLoading: true));
    try {
      final user = await repository.getUser(id);
      emit(state.copyWith(user: user, isLoading: false));
    } catch (e) {
      emit(state.copyWith(error: e.toString(), isLoading: false));
    }
  }
}
```

```dart
// screen.dart
class UserScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCubit, UserState>(
      builder: (context, state) {
        if (state.isLoading) return CircularProgressIndicator();
        if (state.error != null) return Text('Error: ${state.error}');
        return Text(state.user?.name ?? '');
      },
    );
  }
}
```

---

## Flavors

Three build flavors supported:

```bash
# Development
flutter run --flavor development --target lib/main_development.dart

# Staging
flutter run --flavor staging --target lib/main_staging.dart

# Production
flutter run --flavor production --target lib/main_production.dart
```

Update API URLs in `lib/config/api_environment.dart`.

---

## Localization

Add strings to `lib/l10n/arb/app_en.arb`:

```json
{
  "@@locale": "en",
  "appTitle": "My App",
  "helloWorld": "Hello World"
}
```

Generate:
```bash
flutter gen-l10n
```

Use in code:
```dart
Text(context.l10n.appTitle)
```

---

## Dependency Injection

Services are registered in `lib/core/di/injector.dart`:

```dart
final injector = GetIt.instance;

Future<void> setupServiceLocator() async {
  injector.registerSingleton<ApiService>(ApiService());
  injector.registerSingleton<UserRepository>(
    UserRepositoryImpl(apiService: injector()),
  );
}
```

Inject in Cubits:
```dart
class UserCubit extends Cubit<UserState> {
  UserCubit({required UserRepository repository})
    : super(const UserState());
}
```

---

## Routing

GoRouter is configured in `lib/go_router/router.dart`. Define routes there and use:

```dart
context.push('/user/123');
context.go('/home');
```

---

## Testing

```bash
flutter test
```

Coverage report:
```bash
very_good test --coverage
genhtml coverage/lcov.info -o coverage/
open coverage/index.html
```

---

## Configuration

Update API endpoints in `lib/config/api_environment.dart`:

```dart
enum ApiEnvironment {
  production(
    baseUrl: 'https://api.example.com/',
    mapboxAPIKey: 'YOUR_KEY',
    stripePublishableKey: 'YOUR_KEY',
  ),
  // ...
}
```

---

## Key Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| flutter_bloc | ^9.1.1 | State management |
| equatable | ^2.0.7 | Value equality |
| get_it | ^8.0.3 | Service locator |
| dio | ^5.8.0 | HTTP client |
| hive_flutter | ^1.1.0 | Local storage |
| go_router | ^16.0.0 | Navigation |
| intl | ^0.20.2 | Localization |

---

## Tips

- Keep Cubits focused on one feature
- Use Repository pattern for data access
- Immutable state with `copyWith()`
- Test state changes with `blocTest`
- Use `BlocListener` for side effects
- Keep UI logic in Widgets, business logic in Cubits

---

## Resources

- [Flutter Documentation](https://flutter.dev)
- [BLoC Library](https://bloclibrary.dev)
- [Clean Architecture](https://resocoder.com/flutter-clean-architecture)
- [Mason Documentation](https://docs.brickhub.dev)
- [GoRouter](https://pub.dev/packages/go_router)

---

## License

MIT License - see LICENSE file
