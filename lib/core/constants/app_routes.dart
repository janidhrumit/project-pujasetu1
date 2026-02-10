class AppRoutes {
  AppRoutes._(); // ✅ prevent instantiation

  /// ================= COMMON =================
  static const String splash = '/';
  static const String roleSelection = '/role-selection';
  static const String login = '/login';

  static const panditDashboard = '/pandit-dashboard';
  static const panditProfile = '/pandit-profile';
  static const panditAvailability = '/pandit-availability';
  static const panditBookedAppointments = '/pandit-booked-appointments';
  static const adminPanel = '/admin-panel';

  /// ================= USER =================
  static const String userHome = '/user-home';
  static const String panditList = '/pandit-list';
  static const String panditDetail = '/pandit-detail';

  static const String bookAppointment = '/book-appointment';
  static const String bookingConfirmation = '/booking-confirmation';

  static const String myBookings = '/my-bookings';
  static const String userProfile = '/user-profile';


}
