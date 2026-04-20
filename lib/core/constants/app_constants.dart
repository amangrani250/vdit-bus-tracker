// lib/core/constants/app_constants.dart

class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Campus Bus';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Track your bus in real-time';

  // Supabase Config - Replace with your values
  static const String supabaseUrl = 'https://jbzroarglxuztqxcqxmc.supabase.co';
  static const String supabaseAnonKey =
      'sb_publishable_54KhLtVWbzOisvc9RojkJA_JbSag6f5';

  // Maps Settings (OSM)
  static const int locationUpdateInterval = 7000; // 7 seconds
  static const int locationUpdateIntervalBackground = 10000; // 10 seconds
  static const double defaultLatitude = 12.9716;
  static const double defaultLongitude = 77.5946;
  static const double defaultMapZoom = 14.0;
  static const double busNearStopRadiusMeters = 200.0;

  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 350);
  static const Duration animationSlow = Duration(milliseconds: 500);
  static const Duration splashDuration = Duration(milliseconds: 2500);

  // Storage Keys
  static const String keyUserRole = 'user_role';
  static const String keyUserId = 'user_id';
  static const String keyThemeMode = 'theme_mode';
  static const String keyOnboarded = 'onboarded';
  static const String keyFcmToken = 'fcm_token';

  // Pagination
  static const int pageSize = 20;
  static const int maxMessages = 100;

  // Timeouts
  static const Duration networkTimeout = Duration(seconds: 30);
  static const Duration locationTimeout = Duration(seconds: 10);

  // Error Messages
  static const String errorNetwork = 'No internet connection. Please retry.';
  static const String errorLocation =
      'Unable to get location. Check permissions.';
  static const String errorGeneral = 'Something went wrong. Please try again.';
  static const String errorSession = 'Session expired. Please login again.';

  // Roles
  static const String roleAdmin = 'admin';
  static const String roleDriver = 'driver';
  static const String roleStudent = 'student';

  // Trip Status
  static const String tripNotStarted = 'not_started';
  static const String tripActive = 'active';
  static const String tripCompleted = 'completed';

  // Message Types
  static const String messageDirect = 'direct';
  static const String messageBroadcast = 'broadcast';
}
