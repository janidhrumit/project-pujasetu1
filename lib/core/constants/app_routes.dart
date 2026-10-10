/// Centralized Application Routes Constants
class AppRoutes {
  AppRoutes._();

  /// ================= COMMON =================
  static const String splash = '/';
  static const String roleSelection = '/role-selection';
  static const String login = '/login';

  /// ================= PANDIT =================
  static const String panditDashboard = '/pandit-dashboard';
  static const String panditProfile = '/pandit-profile';
  static const String editPanditProfile = '/edit-pandit-profile';
  static const String panditAvailability = '/pandit-availability';
  static const String panditBookedAppointments = '/pandit-booked-appointments';
  static const String panditPaymentHistory = '/pandit-payment-history';
  static const String editPanditAddress = '/edit-pandit-address';

  /// ================= ADMIN =================
  static const String adminPanel = '/admin-panel';
  static const String addPandit = '/add-pandit';

  /// ================= USER =================
  static const String userHome = '/user-home';
  static const String panditList = '/pandit-list';
  static const String panditDetail = '/pandit-detail';
  static const String panditDetailParameterized = '/pandit-detail/:id';

  static const String bookAppointment = '/book-appointment';
  static const String bookAppointmentParameterized = '/book-appointment/:id';

  static const String bookingConfirmation = '/booking-confirmation';
  static const String bookingConfirmationParameterized = '/booking-confirmation/:id';

  static const String myBookings = '/my-bookings';
  static const String userProfile = '/user-profile';
  static const String editUserProfile = '/edit-user-profile';
  static const String userPaymentHistory = '/user-payment-history';
  static const String panchang = '/panchang';

  /// ================= NOTIFICATIONS & CHAT =================
  static const String notifications = '/notifications';
  static const String chatList = '/chat-list';
  static const String chatDetail = '/chat-detail';
  static const String chatDetailParameterized = '/chat-detail/:id';
  static const String whatsappAlerts = '/whatsapp-alerts';

  /// ================= GEOLOCATION =================
  static const String nearbyPandits = '/nearby-pandits';

  /// Helper constructors for deep linking navigation
  static String panditDetailPath(String id) => '/pandit-detail/$id';
  static String bookAppointmentPath(String id) => '/book-appointment/$id';
  static String bookingConfirmationPath(String id) => '/booking-confirmation/$id';
  static String chatDetailPath(String id) => '/chat-detail/$id';
}
