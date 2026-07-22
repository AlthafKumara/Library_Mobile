# create_feature.md

> **Version**: 1.0 | **Last Updated**: 2026-07-03 | **Owner**: Team  
> **Reference**: [`system_architecture.md`](./system_architecture.md) | [`PRD.md`](./PRD.md) | [`api_documentation.md`](./api_documentation.md)

---

## How To Use This Template

1. **Copy this entire file** — rename it to `{{feature_name}}_plan.md` and place it in `docs/`
2. **Fill in every `{{placeholder}}`** — do not leave any blank
3. **Complete Section 1 and Section 2 fully** before touching any code
4. **Run Task 0** — always audit existing files first, even for continuing work
5. **Execute Tasks 1–8 in order** — do not skip or reorder
6. **A task is done only** when its ✅ check condition is met

### Rules (Non-Negotiable)

| Rule | Detail |
|------|--------|
| ❌ No code before planning | Complete Sections 1 & 2 first |
| ❌ No skipping Task 0 | Audit existing files even if "sure" nothing exists |
| ❌ No Dio/Hive in View or Controller | Only Repository accesses the data layer |
| ❌ No hardcoded URLs | Always use `ApiEndpoints.*` constants |
| ❌ No `Navigator.push()` | Always use `Get.toNamed(AppRoutes.xxx)` |
| ❌ No raw strings in View | All UI text must come from `{{FeatureName}}Constant.*` |
| ✅ Follow naming conventions | See `system_architecture.md §8` |

---

## Section 1 — Identify the Engineer Request

> Fill in this section completely before writing any code or skeleton.

### 1A. Feature Identity

| Field | Value |
|-------|-------|
| Feature Name (snake_case) | `{{feature_name}}` |
| Target Persona | `USER` / `ADMIN` / `Both` |
| Feature Folder | `lib/feature/{{feature_name}}/` |
| Related PRD Module | `{{prd_module_name}  }` |

### 1B. Goal

> What does this feature accomplish? Write 1–2 sentences maximum.

```
{{describe_the_goal}}
```

### 1C. Supported Files That Already Exist

> List files from the global layer or other features that this feature will use (not modify).

| Type | File Path | Purpose |
|------|-----------|---------|
| API Client | `app/data/remote/api_client.dart` | Shared Dio instance |
| Endpoint Constants | `app/data/remote/api_endpoints.dart` | Add new endpoint here |
| Secure Storage | `app/data/local/secure_storage.dart` | Auth token access |
| Routes | `app/routes/app_routes.dart` | Add route constant here |
| Pages | `app/routes/app_pages.dart` | Register GetPage here |
| `{{type}}` | `{{file_path}}` | `{{purpose}}` |

### 1D. Files To Create

| Layer | File Path |
|-------|-----------|
| Constant | `lib/feature/{{feature_name}}/constants/{{feature_name}}_constant.dart` |
| Model | `lib/feature/{{feature_name}}/models/{{feature_name}}_model.dart` |
| Repository | `lib/feature/{{feature_name}}/repositories/{{feature_name}}_repository.dart` |
| Controller | `lib/feature/{{feature_name}}/controllers/{{feature_name}}_controller.dart` |
| Binding | `lib/feature/{{feature_name}}/bindings/{{feature_name}}_binding.dart` |
| View | `lib/feature/{{feature_name}}/views/{{feature_name}}_view.dart` |
| Sub-widget *(if needed)* | `lib/feature/{{feature_name}}/views/widgets/{{widget_name}}.dart` |

### 1E. API Handle

> Copy from `api_documentation.md`. Fill one block per endpoint this feature uses.

**Endpoint 1:**

| Field | Value |
|-------|-------|
| Method + Path | `{{GET/POST/PUT/DELETE}} /api/v1/{{path}}` |
| Auth Required | `Yes — Bearer Token` / `No` |
| Request Headers | `Authorization: Bearer {{token}}` |
| Request Body | See below |
| Success Response | See below |
| Error Response | See below |

```json
// Request Body (leave empty if GET)
{{request_body_json}}
```

