import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// ================= SCREENS =================

import 'package:pujasetu1/features/splash/presentation/splash_screen.dart';
import 'package:pujasetu1/features/auth/presentation/login_screen.dart';
import 'package:pujasetu1/features/auth/presentation/role_selection_screen.dart';

import 'package:pujasetu1/features/user/presentation/user_home_screen.dart';
import 'package:pujasetu1/features/user/presentation/pandit_list_screen.dart';
import 'package:pujasetu1/features/user/presentation/pandit_detail_screen.dart';
import 'package:pujasetu1/features/user/presentation/book_appointment_screen.dart';
import 'package:pujasetu1/features/user/presentation/booking_confirmation_screen.dart';
import 'package:pujasetu1/features/user/presentation/my_bookings_screen.dart';
import 'package:pujasetu1/features/user/presentation/user_profile_screen.dart';

import 'package:pujasetu1/features/pandit/presentation/pandit_dashboard_screen.dart';
import 'package:pujasetu1/features/pandit/presentation/pandit_availability_screen.dart';
import 'package:pujasetu1/features/pandit/presentation/pandit_booked_appointments_screen.dart'; // ✅ NEW

/// ================= MODELS =================

import 'package:pujasetu1/models/pandit.dart';
import 'package:pujasetu1/models/booking.dart';

/// ================= ROUTES CONST =================

import 'package:pujasetu1/core/constants/app_routes.dart';

/// ================= ROUTER =================

import 'package:pujasetu1/features/admin/presentation/admin_panel_screen.dart';
import 'package:pujasetu1/features/pandit/presentation/pandit_profile_screen.dart';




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

    GoRoute(
      path: AppRoutes.myBookings,
      builder: (context, state) => const MyBookingsScreen(),
    ),

    /// ================= ADMIN =================

    GoRoute(
      path: '/admin-panel',
      name: 'adminPanel',
      builder: (context, state) => const AdminPanelScreen(),
    ),


    /// ================= EXTRA USER =================

    GoRoute(
      path: '/user-profile',
      name: 'userProfile',
      builder: (context, state) => const UserProfileScreen(),
    ),

    /// ================= PANDIT =================

    GoRoute(
      path: '/pandit-profile',
      name: 'panditProfile',
      builder: (context, state) => const PanditProfileScreen(),
    ),


    GoRoute(
      path: AppRoutes.panditDashboard,
      builder: (context, state) => const PanditDashboardScreen(),
    ),

    GoRoute(
      path: '/pandit-availability',
      name: 'panditAvailability',
      builder: (context, state) => const PanditAvailabilityScreen(),
    ),

    GoRoute(
      path: AppRoutes.panditDetail,
      builder: (context, state) {
        final pandit = state.extra as Pandit?;
        if (pandit == null) {
          return const Scaffold(
            body: Center(child: Text('Pandit not found')),
          );
        }
        return PanditDetailScreen(pandit: pandit);
      },
    ),


    /// ✅ NEW (FIXED ERROR)
    GoRoute(
      path: '/pandit-booked-appointments',
      name: 'panditBookedAppointments',
      builder: (context, state) =>
      const PanditBookedAppointmentsScreen(),
    ),
  ],

);



/// ================= PROVIDER =================

final appRouterProvider = Provider<GoRouter>((ref) => appRouter);
