# gctl_apps

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


# GCTL APPS — সম্পূর্ণ প্রজেক্ট গাইড (A to Z)

> **প্রজেক্টের নাম:** `gctl_apps`  
> **বিবরণ:** GCTL Apps — Enterprise Flutter Application Foundation  
> **ভার্সন:** 1.0.0+1 | **SDK:** Dart ^3.12.2

---

## ১. প্রজেক্টের মূল পরিচয়

এটি একটি **Flutter** দিয়ে বানানো Enterprise মোবাইল অ্যাপ। এটি শুধু একটি সাধারণ অ্যাপ নয় — এটি একটি **"Foundation" বা Template**। মানে এই প্রজেক্টটি ভিত্তি হিসেবে ব্যবহার করে যেকোনো বড় ব্যবসায়িক অ্যাপ বানানো যাবে। এতে রয়েছে Dashboard, Users, Employees, Customers, Products, Inventory, Sales, Reports, Settings — মোট ৯টি ফিচার মডিউল।

---

## ২. ব্যবহৃত Technology Stack

| Category | Technology | কাজ |
|---|---|---|
| **UI Framework** | Flutter (Material 3) | পুরো অ্যাপের UI |
| **Language** | Dart 3.12+ | সব কোড লেখা হয় Dart-এ |
| **State Management** | Riverpod 2.6 | UI State নিয়ন্ত্রণ |
| **Navigation** | GoRouter 14.8 | স্ক্রিন নেভিগেশন ও Route Guard |
| **HTTP Client** | Dio 5.8 | API call করার জন্য |
| **Dependency Injection** | GetIt 8.0 | Service Locator pattern |
| **Local Storage** | Hive 2.2 | সাধারণ ডেটা local-এ সংরক্ষণ |
| **Secure Storage** | flutter_secure_storage 9.2 | Token নিরাপদে সংরক্ষণ |
| **Functional Programming** | Dartz 0.10 | Either/Option type দিয়ে error handling |
| **Equality** | Equatable 2.0 | Object comparison সহজ করতে |
| **Code Generation** | Freezed + json_serializable | Model/JSON boilerplate কমাতে |
| **Logging** | Logger 2.5 | Debug/Error log |
| **Connectivity** | connectivity_plus 6.1 | Internet connection check |
| **Localization** | flutter_localizations + intl | বাংলা/ইংরেজি সাপোর্ট |

---

## ৩. প্রজেক্টের ফোল্ডার স্ট্রাকচার

```
lib/
├── main.dart                    ← অ্যাপ শুরু হয় এখান থেকে
├── app/                         ← অ্যাপ-স্তরের সেটআপ
│   ├── bootstrap/               ← App initialization
│   ├── config/                  ← Environment ও App config
│   ├── di/                      ← Dependency Injection
│   ├── localization/            ← ভাষা সেটআপ
│   ├── router/                  ← Navigation/Routing
│   ├── theme/                   ← Color, Typography, Dimensions
│   └── gctl_app.dart            ← Root Widget
├── core/                        ← প্রজেক্টের ভিত্তি layer
│   ├── constants/               ← সব constant value
│   ├── errors/                  ← Exception ও Failure class
│   ├── extensions/              ← Dart extension methods
│   ├── network/                 ← API Client, Interceptors
│   ├── storage/                 ← Hive, Secure, Cache
│   ├── utils/                   ← Logger
│   └── validators/              ← Form validation
├── features/                    ← প্রতিটি ফিচার আলাদা ফোল্ডারে
│   ├── auth/                    ← Login, Splash
│   ├── dashboard/
│   ├── users/
│   ├── employees/
│   ├── customers/
│   ├── products/
│   ├── inventory/
│   ├── sales/
│   ├── reports/
│   └── settings/
└── shared/                      ← সব ফিচার যা শেয়ার করে
    ├── auth/                    ← Auth service, Session, Token
    ├── components/              ← Reusable UI components
    ├── dialogs/                 ← App Dialog
    ├── forms/                   ← App Form
    ├── models/                  ← Base models
    ├── permissions/             ← Role-based access
    ├── providers/               ← Connectivity provider
    ├── tables/                  ← App Table
    └── widgets/                 ← Layout, Loading, Error, Empty
```