```json
// Success Response
{
  "status": "success",
  "message": "{{message}}",
  "data": "{{response_data_json}}"
}
```

```json
// Error Response
{
  "status": "error",
  "message": "{{error_message}}"
}
```

> Add more endpoint blocks above if this feature calls more than one API.

### 1F. Feature Flow

| State | Behavior |
|-------|----------|
| First Load | `{{what triggers on first load — e.g., fetchData() called in onInit()}}` |
| Loading | Show `AppLoader()` widget — `isLoading == true` |
| Error | Show error message via `AppSnackbar` or `Center(child: Text(...))` |
| Success | `{{what the user sees when data loads successfully}}` |
| Empty State *(if applicable)* | `{{what to show when the list/data is empty}}` |

---

## Section 2 — Plan Preview (Skeleton Code)

> Write the skeleton for every file BEFORE generating full implementation.
> Class names, method signatures, and Rx variables only — no logic yet.
> This prevents structural mistakes before any real code is written.

### 2A. Constant — `{{feature_name}}_constant.dart`

```dart
class {{FeatureName}}Constant {
  {{FeatureName}}Constant._();

  // AppBar / Page Title
  static const String pageTitle    = '{{Screen Title}}';

  // Buttons
  // static const String buttonSubmit = '{{Submit}}';

  // Labels & Messages
  // static const String labelEmpty   = '{{No data found}}';
  // static const String errorGeneric = '{{Something went wrong}}';

  // Add all text strings displayed in the view(s) of this feature
}
```

### 2B. Model — `{{feature_name}}_model.dart`

```dart
class {{FeatureName}}Model {
  final {{type}} {{field1}};
  final {{type}} {{field2}};
  // Add all fields from the API response (Section 1E)

  {{FeatureName}}Model({
    required this.{{field1}},
    required this.{{field2}},
  });

  factory {{FeatureName}}Model.fromJson(Map<String, dynamic> json) {
    return {{FeatureName}}Model(
      {{field1}}: json['{{key1}}'],
      {{field2}}: json['{{key2}}'],
    );
  }

  Map<String, dynamic> toJson() => {
    '{{key1}}': {{field1}},
    '{{key2}}': {{field2}},
  };
}
```

### 2C. Repository — `{{feature_name}}_repository.dart`

```dart
class {{FeatureName}}Repository {
  final Dio _dio = Get.find<ApiClient>().dio;

  // List every method this repository exposes — one per API call
  Future<{{ReturnType}}> {{methodName}}() async { ... }
  // Future<void> {{submitMethod}}({{ParamType}} param) async { ... }
}
```

### 2D. Controller — `{{feature_name}}_controller.dart`

```dart
class {{FeatureName}}Controller extends GetxController {
  final _data         = {{RxType}}.obs;   // e.g., <BookModel>[].obs or Rxn<BookModel>()
  final _isLoading    = false.obs;
  final _errorMessage = ''.obs;

  {{ReturnType}} get data         => _data.value;
  bool           get isLoading    => _isLoading.value;
  String         get errorMessage => _errorMessage.value;

  final {{FeatureName}}Repository _repository = Get.find();

  @override
  void onInit() {
    super.onInit();
    {{fetch_method_if_needed}}(); // remove if not auto-fetching on load
  }

  Future<void> {{fetch_method}}() async { ... }
  // Future<void> {{submit_method}}() async { ... }
}
```

### 2E. Binding — `{{feature_name}}_binding.dart`

```dart
class {{FeatureName}}Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<{{FeatureName}}Repository>(() => {{FeatureName}}Repository());
    Get.lazyPut<{{FeatureName}}Controller>(() => {{FeatureName}}Controller());
  }
}
```

### 2F. View — `{{feature_name}}_view.dart`

```dart
class {{FeatureName}}View extends GetView<{{FeatureName}}Controller> {
  const {{FeatureName}}View({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text({{FeatureName}}Constant.pageTitle)),
      body: Obx(() {
        if (controller.isLoading)               return const AppLoader();
        if (controller.errorMessage.isNotEmpty) return Center(child: Text(controller.errorMessage));
        return {{main_content_widget}};
      }),
    );
  }
}
```

