import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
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
import 'package:pujasetu1/features/pandit/presentation/pandit_booked_appointments_screen.dart';
import 'package:pujasetu1/features/pandit/address/edit_pandit_address_screen.dart';
import 'package:pujasetu1/features/panchang/presentation/panchang_detail_screen.dart';
import 'package:pujasetu1/features/admin/presentation/admin_panel_screen.dart';
import 'package:pujasetu1/features/admin/presentation/add_pandit_screen.dart';
import 'package:pujasetu1/features/pandit/presentation/pandit_profile_screen.dart';
import 'package:pujasetu1/features/pandit/presentation/edit_pandit_profile_screen.dart';
import 'package:pujasetu1/features/user/presentation/edit_user_profile_screen.dart';
import 'package:pujasetu1/features/user/presentation/user_payment_history_screen.dart';
import 'package:pujasetu1/features/pandit/presentation/pandit_payment_history_screen.dart';
import 'package:pujasetu1/features/notifications/presentation/notifications_screen.dart';
import 'package:pujasetu1/features/notifications/presentation/whatsapp_alerts_history_screen.dart';
import 'package:pujasetu1/features/chat/presentation/chat_list_screen.dart';
import 'package:pujasetu1/features/chat/presentation/chat_detail_screen.dart';

/// ================= ADVANCED FEATURES SCREENS =================
import 'package:pujasetu1/features/location/presentation/nearby_pandits_screen.dart';

/// ================= MODELS & SERVICES =================
import 'package:pujasetu1/models/pandit.dart';
import 'package:pujasetu1/models/booking.dart';
import 'package:pujasetu1/models/app_user.dart';
import 'package:pujasetu1/models/user_role.dart';
import 'package:pujasetu1/services/pandit_service.dart';
import 'package:pujasetu1/features/auth/providers/auth_providers.dart';

/// ================= ROUTES CONST =================
import 'package:pujasetu1/core/constants/app_routes.dart';

/// Custom Page builder to select fast transitions for web and native style for mobile
Page<dynamic> _buildPage(BuildContext context, GoRouterState state, Widget child) {
  if (kIsWeb) {
    return NoTransitionPage<void>(
      key: state.pageKey,
      child: child,
    );
  }
  return MaterialPage<void>(
    key: state.pageKey,
    child: child,
  );
}

/// Helper to resolve a Pandit object either from state.extra or via fallback ID lookup
Pandit _resolvePandit(GoRouterState state) {
  if (state.extra is Pandit) {
    return state.extra as Pandit;
  }
  final id = state.pathParameters['id'] ?? 'p1';
  return PanditService.defaultPandits.firstWhere(
    (p) => p.id == id,
    orElse: () => PanditService.defaultPandits.first,
  );
}

/// Helper to resolve a Booking object either from state.extra or fallback
Booking _resolveBooking(GoRouterState state) {
  if (state.extra is Booking) {
    return state.extra as Booking;
  }
  final id = state.pathParameters['id'] ?? 'booking_demo';
  final pandit = PanditService.defaultPandits.first;
  return Booking(
    id: id,
    pandit: pandit,
    client: const AppUser(
      id: '2',
      name: 'Devotee',
      email: 'user@test.com',
      phone: '8888888888',
      role: UserRole.user,
    ),
    service: 'Puja Ritual',
    dateTime: DateTime.now(),
    address: 'Bhavnagar, Gujarat',
    clientPhone: '8888888888',
    status: BookingStatus.confirmed,
  );
}

/// Listenable that triggers router re-evaluation when auth state changes
class RouterNotifier extends ChangeNotifier {
  final Ref _ref;

  RouterNotifier(this._ref) {
    _ref.listen<AuthState>(
      authControllerProvider,
      (_, __) => notifyListeners(),
    );
  }

  String? redirect(BuildContext context, GoRouterState state) {
    return checkRedirect(state.uri.path);
  }

  String? checkRedirect(String location) {
    final authState = _ref.read(authControllerProvider);

    final isPublic = location == AppRoutes.splash ||
        location == AppRoutes.roleSelection ||
        location == AppRoutes.login;

    // 1. Not authenticated
    if (!authState.isAuthenticated) {
      if (isPublic) return null;
      return AppRoutes.login;
    }

    // 2. Authenticated user
    final role = authState.user?.role ?? UserRole.user;

    // Prevent staying on login or role selection once authenticated
    if (location == AppRoutes.login || location == AppRoutes.roleSelection) {
      switch (role) {
        case UserRole.pandit:
          return AppRoutes.panditDashboard;
        case UserRole.admin:
          return AppRoutes.adminPanel;
        case UserRole.user:
          return AppRoutes.userHome;
      }
    }

    // Role-based route protection
    final isPanditOnlyRoute = location == AppRoutes.panditDashboard ||
        location == AppRoutes.panditAvailability ||
        location == AppRoutes.panditBookedAppointments ||
        location == AppRoutes.panditProfile ||
        location == AppRoutes.editPanditProfile ||
        location == AppRoutes.panditPaymentHistory ||
        location == AppRoutes.editPanditAddress;

    final isAdminOnlyRoute = location == AppRoutes.adminPanel ||
        location == AppRoutes.addPandit;

    if (role == UserRole.user) {
      if (isPanditOnlyRoute || isAdminOnlyRoute) {
        return AppRoutes.userHome;
      }
    } else if (role == UserRole.pandit) {
      if (isAdminOnlyRoute) {
        return AppRoutes.panditDashboard;
      }
    }

    return null;
  }
}

