// lib/models/route_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'stop_model.dart';

part 'route_model.freezed.dart';
part 'route_model.g.dart';

@freezed
class RouteModel with _$RouteModel {
  const factory RouteModel({
    required String id,
    required String name,
    String? description,
    @Default(true) bool isActive,
    @Default([]) List<StopModel> stops,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RouteModel;

  factory RouteModel.fromJson(Map<String, dynamic> json) =>
      _$RouteModelFromJson(json);
}