### 2G. Files That Will Be Generated

| # | File Path | Action |
|---|-----------|--------|
| 1 | `app/data/remote/api_endpoints.dart` | **UPDATE** — add endpoint constant |
| 2 | `app/routes/app_routes.dart` | **UPDATE** — add route constant |
| 3 | `app/routes/app_pages.dart` | **UPDATE** — register `GetPage` + `Binding` |
| 4 | `lib/feature/{{feature_name}}/constants/{{feature_name}}_constant.dart` | **CREATE** |
| 5 | `lib/feature/{{feature_name}}/models/{{feature_name}}_model.dart` | **CREATE** |
| 6 | `lib/feature/{{feature_name}}/repositories/{{feature_name}}_repository.dart` | **CREATE** |
| 7 | `lib/feature/{{feature_name}}/controllers/{{feature_name}}_controller.dart` | **CREATE** |
| 8 | `lib/feature/{{feature_name}}/bindings/{{feature_name}}_binding.dart` | **CREATE** |
| 9 | `lib/feature/{{feature_name}}/views/{{feature_name}}_view.dart` | **CREATE** |
| 10 | `lib/feature/{{feature_name}}/views/widgets/{{widget_name}}.dart` | **CREATE** *(if needed)* |

---

## Section 3 — Step-by-Step Mini Tasks

> Execute tasks **IN ORDER**. Do not jump ahead.
> Each task = one file or one targeted edit.
> Complete a task fully before moving to the next.

---

### Task 0 — Pre-Check: Audit Existing Files ⚠️ MANDATORY

> This task runs first — always. Even for new features. Even if you are continuing work.
> Do NOT write any code until this task is complete.

#### 0A. Feature Folder Audit

Does `lib/feature/{{feature_name}}/` already exist?

| Sub-folder | Exists? | Files Found | Notes |
|------------|---------|-------------|-------|
| `constants/` | `Y / N` | `{{files or —}}` | |
| `models/` | `Y / N` | `{{files or —}}` | |
| `repositories/` | `Y / N` | `{{files or —}}` | |
| `controllers/` | `Y / N` | `{{files or —}}` | |
| `bindings/` | `Y / N` | `{{files or —}}` | |
| `views/` | `Y / N` | `{{files or —}}` | |
| `views/widgets/` | `Y / N` | `{{files or —}}` | |

#### 0B. Global Layer Touchpoints Audit

| Location | Already Updated? | Notes |
|----------|-----------------|-------|
| `api_endpoints.dart` — endpoint constant | `Y / N` | |
| `app_routes.dart` — route constant | `Y / N` | |
| `app_pages.dart` — `GetPage` registered | `Y / N` | |

#### 0C. File Status Assessment

For every file that already exists, assign one status:

| Status | Meaning | Action |
|--------|---------|--------|
| ✅ Complete | Exists and fully meets feature requirements | **Skip** its task — do not modify |
| ⚠️ Partial | Exists but incomplete or missing methods/fields | **Update only** the missing parts in its task |
| ❌ Missing | Does not exist | **Create** it fully in its task |

#### 0D. Revised Task Plan

Fill this table before executing any task below:

| Task | File | Status | Action |
|------|------|--------|--------|
| 1 | `api_endpoints.dart` | `{{status}}` | `Skip / Update / Create` |
| 2 | `{{feature_name}}_constant.dart` | `{{status}}` | `Skip / Update / Create` |
| 3 | `{{feature_name}}_model.dart` | `{{status}}` | `Skip / Update / Create` |
| 4 | `{{feature_name}}_repository.dart` | `{{status}}` | `Skip / Update / Create` |
| 5 | `{{feature_name}}_controller.dart` | `{{status}}` | `Skip / Update / Create` |
| 6 | `{{feature_name}}_binding.dart` | `{{status}}` | `Skip / Update / Create` |
| 7 | `{{feature_name}}_view.dart` | `{{status}}` | `Skip / Update / Create` |
| 8 | `app_routes.dart` + `app_pages.dart` | `{{status}}` | `Skip / Update / Create` |