প্রতিটি `features/` এর ভেতরে **Clean Architecture** অনুসরণ করা হয়েছে:
```
features/xxx/
├── data/
│   ├── datasources/local/      ← Local data source
│   ├── datasources/remote/     ← Remote/API data source
│   ├── models/                 ← JSON model class
│   └── repositories/          ← Repository implementation
├── domain/
│   ├── entities/               ← Business object
│   ├── repositories/           ← Repository interface (abstract)
│   └── usecases/               ← একটি কাজের জন্য একটি usecase
└── presentation/
    ├── providers/notifier/     ← Riverpod Notifier
    ├── providers/state/        ← State class
    ├── screens/                ← UI Screen
    └── widgets/                ← ফিচার-specific Widget
```

---

## ৪. অ্যাপ কীভাবে শুরু হয় (Startup Flow)

```
main.dart
  └── AppBootstrap.init()          ← ১. Initialization
        ├── WidgetsFlutterBinding.ensureInitialized()
        ├── SystemChrome → Portrait lock
        ├── AppConfig তৈরি (env পড়ে)
        ├── registerDependencies() ← ২. DI setup
        │     ├── registerCoreModule()    → Logger, Config, Cache
        │     ├── registerStorageModule() → Hive, SecureStorage
        │     ├── registerFeaturesModule()→ TokenManager, SessionManager, AuthService, PermissionService
        │     └── registerNetworkModule() → Dio, ApiClient
        └── SessionManager.init()   ← ৩. Token check → Auth state set
  └── runApp(ProviderScope(GctlApp))
```

**ProviderScope** দিয়ে Riverpod সক্রিয় করা হয়। `GctlApp` একটি `ConsumerWidget` যা GoRouter তৈরি করে এবং `MaterialApp.router` রিটার্ন করে।

---

## ৫. Environment Configuration

ফাইল: `lib/app/config/env/env_config.dart`

তিনটি environment আছে:

| Environment | API URL | Logging |
|---|---|---|
| **dev** | `https://dev-api.gctl.app/v1` | ✅ চালু |
| **staging** | `https://staging-api.gctl.app/v1` | ✅ চালু |
| **prod** | `https://api.gctl.app/v1` | ❌ বন্ধ |

Build time-এ environment ঠিক করতে:
```bash
flutter run --dart-define=ENV=prod
```

---

## ৬. Dependency Injection (GetIt)

ফাইল: `lib/app/di/`

**GetIt** হলো Service Locator। এটি দিয়ে যেকোনো জায়গা থেকে `sl<SomeClass>()` লিখলেই ওই ক্লাসের instance পাওয়া যায়।

```dart
// যেকোনো জায়গায়:
final apiClient = sl<ApiClient>();
final session = sl<SessionManager>();
```

DI চারটি module-এ ভাগ করা হয়েছে:

**CoreModule** (`core_module.dart`)
- `AppConfig` → singleton
- `AppLogger` → singleton
- `CacheManager` → singleton

**StorageModule** (`storage_module.dart`)
- `SecureStorageService` → singleton (token সংরক্ষণ)
- `HiveStorageService` → singleton (local cache)

**FeaturesModule** (`features_module.dart`)
- `TokenManager` → depends on SecureStorageService
- `SessionManager` → depends on TokenManager
- `AuthService` → depends on ApiClient, TokenManager, SessionManager, AppConfig
- `PermissionService` → depends on SessionManager
- `Connectivity` → singleton

**NetworkModule** (`network_module.dart`)
- `Dio` → configured with interceptors
- `ApiClient` → depends on Dio

---

## ৭. Navigation (GoRouter)

ফাইল: `lib/app/router/`

GoRouter ব্যবহার করা হয়েছে। Route path গুলো:

| Route Name | Path | Screen |
|---|---|---|
| splash | `/` | SplashScreen |
| login | `/login` | LoginScreen |
| dashboard | `/dashboard` | DashboardScreen |
| users | `/users` | UsersScreen |
| employees | `/employees` | EmployeesScreen |
| customers | `/customers` | CustomersScreen |
| products | `/products` | ProductsScreen |
| inventory | `/inventory` | InventoryScreen |
| sales | `/sales` | SalesScreen |
| reports | `/reports` | ReportsScreen |
| settings | `/settings` | SettingsScreen |

