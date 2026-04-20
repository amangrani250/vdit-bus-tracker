// lib/models/bus_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bus_model.freezed.dart';
part 'bus_model.g.dart';

@freezed
class BusModel with _$BusModel {
  const factory BusModel({
    required String id,
    required String busNumber,
    String? registrationNo,
    int? capacity,
    String? model,
    @Default(true) bool isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _BusModel;

  factory BusModel.fromJson(Map<String, dynamic> json) =>
      _$BusModelFromJson(json);
}