✅ **Task 0 is done when:** every row in 0D has a status and a clear action assigned.
🚫 **Do NOT proceed to Task 1 until this table is complete.**

---

### Task 1 — Add Endpoint Constant

📄 **File:** `app/data/remote/api_endpoints.dart`
📋 **Action from Task 0:** `{{Skip / Update / Create}}`

> Skip this task if Task 0 shows status ✅ Complete.

Add the new endpoint constant inside the `ApiEndpoints` class:

```dart
// app/data/remote/api_endpoints.dart
class ApiEndpoints {
  ApiEndpoints._();

  // --- existing constants above ---

  // {{FeatureName}}
  static const String {{featureName}} = '/{{api/path}}';
  // Add more if this feature uses multiple endpoints
}
```

✅ **Done when:** the constant exists and no raw URL string appears anywhere in the feature code.

---

### Task 2 — Create the Constant File

📄 **File:** `lib/feature/{{feature_name}}/constants/{{feature_name}}_constant.dart`
📋 **Action from Task 0:** `{{Skip / Update / Create}}`

> Skip this task if Task 0 shows status ✅ Complete.
> For ⚠️ Partial: add only the missing string constants — do not remove existing ones.

Rules:
- Every text string shown in the view **must** be declared here
- Class constructor must be **private** (`ClassName._();`)
- All fields are `static const String` — no logic, no imports
- Group related strings with comments

```dart
// lib/feature/{{feature_name}}/constants/{{feature_name}}_constant.dart

class {{FeatureName}}Constant {
  {{FeatureName}}Constant._();

  // AppBar / Page Title
  static const String pageTitle    = '{{Screen Title}}';

  // Buttons
  // static const String buttonSubmit = '{{label}}';

  // Labels & Messages
  // static const String labelEmpty   = '{{No data found}}';
  // static const String errorGeneric = '{{Something went wrong}}';

  // Add every display string used in {{feature_name}}_view.dart
}
```

✅ **Done when:** every text string in the view file is sourced from this class — no raw string literals remain in the view.

---

### Task 3 — Create the Model

📄 **File:** `lib/feature/{{feature_name}}/models/{{feature_name}}_model.dart`
📋 **Action from Task 0:** `{{Skip / Update / Create}}`

> Skip this task if Task 0 shows status ✅ Complete.
> For ⚠️ Partial: add only the missing fields or methods — do not rewrite the entire file.


Rules:
- Map **every field** from the API response (Section 1E) to a typed Dart field
- Implement `fromJson()` and `toJson()`
- Use only primitive types or nested Models — **no Dio, no GetX, no storage imports**
- Use `final` fields — models are immutable

```dart
// lib/feature/{{feature_name}}/models/{{feature_name}}_model.dart

class {{FeatureName}}Model {
  final {{type}} {{field1}};
  final {{type}} {{field2}};
  // Add all fields from Section 1E API response

  {{FeatureName}}Model({
    required this.{{field1}},
    required this.{{field2}},
  });

  factory {{FeatureName}}Model.fromJson(Map<String, dynamic> json) {
    return {{FeatureName}}Model(
      {{field1}}: json['{{key1}}'],
      {{field2}}: json['{{key2}}'],
    );
  }

  Map<String, dynamic> toJson() => {
    '{{key1}}': {{field1}},
    '{{key2}}': {{field2}},
  };
}
```

✅ **Done when:** model parses the example JSON from Section 1E without errors and has no external imports.

---

### Task 4 — Create the Repository

📄 **File:** `lib/feature/{{feature_name}}/repositories/{{feature_name}}_repository.dart`
📋 **Action from Task 0:** `{{Skip / Update / Create}}`

> Skip this task if Task 0 shows status ✅ Complete.
> For ⚠️ Partial: add only the missing methods — preserve existing logic.

Rules:
- Inject `ApiClient` via `Get.find<ApiClient>().dio` — never create a new `Dio()` instance
- One method per API call (aligned with Section 1E)
- Handle **all** `DioException` types in a `_handleError()` method
- Always return typed results (`{{FeatureName}}Model` or `List<{{FeatureName}}Model>`)
- Never `throw` raw exceptions — always `throw` a `String` message
- Never call `Get.toNamed()` or update UI state from here