Dashboard থেকে Settings পর্যন্ত সবগুলো `ShellRoute`-এর ভেতরে আছে, তাই সেগুলো `AppShell` (Drawer navigation) দিয়ে wrap হয়।

**Auth Guard:** `AuthGuard` redirect করে —
- লগইন না করা থাকলে → `/login`
- লগইন করা থাকলে login/splash-এ গেলে → `/dashboard`

---

## ৮. Authentication System

ফাইল: `lib/shared/auth/`

৪টি ক্লাস মিলে পুরো auth সিস্টেম চলে:

**AuthState** (`auth_state.dart`) — State holder
```
AuthStatus: unknown | authenticated | unauthenticated
AuthUser: id, email, name, roles[], permissions[]
AuthState: status + user + isLoading + errorMessage
```

**TokenManager** (`token_manager.dart`)
- `SecureStorageService` ব্যবহার করে
- Access token ও refresh token save/read/clear করে

**SessionManager** (`session_manager.dart`)
- `ChangeNotifier` extend করে
- GoRouter এটা `refreshListenable` হিসেবে ব্যবহার করে, তাই auth state বদলালে route automatically refresh হয়
- `init()` → token আছে কিনা দেখে state সেট করে
- `setAuthenticated()`, `setUnauthenticated()`, `setLoading()`, `setError()`
- `onUnauthorized()` → 401 পেলে automatically logout

**AuthService** (`auth_service.dart`)
- `login()` → API call করে token save করে
- **Dev mode shortcut:** `admin@gctl.app / admin123` দিলে সরাসরি dummy token দিয়ে login হয়
- `logout()` → API call করে session clear করে
- `getCurrentUser()` → session-এ user না থাকলে API থেকে আনে

**AuthNotifier** — Riverpod StateNotifier, UI-এর সাথে bridge

---

## ৯. Network Layer

ফাইল: `lib/core/network/`

**ApiClient** (`api_client.dart`)
- Dio wrapper class
- `get()`, `post()`, `put()`, `patch()`, `delete()` — সব method আছে
- সব response `ApiResponse<T>` হিসেবে parse করে
- Error হলে `DioException` → `AppException`-এ convert করে

**তিনটি Interceptor:**

| Interceptor | কাজ |
|---|---|
| `AuthInterceptor` | প্রতিটি request-এ `Authorization: Bearer <token>` header যোগ করে |
| `LoggingInterceptor` | Request/Response log করে (dev-এ চালু) |
| `ErrorInterceptor` | 401 পেলে `onUnauthorized()` call করে |

**ApiResponse model:**
```dart
ApiResponse<T> {
  data: T?,
  message: String,
  success: bool,
  statusCode: int,
  meta: Map?
}
```

---

## ১০. Storage Layer

ফাইল: `lib/core/storage/`

তিন ধরনের storage:

**SecureStorage** (flutter_secure_storage)
- Android: `encryptedSharedPreferences` ব্যবহার করে
- Access token, Refresh token, User ID সংরক্ষণ করে
- Keystore/Keychain দ্বারা সুরক্ষিত

**HiveStorage** (Hive)
- তিনটি Box খোলে: `appBox`, `settingsBox`, `cacheBox`
- General key-value local storage
- App settings, cache data রাখার জন্য

**CacheManager** (In-Memory)
- TTL (Time To Live) সহ in-memory cache
- Default TTL: ৩০ মিনিট
- Expired হলে automatically remove হয়

---

## ১১. Error Handling

ফাইল: `lib/core/errors/`

দুই স্তরে error handle করা হয়:

**Exceptions** (throw করার জন্য):
```
AppException → NetworkException | ServerException | CacheException | AuthException | ValidationException
```

**Failures** (Dartz Either দিয়ে return করার জন্য):
```
Failure → ServerFailure | NetworkFailure | CacheFailure | AuthFailure | ValidationFailure | UnknownFailure
```

Pattern: Repository-তে `try/catch` করে `Exception` ধরে `Failure` return করা হয়।

---

## ১২. Permission System

ফাইল: `lib/shared/permissions/`

**তিনটি built-in role:**

| Role | ID | Permissions |
|---|---|---|
| Administrator | `admin` | `['*']` (সব কিছু) |
| Manager | `manager` | `['read', 'write', 'report']` |
| User | `user` | `['read']` |

