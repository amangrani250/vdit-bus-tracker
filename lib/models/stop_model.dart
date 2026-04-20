// lib/models/stop_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stop_model.freezed.dart';
part 'stop_model.g.dart';

@freezed
class StopModel with _$StopModel {
  const factory StopModel({
    required String id,
    required String routeId,
    required double latitude,
    required double longitude,
    required String stopName,
    required int stopOrder,
    DateTime? createdAt,
  }) = _StopModel;

  factory StopModel.fromJson(Map<String, dynamic> json) =>
      _$StopModelFromJson(json);
}
