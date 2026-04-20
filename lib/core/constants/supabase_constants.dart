// lib/core/constants/supabase_constants.dart

class SupabaseConstants {
  SupabaseConstants._();

  // Table Names
  static const String tableUsers = 'users';
  static const String tableDriverProfiles = 'driver_profiles';
  static const String tableStudentProfiles = 'student_profiles';
  static const String tableBuses = 'buses';
  static const String tableRoutes = 'routes';
  static const String tableStops = 'stops';
  static const String tableAssignments = 'assignments';
  static const String tableLiveLocations = 'live_locations';
  static const String tableMessages = 'messages';

  // Realtime Channels
  static const String channelLiveLocations = 'live_locations';
  static const String channelMessages = 'messages';

  // Common Columns
  static const String colId = 'id';
  static const String colCreatedAt = 'created_at';
  static const String colUpdatedAt = 'updated_at';

  // Users Columns
  static const String colEmail = 'email';
  static const String colRole = 'role';
  static const String colFullName = 'full_name';
  static const String colIsActive = 'is_active';

  // Location Columns
  static const String colDriverId = 'driver_id';
  static const String colLatitude = 'latitude';
  static const String colLongitude = 'longitude';
  static const String colTimestamp = 'timestamp';

  // Student Profiles Columns
  static const String colUsnId = 'usn_id';
  static const String colAssignedRouteId = 'assigned_route_id';
}