**PermissionService:**
- `hasPermission('users:write')` → permission আছে কিনা check
- `hasRole('admin')` → role check
- `canRead('products')`, `canWrite('products')`, `canDelete('products')`
- `'*'` permission থাকলে সব কিছুতে access

**PermissionGuard Widget:**
```dart
PermissionGuard(
  policy: PermissionPolicy(requiredPermissions: ['users:write']),
  child: DeleteButton(),
  fallback: LockIcon(),
)
```

---

## ১৩. Theme System

ফাইল: `lib/app/theme/`

**Material 3** ব্যবহার করা হয়েছে। Light ও Dark দুটো theme আছে।

**AppColors:**
- Primary: `#1565C0` (Blue)
- Secondary: `#00897B` (Teal)
- Error: `#C62828` (Red)
- Success/Warning/Info আলাদা রঙ আছে
- Light ও Dark এর জন্য আলাদা background/surface/border color

**AppDimensions:** spacing, radius, button height, icon size — সব একটি জায়গা থেকে নেওয়া হয়।

**AppTypography:** Font family এবং TextTheme (light ও dark উভয়ের জন্য)।

---

## ১৪. Shared/Reusable Components (Shared Layer)

এই components গুলো সব ফিচারে বারবার reuse হয়:

### UI Components

| Component | ফাইল | কাজ | কোথায় use হয় |
|---|---|---|---|
| `AppButton` | `shared/components/buttons/` | Primary, Secondary, Outline, Text, Danger বাটন | LoginScreen, সব form |
| `AppCard` | `shared/components/cards/` | Title, subtitle, trailing সহ card | DashboardScreen |
| `AppTextField` | `shared/components/inputs/` | সাধারণ text input | LoginScreen |
| `AppPasswordField` | `shared/components/inputs/` | Password দেখানো/লুকানোর toggle | LoginScreen |
| `AppSearch` | `shared/components/inputs/` | Search input | UsersScreen |
| `AppDropdown` | `shared/components/inputs/` | Dropdown/Select | সব form-এ |
| `AppPagination` | `shared/components/pagination/` | Page navigation | UsersScreen |
| `AppTable` | `shared/tables/` | Sortable, striped data table | UsersScreen |
| `AppForm` | `shared/forms/` | Form wrapper with validation | LoginScreen |
| `AppDialog` | `shared/dialogs/` | Confirm/Alert dialog | সব ফিচারে |

### Layout Widgets

| Widget | কাজ |
|---|---|
| `AppShell` | Drawer + AppBar + Logout — সব authenticated screen-এর wrapper |
| `AppLoading` | Loading indicator |
| `AppEmpty` | Data না থাকলে empty state দেখায় |
| `AppErrorWidget` | Error state দেখায় |
| `FeaturePlaceholderScreen` | এখনো বানানো হয়নি এমন screen-এর placeholder |

### Base Models

| Model | কাজ |
|---|---|
| `BaseEntity` | সব entity class এটা extend করে, `id` ও Equatable পায় |
| `PaginationMeta` | page, pageSize, totalItems, totalPages |
| `ApiResponse<T>` | সব API response-এর wrapper |
| `PaginatedResponse<T>` | List response-এর wrapper |

---

## ১৫. Reuse Pattern — কোথায় কী বারবার ব্যবহার হয়

### GetIt Service Locator (`sl<T>()`)
**৭+ জায়গায়** ব্যবহার হয়:
- `app_router.dart` → `sl<SessionManager>()`
- `auth_guard.dart` → `sl<SessionManager>()`
- `network_module.dart` → `sl<AppConfig>()`, `sl<AppLogger>()`, `sl<SecureStorageService>()`
- `features_module.dart` → `sl<TokenManager>()`, `sl<ApiClient>()` ইত্যাদি
- `auth_notifier.dart` → `sl<AuthService>()`, `sl<SessionManager>()`
- `app_shell.dart` → `sl<AuthService>()`
- `permission_guard.dart` → `sl<PermissionService>()`

### AppShell (Navigation Layout)
**সব ৯টি authenticated screen** `ShellRoute`-এর মাধ্যমে `AppShell` দিয়ে wrap হয়।

