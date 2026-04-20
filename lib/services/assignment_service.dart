import '../core/constants/supabase_constants.dart';
import '../models/assignment_model.dart';
import '../models/stop_model.dart';
import 'supabase_service.dart';

class AssignmentService {
  final _client = SupabaseService.client;

  Future<AssignmentModel?> getActiveAssignment(String driverId) async {
    final response = await _client
        .from(SupabaseConstants.tableAssignments)
        .select('*, buses(*), routes(*)')
        .eq('driver_id', driverId)
        .eq('is_active', true)
        .maybeSingle();

    if (response == null) return null;
    return AssignmentModel.fromJson(response);
  }

  Future<List<StopModel>> getRouteStops(String routeId) async {
    final response = await _client
        .from(SupabaseConstants.tableStops)
        .select()
        .eq('route_id', routeId)
        .order('stop_name'); // Or order by some sequence if available

    return (response as List).map((e) => StopModel.fromJson(e)).toList();
  }

  Future<void> updateLocation(String driverId, double lat, double lng) async {
    await _client.from(SupabaseConstants.tableLiveLocations).insert({
      'driver_id': driverId,
      'latitude': lat,
      'longitude': lng,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  Stream<List<Map<String, dynamic>>> subscribeToLiveLocation(String driverId) {
    return _client
        .from(SupabaseConstants.tableLiveLocations)
        .stream(primaryKey: ['id'])
        .eq('driver_id', driverId)
        .order('timestamp', ascending: false)
        .limit(1);
  }
}
