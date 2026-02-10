import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// SCREENS
import 'package:pujasetu1/features/splash/presentation/splash_screen.dart';
import 'package:pujasetu1/features/auth/presentation/login_screen.dart';
import 'package:pujasetu1/features/auth/presentation/role_selection_screen.dart';

import 'package:pujasetu1/features/user/presentation/user_home_screen.dart';
import 'package:pujasetu1/features/user/presentation/pandit_list_screen.dart';
import 'package:pujasetu1/features/user/presentation/pandit_detail_screen.dart';
import 'package:pujasetu1/features/user/presentation/book_appointment_screen.dart';
import 'package:pujasetu1/features/user/presentation/booking_confirmation_screen.dart';
import 'package:pujasetu1/features/user/presentation/my_bookings_screen.dart';

import 'package:pujasetu1/features/pandit/presentation/pandit_dashboard_screen.dart';

/// MODELS
import 'package:pujasetu1/models/pandit.dart';
import 'package:pujasetu1/models/booking.dart';

/// ROUTES
import 'package:pujasetu1/core/constants/app_routes.dart';

/// ================= ROUTER =================

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  debugLogDiagnostics: true,

  routes: [
    /// ================= COMMON =================

    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),

    GoRoute(
      path: AppRoutes.roleSelection,
      builder: (context, state) => const RoleSelectionScreen(),
    ),

    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginScreen(),
    ),

    /// ================= USER =================

    GoRoute(
      path: AppRoutes.userHome,
      builder: (context, state) => const UserHomeScreen(),
    ),

    GoRoute(
      path: AppRoutes.panditList,
      builder: (context, state) => const PanditListScreen(),
    ),

    GoRoute(
      path: AppRoutes.panditDetail,
      builder: (context, state) {
        final pandit = state.extra as Pandit;
        return PanditDetailScreen(pandit: pandit);
      },
    ),

    GoRoute(
      path: AppRoutes.bookAppointment,
      builder: (context, state) {
        final pandit = state.extra as Pandit;
        return BookAppointmentScreen(pandit: pandit);
      },
    ),

    GoRoute(
      path: AppRoutes.bookingConfirmation,
      builder: (context, state) {
        final booking = state.extra as Booking;
        return BookingConfirmationScreen(booking: booking);
      },
    ),

    /// ✅ MY BOOKINGS (FIXED)
    GoRoute(
      path: AppRoutes.myBookings,
      builder: (context, state) => const MyBookingsScreen(),
    ),

    /// ================= PANDIT =================

    GoRoute(
      path: AppRoutes.panditDashboard,
      builder: (context, state) => const PanditDashboardScreen(),
    ),
  ],
);

/// ================= PROVIDER =================

final appRouterProvider = Provider<GoRouter>((ref) => appRouter);