### AppForm + AppButton
`LoginScreen`-এ `AppForm` ব্যবহার হয়, যার ভেতরে `AppButton` আছে।

### FormValidators
`LoginScreen`-এ email ও password validation-এ:
- `FormValidators.required`
- `FormValidators.email`
- `FormValidators.minLength`
- `FormValidators.combine` (একসাথে multiple validator চালাতে)

### AppDimensions
`AppButton`, `AppCard`, `DashboardScreen`, `AppForm` — সব জায়গায় `AppDimensions.spacingMd`, `AppDimensions.radiusLg` ইত্যাদি ব্যবহার হয়।

### Equatable
`AppException`, `ApiResponse`, `PaginatedResponse`, `AuthUser`, `AuthState`, `Failure`, `BaseEntity`, `PaginationMeta`, `AppRole` — সব value class-এ Equatable ব্যবহার হয় equality compare-এর জন্য।

### AppTable + AppSearch + AppPagination
`UsersScreen`-এ একসাথে তিনটি shared component ব্যবহার হয়। বাকি ফিচারগুলোতেও (Employees, Customers, Products ইত্যাদি) একইভাবে ব্যবহার করার জন্য তৈরি।

---

## ১৬. Localization

ফাইল: `lib/app/localization/`

- `AppLocalizationsDelegate` দিয়ে Flutter-এর built-in localization চালু করা হয়।
- `AppConfig`-এ `defaultLocale: 'en'` এবং `supportedLocales: ['en', 'bn']` আছে।
- Translation file রাখার জায়গা: `assets/l10n/`

---

## ১৭. Code Generation

এই প্যাকেজগুলো **build_runner** দিয়ে code generate করে:

| Package | কী generate করে |
|---|---|
| `freezed` | Immutable model, copyWith, equality |
| `json_serializable` | `fromJson()`, `toJson()` method |
| `riverpod_generator` | Riverpod provider boilerplate |

চালাতে:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## ১৮. Testing Structure

`test/` ফোল্ডারে প্রতিটি feature-এর জন্য ফোল্ডার তৈরি আছে:
```
test/
├── app/
├── core/
├── features/auth/, customers/, dashboard/, employees/ ...
└── shared/
```

বর্তমানে শুধু `widget_test.dart` আছে। ফোল্ডার structure ইতিমধ্যে ready, test লেখা হয়নি।

---

## ১৯. Android Setup

- Package: `com.gctl.gctl_apps`
- `MainActivity.kt` — standard Flutter MainActivity
- `AndroidManifest.xml` — `INTERNET` permission আছে
- Debug/Profile manifest আলাদা
- Kotlin দিয়ে native side লেখা

---

## ২০. Assets Structure

```
assets/
├── fonts/     ← Custom font (.gitkeep — এখনো ফাঁকা)
├── icons/     ← App icons (.gitkeep — এখনো ফাঁকা)
├── images/    ← Image assets (.gitkeep — এখনো ফাঁকা)
└── l10n/      ← Translation files (.gitkeep — এখনো ফাঁকা)
```

---

## ২১. সারসংক্ষেপ — Architecture Overview

```
┌─────────────────────────────────────┐
│           Presentation Layer        │
│   Screen → Riverpod Notifier/State  │
│         Shared Components           │
├─────────────────────────────────────┤
│            Domain Layer             │
│    UseCase → Repository (abstract)  │
│           Entity classes            │
├─────────────────────────────────────┤
│             Data Layer              │
│  Repository Impl → DataSource       │
│  Remote (API) / Local (Hive/Secure) │
├─────────────────────────────────────┤
│              Core Layer             │
│  Network (Dio) / Storage / Logger   │
│  Error Handling / Validators        │
├─────────────────────────────────────┤
│           App Infrastructure        │
│  DI (GetIt) / Router / Theme / Env  │
└─────────────────────────────────────┘
```

**মূল নীতি:**
- Clean Architecture — প্রতিটি layer আলাদা, নিচের layer উপরেরটা জানে না
- Feature-First — প্রতিটি ফিচার নিজের folder-এ complete
- Shared-First — বারবার লাগে এমন সবকিছু `shared/` বা `core/`-এ
- DI সর্বত্র — কোনো hard dependency নেই, সব `GetIt` দিয়ে inject করা
