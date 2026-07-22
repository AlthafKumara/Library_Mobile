# System Architecture — library_mobile

> **Status**: Active  
> **Platform**: Android & iOS (Flutter)  
> **Last Updated**: 2026-07-02  
> **Scope**: All contributors must follow this document. No exceptions without team agreement and a doc update.

---

## Table of Contents

1. [Overview](#1-overview)
2. [Technology Stack](#2-technology-stack)
3. [File Structure](#3-file-structure)
4. [Layer Responsibilities](#4-layer-responsibilities)
5. [State Management — GetX](#5-state-management--getx)
6. [API Layer — Dio](#6-api-layer--dio)
7. [Local Storage](#7-local-storage)
8. [Naming Conventions](#8-naming-conventions)
9. [Routing Rules](#9-routing-rules)
10. [Environment Configuration](#10-environment-configuration)
11. [Offline Strategy](#11-offline-strategy)
12. [Assumptions](#12-assumptions)
13. [Decision Log](#13-decision-log)

---

## 1. Overview

This document is the **single source of truth** for architectural decisions in `library_mobile`. Every new feature, refactor, or contribution must align with the rules defined here.

### Core Principles

| Principle | Description |
|-----------|-------------|
| **Consistency** | Every feature follows the same structure — no exceptions |
| **Separation of Concerns** | UI never talks to storage or network directly |
| **Reusability** | Shared logic lives in the global layer, not duplicated per feature |
| **Explicitness** | No magic — code should be readable without deep knowledge of the framework internals |

---

## 2. Technology Stack

| Category | Package | Version Constraint | Purpose |
|---|---|---|---|
| State Management | `get` | `^4.x` | Controllers, routing, dependency injection |
| HTTP Client | `dio` | `^5.x` | All API communication |
| Simple Storage | `hive_flutter` | `^1.x` | Key-value: user prefs, cache, app settings |
| Relational Storage | `drift` | `^2.x` | Offline-first relational data |
| Secure Storage | `flutter_secure_storage` | `^9.x` | Tokens, passwords, sensitive credentials |
| Code Generation | `build_runner` + `hive_generator` + `drift_dev` | latest | Auto-generated adapters and DAOs |

### Do NOT add alternatives without updating this document

If you believe a new package should replace or supplement any of the above, open a discussion with the team and update this document **before** using it in code.

---

## 3. File Structure

The project uses a **two-tier MVC + Feature** architecture:

- **Tier 1 — Global Layer** (`lib/app/`): Shared across the entire application — base classes, services, theme, constants, utils.
- **Tier 2 — Feature Layer** (`lib/features/`): Each feature is a self-contained module with its own Model, View, Controller, and Bindings.

```
lib/
├── main.dart                        # Entry point, Hive init, app bootstrap
├── my_app.dart                      # GetMaterialApp, theme, initial route
│
├── app/                             # ── GLOBAL / SHARED LAYER ──
│   ├── bindings/
│   │   └── initial_binding.dart     # Global bindings (injected at startup)
│   │
│   ├── config/
│   │   ├── app_config.dart          # Base URL, env flags, app-wide config
│   │   └── env.dart                 # Environment enum (dev, staging, prod)
│   │
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_strings.dart
│   │   └── app_values.dart          # Spacing, radius, sizes
│   │
│   ├── data/
│   │   ├── local/
│   │   │   ├── hive_service.dart    # Hive box wrapper
│   │   │   ├── drift_database.dart  # Drift DB instance + DAOs
│   │   │   └── secure_storage.dart  # flutter_secure_storage wrapper
│   │   │
│   │   └── remote/
│   │       ├── api_client.dart      # Dio instance + interceptors
│   │       └── api_endpoints.dart   # All endpoint constants
│   │
│   ├── models/                      # Shared / cross-feature models
│   │   └── base_response.dart       # Generic API response wrapper
│   │
│   ├── routes/
│   │   ├── app_pages.dart           # GetPage list (all routes)
│   │   └── app_routes.dart          # Route name constants
│   │
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── text_styles.dart
│   │
│   ├── utils/
│   │   ├── date_utils.dart
│   │   ├── format_utils.dart
│   │   └── validator.dart
│   │
│   ├── controllers/                  # Shared controllers (used by 2+ features)
│   │   └── user_controller.dart     # e.g. current logged-in user state
│   │
│   ├── repositories/                # Shared repositories (used by 2+ features)
│   │   └── user_repository.dart     # e.g. user profile, shared lookup data
│   │
│   └── widgets/                     # Shared/reusable widgets
│       ├── app_button.dart
│       ├── app_loader.dart
│       └── app_snackbar.dart
│
└── features/                        # ── FEATURE LAYER ──
    ├── auth/
    │   ├── bindings/
    │   │   └── auth_binding.dart
    │   ├── controllers/
    │   │   └── auth_controller.dart
    │   ├── models/
    │   │   └── user_model.dart
    │   ├── repositories/
    │   │   └── auth_repository.dart  # Talks to api_client, secure_storage
    │   └── views/
    │       ├── login_view.dart
    │       └── widgets/
    │           └── login_form.dart  # Sub-widgets scoped to this feature
    │
    ├── home/
    │   ├── bindings/
    │   ├── controllers/
    │   ├── models/
    │   ├── repositories/
    │   └── views/
    │
    └── [feature_name]/              # Every new feature follows this pattern
        ├── bindings/
        ├── constants/
        │   └── [feature_name]_constant.dart  # All UI text strings for this feature
        ├── controllers/
        ├── models/
        ├── repositories/
        └── views/
```

### Rules

- A feature **may** import from `app/` (global layer)
- A feature **may** import shared widgets from `app/widgets/`
- A feature **must NOT** import from another feature directly
- Views **must NOT** import `dio`, `hive`, `drift`, or `flutter_secure_storage` directly
- Controllers **must NOT** instantiate `Dio` or open Hive boxes directly
- Views **must NOT** contain raw string literals for UI text — all display strings must be referenced via `FeatureNameConstant.*`

### Feature Constant File — Pattern

Every feature must have a `constants/{{feature_name}}_constant.dart` file that holds **all text strings** displayed in the feature's view(s). This keeps views clean and strings maintainable in one place.

```dart
// features/book/constants/book_constant.dart
class BookConstant {
  BookConstant._();

  // AppBar / Page Title
  static const String pageTitle       = 'Books';

  // Buttons
  static const String buttonSearch    = 'Search';
  static const String buttonRetry     = 'Try Again';

  // Labels & Messages
  static const String labelEmpty      = 'No books found.';
  static const String labelLoading    = 'Loading books...';
  static const String errorGeneric    = 'Something went wrong. Please try again.';
}
```

**In the View**, reference constants via the class — never use inline string literals:

```dart
// CORRECT
AppBar(title: const Text(BookConstant.pageTitle))

// WRONG
AppBar(title: const Text('Books'))  // ❌ raw string in view
```

| Rule | Detail |
|------|--------|
| File name | `{{feature_name}}_constant.dart` inside `features/{{feature_name}}/constants/` |
| Class name | `{{FeatureName}}Constant` |
| Constructor | Always private: `{{FeatureName}}Constant._();` |
| Fields | `static const String` — all UI-facing text in the feature |
| No logic | This file must contain **only** constant string values — no methods, no imports |

---

## 3.1 Global Controllers & Global Repositories

This section defines **when** and **how** to promote a Controller or Repository to the Global Layer (`lib/app/controllers/` and `lib/app/repositories/`).

---

### When to use the Global Layer

| Condition | Action |
|---|---|
| A Controller is used by **only 1 feature** | Keep it inside `features/<name>/controllers/` |
| A Controller is used by **2 or more features** | Move it to `app/controllers/` |
| A Repository is used by **only 1 feature** | Keep it inside `features/<name>/repositories/` |
| A Repository is used by **2 or more features** | Move it to `app/repositories/` |

> **Rule**: Do not pre-emptively globalize. Only promote when a second feature genuinely needs it.

---

### Naming Convention

| Type | Location | File name | Class name |
|---|---|---|---|
| Feature Controller | `features/auth/controllers/` | `auth_controller.dart` | `AuthController` |
| Global Controller | `app/controllers/` | `user_controller.dart` | `UserController` |
| Feature Repository | `features/auth/repositories/` | `auth_repository.dart` | `AuthRepository` |
| Global Repository | `app/repositories/` | `user_repository.dart` | `UserRepository` |

---

### Global Repository — Pattern

A Global Repository lives in `app/repositories/` and is registered as `permanent: true` in `InitialBinding` so it is available application-wide.

```dart
// app/repositories/user_repository.dart
class UserRepository {
  final Dio _dio = Get.find<ApiClient>().dio;
  final HiveService _hive = Get.find<HiveService>();

  /// Fetch user profile — used by ProfileFeature, HomeFeature, SettingsFeature
  Future<UserModel> getProfile() async {
    try {
      final response = await _dio.get(ApiEndpoints.profile);
      return UserModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> cacheUser(UserModel user) async {
    await _hive.setCache('cached_user', user.toJson());
  }

  UserModel? getCachedUser() {
    final json = _hive.getCache<Map>('cached_user');
    return json != null ? UserModel.fromJson(Map<String, dynamic>.from(json)) : null;
  }

  String _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.badResponse:
        return e.response?.data['message'] ?? 'Server error.';
      default:
        return 'Unexpected error occurred.';
    }
  }
}
```

**Register in `InitialBinding` as permanent:**

```dart
// app/bindings/initial_binding.dart
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Infrastructure (always permanent)
    Get.put<HiveService>(HiveService(), permanent: true);
    Get.put<SecureStorageService>(SecureStorageService(), permanent: true);
    Get.put<ApiClient>(ApiClient(), permanent: true);

    // Global Repositories (permanent — shared across features)
    Get.put<UserRepository>(UserRepository(), permanent: true);
  }
}
```

---

### Global Controller — Pattern

A Global Controller lives in `app/controllers/` and holds **reactive state that multiple features need to read**. It is registered as `permanent: true` so it is never disposed when navigating between routes.

```dart
// app/controllers/user_controller.dart
class UserController extends GetxController {
  final _user = Rxn<UserModel>();       // nullable — null means not logged in
  final _isLoading = false.obs;

  UserModel? get user => _user.value;
  bool get isLoggedIn => _user.value != null;
  bool get isLoading => _isLoading.value;

  final UserRepository _repo = Get.find();

  @override
  void onInit() {
    super.onInit();
    _loadCachedUser();
  }

  void _loadCachedUser() {
    _user.value = _repo.getCachedUser(); // show cached data instantly
  }

  Future<void> fetchUser() async {
    _isLoading.value = true;
    try {
      final result = await _repo.getProfile();
      _user.value = result;
      await _repo.cacheUser(result);
    } catch (_) {
      // silently fail — cached user is still shown
    } finally {
      _isLoading.value = false;
    }
  }

  void clearUser() => _user.value = null;
}
```

**Register in `InitialBinding` as permanent:**

```dart
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<HiveService>(HiveService(), permanent: true);
    Get.put<SecureStorageService>(SecureStorageService(), permanent: true);
    Get.put<ApiClient>(ApiClient(), permanent: true);

    // Global Repositories
    Get.put<UserRepository>(UserRepository(), permanent: true);

    // Global Controllers (depend on Global Repositories)
    Get.put<UserController>(UserController(), permanent: true);
  }
}
```

---

### How a Feature Uses a Global Controller or Repository

Any feature can access a Global Controller or Repository via `Get.find<T>()`. No re-registration needed.

```dart
// features/home/controllers/home_controller.dart
class HomeController extends GetxController {
  // Access global controller — already alive, no re-registration
  final UserController userController = Get.find<UserController>();

  // Access global repository directly if needed
  final UserRepository userRepo = Get.find<UserRepository>();

  String get welcomeMessage => 'Hello, ${userController.user?.name ?? 'Guest'}';
}
```

```dart
// features/profile/controllers/profile_controller.dart
class ProfileController extends GetxController {
  final UserController _userController = Get.find<UserController>();

  Future<void> refresh() async {
    await _userController.fetchUser(); // delegates to the shared global controller
  }
}
```

**In a View**, read global state with `Obx()` as usual:

```dart
// features/home/views/home_view.dart
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        final user = controller.userController.user;
        return Text(user != null ? 'Welcome, ${user.name}' : 'Loading...');
      }),
    );
  }
}
```

---

### Rules — Global Layer

- Global Controllers and Repositories **must** be registered with `permanent: true` in `InitialBinding`
- Global Controllers **must not** be re-registered in any Feature Binding
- Feature Bindings **must** use `Get.find<T>()` to access globals — never `Get.put<T>()`
- A Global Repository **must not** hold any feature-specific UI state
- A Global Controller **must not** directly call `Get.toNamed()` for navigation — leave routing to Feature Controllers
- If a Global Controller grows beyond shared state (i.e. it starts handling feature-specific logic), **split it into a Feature Controller**

---

## 4. Layer Responsibilities

```
View  ──>  Controller  ──>  Repository  ──>  api_client / hive_service / drift_database / secure_storage
  ^              |
  └── Rx state ──┘
```

| Layer | Responsibility | May Access |
|---|---|---|
| **View** | Render UI, react to Rx state, call controller methods | Controller only |
| **Controller** | Business logic, state, lifecycle | Repository layer only |
| **Repository** | Data access — API calls, storage reads/writes | `api_client`, `hive_service`, `drift_database`, `secure_storage` |
| **Model** | Pure data classes, JSON serialization, Hive adapters | Nothing |
| **Binding** | Dependency injection via `Get.lazyPut` | GetX only |

---

## 5. State Management — GetX

### 5.1 Controller Rules

```dart
// CORRECT — Use Rx variables for reactive state
class BookController extends GetxController {
  final _books = <BookModel>[].obs;
  final _isLoading = false.obs;
  final _errorMessage = ''.obs;

  List<BookModel> get books => _books;
  bool get isLoading => _isLoading.value;
  String get errorMessage => _errorMessage.value;

  final BookRepository _repository = Get.find();

  @override
  void onInit() {
    super.onInit();
    fetchBooks();
  }

  Future<void> fetchBooks() async {
    _isLoading.value = true;
    _errorMessage.value = '';
    try {
      final result = await _repository.getBooks();
      _books.assignAll(result);
    } catch (e) {
      _errorMessage.value = e.toString();
    } finally {
      _isLoading.value = false;
    }
  }
}
```

```dart
// WRONG — Never use non-Rx state in GetX controllers
class BookController extends GetxController {
  List<BookModel> books = []; // not reactive
  void fetchBooks() {
    // ...
    update(); // avoid GetBuilder pattern unless justified
  }
}
```

### 5.2 Binding Rules

Every feature must have a Binding class. Register dependencies with `lazyPut`.

```dart
// features/book/bindings/book_binding.dart
class BookBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BookRepository>(() => BookRepository());
    Get.lazyPut<BookController>(() => BookController());
  }
}
```

```dart
// app/bindings/initial_binding.dart — Global dependencies only
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<HiveService>(HiveService(), permanent: true);
    Get.put<SecureStorageService>(SecureStorageService(), permanent: true);
    Get.put<ApiClient>(ApiClient(), permanent: true);
  }
}
```

### 5.3 View Rules

```dart
// CORRECT
class BookView extends GetView<BookController> {
  const BookView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading) return const AppLoader();
        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage));
        }
        return ListView.builder(
          itemCount: controller.books.length,
          itemBuilder: (_, i) => BookCard(book: controller.books[i]),
        );
      }),
    );
  }
}
```

- Use `GetView<T>` as the base class for all feature views
- Wrap reactive sections with `Obx()`
- Never call `Get.find<Controller>()` inside `build()` manually

---

## 6. API Layer — Dio

### 6.1 `api_client.dart` — Single Dio Instance

```dart
// app/data/remote/api_client.dart
class ApiClient {
  late final Dio _dio;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Accept': 'application/json'},
      ),
    );
    _dio.interceptors.add(AuthInterceptor());
    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(responseBody: true));
    }
  }

  Dio get dio => _dio;
}
```

### 6.2 Auth Interceptor — Bearer Token

```dart
class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = Get.find<SecureStorageService>().getToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      Get.offAllNamed(AppRoutes.login);
    }
    handler.next(err);
  }
}
```

### 6.3 Repository Layer — How to Call APIs

```dart
// features/book/repositories/book_repository.dart
class BookRepository {
  final Dio _dio = Get.find<ApiClient>().dio;

  Future<List<BookModel>> getBooks() async {
    try {
      final response = await _dio.get(ApiEndpoints.books);
      final data = response.data['data'] as List;
      return data.map((e) => BookModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timed out.';
      case DioExceptionType.receiveTimeout:
        return 'Server took too long to respond.';
      case DioExceptionType.badResponse:
        return e.response?.data['message'] ?? 'Server error.';
      default:
        return 'Unexpected error occurred.';
    }
  }
}
```

### 6.4 Endpoint Constants

```dart
// app/data/remote/api_endpoints.dart
class ApiEndpoints {
  ApiEndpoints._();
  static const String books   = '/books';
  static const String auth    = '/auth/login';
  static const String profile = '/user/profile';
}
```

### Rules

- All API calls go through `ApiClient.dio`
- All endpoints are defined in `ApiEndpoints` — never hardcode URLs inline
- Error handling must be done in the Repository layer, not the Controller
- Never create a new `Dio()` instance inside a feature
- Never call `Dio` directly from a Controller or View

---

## 7. Local Storage

### 7.1 Storage Responsibility Matrix

| Storage | Use Case | Examples |
|---|---|---|
| **Hive** | Simple key-value, non-sensitive, fast cache | App settings, theme preference, search history, cached list data |
| **Drift** | Relational data, offline-first, complex queries | Offline book list, reading history, user library |
| **flutter_secure_storage** | Sensitive credentials | Auth token, refresh token, user ID |

### 7.2 Hive — Rules & Pattern

```dart
// app/data/local/hive_service.dart
class HiveService {
  static const String _settingsBox = 'settings';
  static const String _cacheBox    = 'cache';

  // Keys — always use constants, never raw strings inline
  static const String keyThemeMode = 'theme_mode';
  static const String keyLastSync  = 'last_sync';

  Box get _settings => Hive.box(_settingsBox);
  Box get _cache    => Hive.box(_cacheBox);

  String? getThemeMode() => _settings.get(keyThemeMode);
  Future<void> setThemeMode(String mode) => _settings.put(keyThemeMode, mode);

  T? getCache<T>(String key) => _cache.get(key) as T?;
  Future<void> setCache(String key, dynamic value) => _cache.put(key, value);
  Future<void> clearCache() => _cache.clear();
}
```

**Initialization in `main.dart`:**

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('settings');
  await Hive.openBox('cache');
  // Register all Hive type adapters here
  runApp(MyApp());
}
```

- All Hive box names and keys must be string constants — never inline strings
- Open all boxes at startup in `main.dart`
- Do not store sensitive data (tokens, passwords) in Hive

### 7.3 Drift — Rules & Pattern

```dart
// app/data/local/drift_database.dart
@DriftDatabase(tables: [Books, ReadingHistory])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final folder = await getApplicationDocumentsDirectory();
    final file = File(path.join(folder.path, 'app.db'));
    return NativeDatabase.createInBackground(file);
  });
}
```

- Define all tables as Drift `Table` classes
- Use DAOs to group related queries per domain
- Increment `schemaVersion` and write a `MigrationStrategy` for every schema change
- Never write raw SQL strings unless Drift's DSL cannot express the query

### 7.4 Secure Storage — Rules & Pattern

```dart
// app/data/local/secure_storage.dart
class SecureStorageService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  static const String _keyToken  = 'auth_token';
  static const String _keyUserId = 'user_id';

  Future<void> saveToken(String token) =>
      _storage.write(key: _keyToken, value: token);

  Future<String?> getToken() =>
      _storage.read(key: _keyToken);

  Future<void> clearAll() => _storage.deleteAll();
}
```

- All keys must be private string constants inside `SecureStorageService`
- Only auth tokens, user ID, and sensitive values go here
- Do not store large data objects in secure storage — credentials only
- Never access `FlutterSecureStorage` outside of `SecureStorageService`

---

## 8. Naming Conventions

| Type | Convention | Example |
|---|---|---|
| Files | `snake_case.dart` | `book_controller.dart` |
| Classes | `PascalCase` | `BookController` |
| Variables / methods | `camelCase` | `fetchBooks()`, `isLoading` |
| Constants | `camelCase` (class) or `SCREAMING_SNAKE` (top-level) | `AppRoutes.home` |
| Rx variables (private) | `_nameObs` with `.obs` | `final _books = <Book>[].obs` |
| Hive box keys | `keyName` static const | `static const keyToken = 'token'` |
| Feature folder | `snake_case/` | `book_detail/` |
| Route name strings | `kebab-case` | `'/book-detail'` |

---

## 9. Routing Rules

All routes are registered in `app/routes/app_pages.dart` using GetX named routes.

```dart
// app/routes/app_routes.dart
abstract class AppRoutes {
  AppRoutes._();
  static const String splash     = '/splash';
  static const String login      = '/login';
  static const String home       = '/home';
  static const String bookDetail = '/book-detail';
}
```

```dart
// app/routes/app_pages.dart
class AppPages {
  AppPages._();
  static final routes = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.bookDetail,
      page: () => const BookDetailView(),
      binding: BookDetailBinding(),
    ),
  ];
}
```

### Rules

- Every route must have a corresponding `Binding`
- All route name strings live only in `AppRoutes`
- Navigate using `Get.toNamed(AppRoutes.xxx)`
- Never use `Navigator.push()` — always use GetX navigation
- Never define route strings inline — always reference `AppRoutes` constants

---

## 10. Environment Configuration

```dart
// app/config/app_config.dart
enum AppEnv { dev, staging, prod }

class AppConfig {
  static AppEnv _env = AppEnv.dev;
  static AppEnv get env => _env;

  static void init(AppEnv environment) => _env = environment;

  static String get baseUrl {
    switch (_env) {
      case AppEnv.dev:     return 'https://dev-api.libraryapp.com/v1';
      case AppEnv.staging: return 'https://staging-api.libraryapp.com/v1';
      case AppEnv.prod:    return 'https://api.libraryapp.com/v1';
    }
  }
}
```

```dart
// main.dart
void main() async {
  AppConfig.init(AppEnv.dev); // change per build flavor
  // ...
  runApp(MyApp());
}
```

- `baseUrl` and all env-specific configs must go through `AppConfig`
- Never hardcode production URLs anywhere in feature code

---

## 11. Offline Strategy

Since the app is **partially offline**, apply the following per feature:

| Feature type | Strategy |
|---|---|
| **Online-required** | Show connectivity banner + disable actions + show error state via Controller |
| **Offline-capable** | Serve from Drift cache first, sync in background when connected |

### Pattern for offline-capable features:

```dart
// In the Repository layer
Future<List<BookModel>> getBooks() async {
  // 1. Serve from local Drift cache first
  final cached = await _db.bookDao.getAllBooks();
  if (cached.isNotEmpty) {
    _syncInBackground(); // fire and forget
    return cached.map(BookModel.fromDrift).toList();
  }

  // 2. Fetch from API if cache is empty
  final response = await _dio.get(ApiEndpoints.books);
  final books = _parseBooks(response);
  await _db.bookDao.insertAll(books); // persist for next offline use
  return books;
}

void _syncInBackground() {
  Future.microtask(() async {
    // silently refresh Drift cache
  });
}
```

- Check `Drift` cache before API calls in offline-capable features
- Always persist API responses to `Drift` for offline-capable features
- Use `connectivity_plus` package for online-required features
- Do not block the UI while syncing in the background

---

## 12. Assumptions

| # | Assumption | Rationale |
|---|---|---|
| A | GetX named routing via `GetMaterialApp` | Consistent with GetX ecosystem; simplifies binding injection |
| B | Controllers never access storage/network directly | Enforced through Repository layer for testability and clarity |
| C | Global `InitialBinding` runs at app start | Ensures core services are available everywhere immediately |
| D | `AppConfig.init()` is called before `runApp()` | Prevents null base URLs during startup |
| E | All Hive boxes are opened before `runApp()` | Prevents `HiveError: Box not found` at runtime |
| F | `LogInterceptor` is wrapped in `kDebugMode` check | Prevents sensitive data leaking in production logs |

---

## 13. Decision Log

| Decision | Alternatives Considered | Reason Chosen |
|---|---|---|
| **GetX** for state management | Riverpod, Bloc, Provider | GetX bundles DI + routing + state — less boilerplate for this project scale |
| **Dio** for HTTP | http package, Retrofit | Built-in interceptor support, timeout config, and better error types than `http` |
| **Hive** for key-value cache | SharedPreferences, GetStorage | Faster, supports custom type adapters, works natively with Dart objects |
| **Drift** for relational data | Isar, SQLite (raw) | Type-safe, code-generated, strong migration support, and a powerful query DSL |
| **flutter_secure_storage** for secrets | Encrypted SharedPreferences | Uses native OS secure enclaves (Keychain / Keystore) — no custom encryption risk |
| **Two-tier MVC + Feature** structure | Pure feature-first, Pure global MVC | Balances reusability (global layer) with isolation (per-feature MVC + Bindings) |
| **Repository layer** between Controller and Data | Direct Dio calls in Controller | Testability: repositories can be mocked; controllers stay thin and focused |
| **Partial offline** support | Full offline or no offline | Catalog data is useful offline; auth/write flows require connectivity |
