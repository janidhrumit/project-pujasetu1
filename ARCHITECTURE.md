# PujaSetu Architecture Documentation

Welcome to the **PujaSetu** architectural documentation. This guide details the software architecture, design patterns, folder structure, state management, routing, error handling, session persistence, code generation, and testing guidelines for the PujaSetu application.

---

## Table of Contents
1. [Project Overview & Core Philosophy](#1-project-overview--core-philosophy)
2. [Folder Structure](#2-folder-structure)
3. [Clean Architecture Layers](#3-clean-architecture-layers)
4. [Data & Repository Layer](#4-data--repository-layer)
5. [Typed Error Handling (`Result<T>`)](#5-typed-error-handling-resultt)
6. [State Management (Riverpod)](#6-state-management-riverpod)
7. [Routing, Deep Linking & Auth Guards (GoRouter)](#7-routing-deep-linking--auth-guards-gorouter)
8. [Session Persistence & Storage](#8-session-persistence--storage)
9. [Configuration Decoupling (`AppConfig`)](#9-configuration-decoupling-appconfig)
10. [Code Generation (Freezed & json_serializable)](#10-code-generation-freezed--json_serializable)
11. [Testing Suite Structure & Execution](#11-testing-suite-structure--execution)
12. [Coding Standards & Best Practices](#12-coding-standards--best-practices)

---

## 1. Project Overview & Core Philosophy

**PujaSetu** is a multi-platform (Android, Web, iOS) Flutter application connecting Hindu devotees with qualified Pandits for sacred Vedic rituals, astrological consultations, and Dakshina offerings.

### Architectural Principles
- **Clean Architecture & Separation of Concerns**: Presentation, Domain/State, Repositories, and Data Sources/Services are strictly decoupled.
- **Fail-Safe Offline-First Hybrid**: Cloud Firestore serves as the primary persistent database with an automated local in-memory fallback cache to ensure that dev environments, tests, or offline users are never blocked.
- **Strict Role-Based Security**: Three primary roles (`UserRole.user` for devotees, `UserRole.pandit` for Vedic priests, and `UserRole.admin` for administrative operations).
- **Graceful Error Handling**: Methods return strongly-typed `Result<T>` sealed unions instead of throwing unhandled exceptions across architectural boundaries.

---

## 2. Folder Structure

```text
pujasetu1/
├── lib/
│   ├── core/
│   │   ├── config/              # Environment & OAuth config (AppConfig)
│   │   ├── constants/           # Route names, parameterized routes & path builders
│   │   ├── errors/              # Typed AppFailure, FailureType & Result<T> sealed union
│   │   ├── localization/        # Multi-language string catalogs (EN, HI, GU)
│   │   ├── router/              # GoRouter configuration & RouterNotifier auth guards
│   │   ├── storage/             # SessionStorage (SharedPreferences session persistence)
│   │   └── widgets/             # Reusable shared design system & Vedic UI components
│   ├── data/
│   │   └── repositories/        # Repository contracts & concrete implementations
│   ├── features/
│   │   ├── admin/               # Admin panel & Pandit approval screens
│   │   ├── auth/                # Login, role selection, auth controllers & state
│   │   ├── chat/                # Pandit–Client real-time messaging
│   │   ├── notifications/       # Push & in-app notification center
│   │   ├── panchang/            # Daily Hindu Panchang & auspicious Muhurat views
│   │   ├── pandit/              # Pandit dashboard, booking calendar, profile & dakshina
│   │   ├── splash/              # Animated Vedic splash screen
│   │   └── user/                # Devotee home, pandit discovery, booking & payment history
│   ├── models/                  # Domain entities & Freezed data classes
│   ├── services/                # Cloud Firestore, Firebase Auth, and local caches
│   ├── theme/                   # Saffron & gold spiritual design system (AppColors, AppTheme)
│   ├── firebase_options.dart    # Firebase environment initialization
│   └── main.dart                # Application entry point with ProviderScope & MaterialApp.router
├── test/
│   ├── integration/             # End-to-end booking & payment lifecycle integration tests
│   ├── unit/                    # Unit tests for models, repositories, controllers & router guards
│   └── widget/                  # Isolated widget tests for screens and core UI components
└── pubspec.yaml                 # Dependencies and build runners
```

---

## 3. Clean Architecture Layers

```mermaid
graph TD
    UI[Presentation Layer: Screens & Widgets] -->|watches/reads| Providers[State Management: Riverpod Notifiers]
    Providers -->|calls| Repositories[Data Layer: Repositories]
    Repositories -->|converts to Result<T>| Services[Data Sources: Firestore, Auth, SharedPreferences]
    Services --> Cloud[Firebase Cloud / Local Cache]
```

1. **Presentation Layer (`features/*/presentation/`)**:
   - Contains Flutter UI widgets and decomposed view modules (e.g. `payment_summary_header.dart`, `user_payment_tile.dart`, `profile_photo_selector.dart`).
   - ConsumerWidgets observe state via `ref.watch()` and trigger actions via `ref.read()`.

2. **State Management Layer (`features/*/providers/`)**:
   - Riverpod `StateNotifier` / `Provider` instances manage view state (e.g. `authControllerProvider`, `panditListProvider`, `userBookingsProvider`).
   - Responsible for calling repositories and updating UI state.

3. **Data & Repository Layer (`lib/data/repositories/`)**:
   - Defines clean domain interfaces (`AuthRepository`, `PanditRepository`, `BookingRepository`, `PaymentRepository`, `UserRepository`).
   - Implements abstractions that encapsulate Firebase, REST, or local storage.
   - Maps errors into typed `AppFailure` objects and returns `Result<T>`.

4. **Data Sources & Services (`lib/services/`, `lib/core/storage/`)**:
   - `AuthService`: Firebase Authentication and Google Sign-In.
   - `PanditService`: Cloud Firestore `pandits` collection with default seed fallback.
   - `BookingService`: Cloud Firestore `bookings` collection with local cache.
   - `PaymentService`: Dakshina payment processor and ledger.
   - `SessionStorage`: Local persistence of authenticated user profile via `SharedPreferences`.

---

## 4. Data & Repository Layer

All operations crossing network or storage boundaries are governed by Repository interfaces.

### Example: Booking Repository Contract

```dart
abstract class BookingRepository {
  Future<Result<Booking>> createBooking({
    required Pandit pandit,
    required AppUser client,
    required String service,
    required DateTime dateTime,
    required String address,
    required String clientPhone,
    double? latitude,
    double? longitude,
    String? messageForPandit,
    String? samagriBy,
  });

  Future<Result<List<Booking>>> getUserBookings(String userId);
  Future<Result<List<Booking>>> getPanditBookings(String panditId);
  Future<Result<void>> updateBookingStatus(String bookingId, BookingStatus newStatus);
  Future<Result<Booking>> getBookingById(String id);
}
```

---

## 5. Typed Error Handling (`Result<T>`)

Instead of unchecked runtime exceptions, the application uses a functional `Result<T>` pattern.

```dart
// Location: lib/core/errors/result.dart
sealed class Result<T> {
  const Result();
  const factory Result.success(T data) = Success<T>;
  const factory Result.failure(AppFailure failure) = Failure<T>;

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;
  T? get dataOrNull => (this is Success<T>) ? (this as Success<T>).data : null;
  AppFailure? get failureOrNull => (this is Failure<T>) ? (this as Failure<T>).failure : null;
}
```

### Typed Failures
`AppFailure` contains user-friendly error messages and classifies issues into `FailureType`:
- `FailureType.network` (Connection timeouts, offline states)
- `FailureType.auth` (Invalid credentials, session expiration)
- `FailureType.server` (Firestore/Firebase errors)
- `FailureType.validation` (Malformed forms, empty passwords)
- `FailureType.notFound` (Missing Pandit ID or booking ID)

---

## 6. State Management (Riverpod)

We use **Riverpod 2.x** with explicit `Provider` and `StateNotifierProvider` instances.

### Authentication Controller & Session Restore

```dart
final authControllerProvider = StateNotifierProvider<AuthController, AuthState>((ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  return AuthController(authRepository);
});
```

On application bootstrap, `AuthController.restoreSession()` queries `SessionStorage` to verify if a user was previously logged in. If valid credentials or session data exist, the user is authenticated instantly without requiring re-login.

---

## 7. Routing, Deep Linking & Auth Guards (GoRouter)

Routing is managed via **GoRouter** with centralized route constants in `AppRoutes`.

### Parameterized Routes & Deep Linking
Each detail screen supports both in-memory routing (`state.extra`) and parameterized URL paths (`:id`) with fallback ID lookup:
- Devotee Pandit Detail: `/pandit-detail/:id` (via `AppRoutes.panditDetailPath(id)`)
- Booking Flow: `/book-appointment/:id`
- Booking Confirmation: `/booking-confirmation/:id`
- Chat Room: `/chat-detail/:id`

### Route Protection & Auth Guard
`RouterNotifier` implements `Listenable` and listens directly to `authControllerProvider`:
- **Unauthenticated Users**: Attempting to access `/pandit-dashboard`, `/my-bookings`, or `/user-home` triggers an automatic redirect to `/login`.
- **Role Enforcement**:
  - Devotees (`UserRole.user`) attempting to access Pandit routes (`/pandit-dashboard`, `/edit-pandit-profile`) are redirected to `/user-home`.
  - Pandits (`UserRole.pandit`) attempting to access `/admin-panel` are redirected to `/pandit-dashboard`.
  - Already-authenticated users accessing `/login` or `/role-selection` are redirected straight to their respective home dashboard.

---

## 8. Session Persistence & Storage

- **Class**: `SessionStorage` (`lib/core/storage/session_storage.dart`)
- **Backing Mechanism**: `SharedPreferences`
- **Stored Data**:
  - `pujasetu_user_session`: Complete serialized JSON representing the `AppUser` model.
  - `pujasetu_selected_role`: Active role (`user`, `pandit`, or `admin`).
  - `pujasetu_app_locale`: Preferred language code (`en`, `hi`, `gu`).

---

## 9. Configuration Decoupling (`AppConfig`)

Environment variables and third-party keys are decoupled from code and read securely:

```dart
// Location: lib/core/config/app_config.dart
class AppConfig {
  static const String googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue: '785197825026-6l4j44k6i6v92rve88003f478hftv1v7.apps.googleusercontent.com',
  );
}
```

To compile or run with custom credentials:
```bash
flutter run --dart-define=GOOGLE_WEB_CLIENT_ID=your-client-id.apps.googleusercontent.com
```

---

## 10. Code Generation (Freezed & json_serializable)

Core models utilize **Freezed** and **json_serializable** for immutability, copyWith methods, equality checks, and JSON parsing.

### How to Regenerate Models
Run build_runner whenever model classes annotated with `@freezed` or `@JsonSerializable()` are modified:
```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## 11. Testing Suite Structure & Execution

The test suite is structured following professional Flutter guidelines:

```text
test/
├── unit/
│   ├── controllers/
│   │   └── auth_controller_test.dart       # StateNotifier login, logout, and session checks
│   ├── models/
│   │   ├── app_user_test.dart              # Serialization & Freezed copyWith
│   │   ├── pandit_test.dart                # Pandit model serialization
│   │   └── payment_test.dart               # DakshinaPayment model checks
│   ├── repositories/
│   │   ├── auth_repository_test.dart       # Auth validations and session persistence
│   │   ├── booking_repository_test.dart    # Booking lifecycle via repository
│   │   └── payment_repository_test.dart    # Transaction recording and validations
│   └── router/
│       └── auth_guard_test.dart            # GoRouter redirect role & auth validations
├── widget/
│   ├── screens/
│   │   ├── role_selection_screen_test.dart # Responsive UI & overflow checks
│   │   └── splash_screen_test.dart         # Splash brand title & tagline rendering
│   └── widgets/
│       └── primary_button_test.dart        # Sacred primary button states & tap handlers
├── integration/
│   └── booking_flow_test.dart              # End-to-end user booking & dakshina flow
└── widget_test.dart                        # Application smoke test
```

### Running Tests
To run all tests:
```bash
flutter test
```

To run a specific test suite:
```bash
flutter test test/integration/booking_flow_test.dart
flutter test test/unit/router/auth_guard_test.dart
```

To run static analysis:
```bash
flutter analyze
```

---

## 12. Coding Standards & Best Practices

1. **No Broken Imports**: Always use `package:pujasetu1/...` imports for shared packages, theme tokens, and data models to prevent relative directory path mismatch.
2. **Decompose Large Screens**: Any screen exceeding 400 lines should be split into focused sub-widgets placed under a `widgets/` subdirectory within that feature.
3. **Immutability**: Declare model properties as `final` and construct instances with `const` wherever feasible.
4. **Platform Compatibility**: All UI screens and modals must support both mobile (Android/iOS) and desktop/web viewports without overflow using scrollable containers and flex layouts.
