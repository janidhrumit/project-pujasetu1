/// Application environment configuration and secrets decoupling.
class AppConfig {
  AppConfig._();

  static const String appName = 'PujaSetu';
  static const String appTagline = '“शुभ आरंभ, शुभ परिणाम”';

  /// Google OAuth Web Client ID.
  /// Configurable via `--dart-define=GOOGLE_WEB_CLIENT_ID=your_id`.
  /// Never put Google OAuth Client SECRETS in the client app!
  static const String googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue:
        '534389899931-gdafs5e6i13htbdk52r0t4669bjlvvj3.apps.googleusercontent.com',
  );

  /// API Base URL (if backend is configured via env)
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.pujasetu.com/v1',
  );

  /// WhatsApp Notification Service Proxy endpoint (Twilio/WATI backend gateway).
  /// Keeps all Twilio Auth Tokens and WATI API keys securely on the backend server.
  static const String whatsappBackendUrl = String.fromEnvironment(
    'WHATSAPP_BACKEND_URL',
    defaultValue: 'https://api.pujasetu.com/v1/whatsapp',
  );

  /// Geolocation search radius in Kilometers (default: 15 km).
  static const double defaultSearchRadiusKm = 15.0;

  /// Feature flags
  static const bool enableDummyDevFallbacks = bool.fromEnvironment(
    'ENABLE_DUMMY_DEV_FALLBACKS',
    defaultValue: true,
  );
}
