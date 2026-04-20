// lib/models/assignment_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

import 'bus_model.dart';
import 'route_model.dart';

part 'assignment_model.freezed.dart';
part 'assignment_model.g.dart';

@freezed
class AssignmentModel with _$AssignmentModel {
  const factory AssignmentModel({
    required String id,
    String? driverId,
    String? busId,
    String? routeId,
    DateTime? scheduleTime,
    @Default(true) bool isActive,
    String? createdBy,
    // Joined data
    BusModel? buses,
    RouteModel? routes,
    // Legacy fields for convenience
    String? driverName,
    String? busNumber,
    String? routeName,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _AssignmentModel;

  factory AssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$AssignmentModelFromJson(json);
}
