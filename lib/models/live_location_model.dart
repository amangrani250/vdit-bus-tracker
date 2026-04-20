// lib/models/live_location_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'live_location_model.freezed.dart';
part 'live_location_model.g.dart';

@freezed
class LiveLocationModel with _$LiveLocationModel {
  const factory LiveLocationModel({
    required String id,
    required String driverId,
    String? tripId,
    required double latitude,
    required double longitude,
    @Default(0.0) double speed,
    @Default(0.0) double heading,
    @Default(0.0) double accuracy,
    DateTime? timestamp,
  }) = _LiveLocationModel;

  factory LiveLocationModel.fromJson(Map<String, dynamic> json) =>
      _$LiveLocationModelFromJson(json);
}