```dart
// lib/feature/{{feature_name}}/repositories/{{feature_name}}_repository.dart

class {{FeatureName}}Repository {
  final Dio _dio = Get.find<ApiClient>().dio;

  Future<{{ReturnType}}> {{methodName}}() async {
    try {
      final response = await _dio.{{httpMethod}}(ApiEndpoints.{{featureName}});
      final data = response.data['data'];
      return {{FeatureName}}Model.fromJson(data); // or .map(...).toList() for lists
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Add more methods here for additional endpoints (Section 1E)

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

✅ **Done when:** all methods compile, return typed results, and every `DioException` type is handled.

---

### Task 5 — Create the Controller

📄 **File:** `lib/feature/{{feature_name}}/controllers/{{feature_name}}_controller.dart`
📋 **Action from Task 0:** `{{Skip / Update / Create}}`

> Skip this task if Task 0 shows status ✅ Complete.
> For ⚠️ Partial: add only the missing Rx state or methods — do not rewrite the entire file.

Rules:
- Declare all state as **Rx variables** (never plain variables)
- Expose state only through **read-only getters**
- Call repository methods — **never Dio directly**
- Handle loading / error / success inside every async method
- Call `fetch{{Data}}()` in `onInit()` only if the screen auto-loads on first visit

```dart
// lib/feature/{{feature_name}}/controllers/{{feature_name}}_controller.dart

class {{FeatureName}}Controller extends GetxController {
  final _data         = {{RxType}}.obs;   // e.g., <{{FeatureName}}Model>[].obs
  final _isLoading    = false.obs;
  final _errorMessage = ''.obs;

  {{ReturnType}} get data         => _data.value;
  bool           get isLoading    => _isLoading.value;
  String         get errorMessage => _errorMessage.value;

  final {{FeatureName}}Repository _repository = Get.find();

  @override
  void onInit() {
    super.onInit();
    {{fetch_method}}(); // remove this line if not auto-fetching on first load
  }

  Future<void> {{fetch_method}}() async {
    _isLoading.value    = true;
    _errorMessage.value = '';
    try {
      final result = await _repository.{{methodName}}();
      _data.value  = result;
    } catch (e) {
      _errorMessage.value = e.toString();
    } finally {
      _isLoading.value = false;
    }
  }

  // Add more methods for submit, delete, filter, etc.
}
```

✅ **Done when:** all three state transitions (loading → success, loading → error, initial) are fully covered.

---

### Task 6 — Create the Binding

📄 **File:** `lib/feature/{{feature_name}}/bindings/{{feature_name}}_binding.dart`
📋 **Action from Task 0:** `{{Skip / Update / Create}}`

> Skip this task if Task 0 shows status ✅ Complete.

Rules:
- Always use `Get.lazyPut` — never `Get.put` in feature bindings
- Register Repository **first**, then Controller (Controller depends on Repository)

```dart
// lib/feature/{{feature_name}}/bindings/{{feature_name}}_binding.dart

class {{FeatureName}}Binding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<{{FeatureName}}Repository>(() => {{FeatureName}}Repository());
    Get.lazyPut<{{FeatureName}}Controller>(() => {{FeatureName}}Controller());
  }
}
```

✅ **Done when:** both dependencies are registered with `lazyPut` in the correct order.

---

### Task 7 — Create the View

📄 **File:** `lib/feature/{{feature_name}}/views/{{feature_name}}_view.dart`
📋 **Action from Task 0:** `{{Skip / Update / Create}}`

> Skip this task if Task 0 shows status ✅ Complete.
> For ⚠️ Partial: add only the missing state branches or sub-widgets.

Rules:
- Always extend `GetView<{{FeatureName}}Controller>`
- Wrap **all reactive sections** in `Obx()`
- All three states **must** be handled:
  - `isLoading == true` → show `AppLoader()`
  - `errorMessage.isNotEmpty` → show error message
  - Success → show main content
- **Never** use raw string literals — reference `{{FeatureName}}Constant.*` for all text
- Never call `Get.find<>()` inside `build()`
- Never import `dio`, `hive`, `drift`, or `flutter_secure_storage` here
- Extract complex widgets into `views/widgets/` sub-files

```dart
// lib/feature/{{feature_name}}/views/{{feature_name}}_view.dart