final routerNotifierProvider = Provider<RouterNotifier>((ref) {
  return RouterNotifier(ref);
});

final appRouterProvider = Provider<GoRouter>((ref) {
  final notifier = ref.watch(routerNotifierProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    refreshListenable: notifier,
    redirect: notifier.redirect,
    routes: [
      /// ================= COMMON =================
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const SplashScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.roleSelection,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const RoleSelectionScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const LoginScreen(),
        ),
      ),

      /// ================= USER =================
      GoRoute(
        path: AppRoutes.userHome,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const UserHomeScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.panditList,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const PanditListScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.panditDetail,
        pageBuilder: (context, state) {
          final pandit = _resolvePandit(state);
          return _buildPage(
            context,
            state,
            PanditDetailScreen(pandit: pandit),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.panditDetailParameterized,
        pageBuilder: (context, state) {
          final pandit = _resolvePandit(state);
          return _buildPage(
            context,
            state,
            PanditDetailScreen(pandit: pandit),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.bookAppointment,
        pageBuilder: (context, state) {
          final pandit = _resolvePandit(state);
          return _buildPage(
            context,
            state,
            BookAppointmentScreen(pandit: pandit),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.bookAppointmentParameterized,
        pageBuilder: (context, state) {
          final pandit = _resolvePandit(state);
          return _buildPage(
            context,
            state,
            BookAppointmentScreen(pandit: pandit),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.bookingConfirmation,
        pageBuilder: (context, state) {
          final booking = _resolveBooking(state);
          return _buildPage(
            context,
            state,
            BookingConfirmationScreen(booking: booking),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.bookingConfirmationParameterized,
        pageBuilder: (context, state) {
          final booking = _resolveBooking(state);
          return _buildPage(
            context,
            state,
            BookingConfirmationScreen(booking: booking),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.myBookings,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const MyBookingsScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.userProfile,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const UserProfileScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.editUserProfile,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const EditUserProfileScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.userPaymentHistory,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const UserPaymentHistoryScreen(),
        ),
      ),

      /// ================= PANDIT =================
      GoRoute(
        path: AppRoutes.panditProfile,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const PanditProfileScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.editPanditProfile,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const EditPanditProfileScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.panditPaymentHistory,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const PanditPaymentHistoryScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.panditDashboard,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const PanditDashboardScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.panditAvailability,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const PanditAvailabilityScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.editPanditAddress,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const EditPanditAddressScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.panditBookedAppointments,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const PanditBookedAppointmentsScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.panchang,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const PanchangDetailScreen(),
        ),
      ),

      /// ================= ADMIN =================
      GoRoute(
        path: AppRoutes.adminPanel,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const AdminPanelScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.addPandit,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const AddPanditScreen(),
        ),
      ),

      /// ================= NOTIFICATIONS & CHAT =================
      GoRoute(
        path: AppRoutes.notifications,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const NotificationsScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.chatList,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const ChatListScreen(),
        ),
      ),

      GoRoute(
        path: AppRoutes.chatDetail,
        pageBuilder: (context, state) {
          final extraMap = (state.extra as Map<String, dynamic>?) ?? {};
          return _buildPage(
            context,
            state,
            ChatDetailScreen(chatArgs: extraMap),
          );
        },
      ),

      GoRoute(
        path: AppRoutes.chatDetailParameterized,
        pageBuilder: (context, state) {
          final extraMap = (state.extra as Map<String, dynamic>?) ?? {
            'chatId': state.pathParameters['id'] ?? 'chat_demo',
          };
          return _buildPage(
            context,
            state,
            ChatDetailScreen(chatArgs: extraMap),
          );
        },
      ),

      /// ================= WHATSAPP ALERTS =================
      GoRoute(
        path: AppRoutes.whatsappAlerts,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const WhatsAppAlertsHistoryScreen(),
        ),
      ),

      /// ================= GEOLOCATION =================
      GoRoute(
        path: AppRoutes.nearbyPandits,
        pageBuilder: (context, state) => _buildPage(
          context,
          state,
          const NearbyPanditsScreen(),
        ),
      ),

    ],
  );
});
