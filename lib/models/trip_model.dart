// lib/models/trip_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_model.freezed.dart';
part 'trip_model.g.dart';

@freezed
class TripModel with _$TripModel {
  const factory TripModel({
    required String id,
    String? assignmentId,
    String? driverId,
    String? busId,
    String? routeId,
    @Default('not_started') String status,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? createdAt,
  }) = _TripModel;

  factory TripModel.fromJson(Map<String, dynamic> json) =>
      _$TripModelFromJson(json);
}