class {{FeatureName}}View extends GetView<{{FeatureName}}Controller> {
  const {{FeatureName}}View({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text({{FeatureName}}Constant.pageTitle)),
      body: Obx(() {
        if (controller.isLoading) {
          return const AppLoader();
        }
        if (controller.errorMessage.isNotEmpty) {
          return Center(child: Text(controller.errorMessage));
        }
        // Success state
        return {{main_content_widget}};
      }),
    );
  }
}
```

✅ **Done when:** all three states render correctly, no raw string literals exist in this file, and no data layer imports are present.

---

### Task 8 — Register the Route

📄 **File 1:** `app/routes/app_routes.dart`
📄 **File 2:** `app/routes/app_pages.dart`
📋 **Action from Task 0:** `{{Skip / Update / Create}}`

> Skip both files if Task 0 shows status ✅ Complete for both.


**Step 7A — Add route name constant:**

```dart
// app/routes/app_routes.dart
abstract class AppRoutes {
  AppRoutes._();

  // --- existing routes above ---
  static const String {{featureName}} = '/{{feature-name}}'; // kebab-case path
}
```

**Step 7B — Register the page:**

```dart
// app/routes/app_pages.dart
class AppPages {
  AppPages._();
  static final routes = [
    // --- existing pages above ---
    GetPage(
      name: AppRoutes.{{featureName}},
      page: () => const {{FeatureName}}View(),
      binding: {{FeatureName}}Binding(),
    ),
  ];
}
```

✅ **Done when:** `Get.toNamed(AppRoutes.{{featureName}})` navigates to the view without errors.

---

### Task 9 — Integration Check (Manual Verification)

> Run this checklist before marking the feature complete.
> Every item must pass. Fix any failures before closing.

| # | Check | Expected Result | Pass? |
|---|-------|----------------|-------|
| 1 | First load triggers fetch | `onInit()` calls the fetch method | `Y / N` |
| 2 | Loading state shows `AppLoader` | Visible while `isLoading == true` | `Y / N` |
| 3 | Error state shows message | Visible when `errorMessage.isNotEmpty` | `Y / N` |
| 4 | Success state shows data | Data renders correctly | `Y / N` |
| 5 | No raw URLs in feature code | All endpoints use `ApiEndpoints.*` | `Y / N` |
| 6 | No raw strings in View | All text comes from `{{FeatureName}}Constant.*` | `Y / N` |
| 7 | No Dio/Hive/Drift imports in View | Only Repository accesses data layer | `Y / N` |
| 8 | No Dio/Hive/Drift imports in Controller | Only Repository accesses data layer | `Y / N` |
| 9 | Route is navigable | `Get.toNamed(AppRoutes.{{featureName}})` works | `Y / N` |
| 10 | Binding registers dependencies | No `Get.find` exceptions at runtime | `Y / N` |
| 11 | Empty state handled *(if applicable)* | UI shows fallback when data is empty | `Y / N` |

✅ **Feature is complete when:** all 11 checks are `Y`.

---

## Section 4 — Decision Log

> Record every non-obvious decision made during this feature's planning.
> This log is preserved for handoff and future reference.

| # | Decision | Alternatives Considered | Reason Chosen |
|---|----------|------------------------|---------------|
| 1 | `{{decision_made}}` | `{{alternatives}}` | `{{reason}}` |

---

## Section 5 — Notes & Open Questions

> Use this space for anything that doesn't fit the sections above.
> Keep it updated as the feature progresses.

| # | Note / Question | Status | Owner |
|---|----------------|--------|-------|
| 1 | `{{note_or_open_question}}` | `Open / Resolved` | `{{name_or_AI}}` |

---

*This template is governed by [`system_architecture.md`](./system_architecture.md). If the architecture changes, update this template to match.*
