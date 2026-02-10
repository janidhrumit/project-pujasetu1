# PujaSetu – Pandit–Client Appointment App (Flutter)

PujaSetu is a Hindu-themed Pandit–Client appointment booking app built in Flutter with **dummy dynamic data** and a **backend-ready architecture**.  
It is Android-first, uses **Riverpod** for state management, **GoRouter** for routing, and is designed for easy future integration with REST / Firebase / Node.js backends.

## Tech Stack

- **Flutter** (latest stable, Dart >= 3.0)
- **State management**: `flutter_riverpod`
- **Routing**: `go_router`
- **Typography**: `google_fonts` (Manrope)

## Project Structure (lib/)

- `core/`
  - `constants/` – `app_routes.dart`, `app_strings.dart`
  - `widgets/` – shared widgets such as spiritual gradient background, Om animation, and primary button
- `theme/`
  - `app_theme.dart` – Hindu/Indian spiritual color palette, custom shadows, corners
- `models/`
  - `app_user.dart`, `user_role.dart`, `pandit.dart`, `booking.dart`, `availability_slot.dart`, `service_category.dart`
- `services/`
  - `auth_service.dart` – hardcoded credentials, role detection
  - `pandit_service.dart` – dummy Pandit data and editable name/photo
  - `booking_service.dart` – in-memory bookings list for User & Pandit views
  - `notification_service.dart` – stubbed methods for future push notifications
- `routes/`
  - `app_router.dart` – centralized route definitions & role-based navigation
- `features/`
  - `splash/` – animated splash with Om logo and mantra-style tagline
  - `auth/` – role selection + login with background animation and Om symbol
  - `user/` – User home, Pandit list/detail, booking flow, booking confirmation, bookings history, user profile
  - `pandit/` – Pandit dashboard, profile (editable UI), availability toggles, booked appointments

## Dummy Auth Logic

- **Pandit login**
  - Email: `pandit@test.com`
  - Password: `123456`
- **User login**
  - Email: `user@test.com`
  - Password: `123456`

Authentication is **not real** – it uses `AuthService` with hardcoded users and returns `AppUser` objects with `UserRole.user` or `UserRole.pandit`.  
After login, role is detected and the user is routed to:

- `UserRole.user` → User Home (`/user/home`)
- `UserRole.pandit` → Pandit Dashboard (`/pandit/dashboard`)

## Main Flows

- **Public**
  - Splash → Role Selection → Login
- **User**
  - Home (greeting, search, categories, featured Pandits)
  - Pandit List → Pandit Detail → Book Appointment
  - Booking Confirmation
  - My Bookings (history)
  - Profile
- **Pandit**
  - Dashboard (today/upcoming bookings, messages summary)
  - Profile (editable UI only, non-persistent)
  - Availability (weekday + time-slot toggles, in-memory)
  - Booked Appointments (client & pandit phone, address, status)

All data is **in memory**; closing the app resets it.

## Running the App

```bash
flutter pub get
flutter run
```

Make sure you have Flutter installed and configured on your machine. The app is Android-first but also runs on iOS/emulator where Flutter is supported.

## Assets

- Place Hindu / spiritual background and Pandit images under:
  - `assets/images/hindu_background.jpg`
  - `assets/images/pandit1.png`
  - `assets/images/pandit2.png`
  - `assets/images/pandit3.png`

You can replace these with your own images as long as the paths stay the same (or you update the code and `pubspec.yaml`).

## Backend-Ready Notes

- All data access goes through services in `services/`.
- You can replace implementations in `AuthService`, `PanditService`, `BookingService`, and `NotificationService` with real HTTP / Firebase calls without changing the UI.
- Routing is centralized in `app_router.dart` and role-based navigation is handled via Riverpod providers.

## Non-Goals Implemented

- No real payment integration
- No real authentication (only dummy credentials)
- Admin / notifications are prepared via service stubs only

