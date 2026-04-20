// lib/models/driver_profile_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'driver_profile_model.freezed.dart';
part 'driver_profile_model.g.dart';

@freezed
class DriverProfileModel with _$DriverProfileModel {
  const factory DriverProfileModel({
    required String id,
    required String userId,
    required String fullName,
    String? phoneNumber,
    String? licenseNumber,
    @Default('active') String status,
    String? address,
    String? profilePhoto,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _DriverProfileModel;

  factory DriverProfileModel.fromJson(Map<String, dynamic> json) =>
      _$DriverProfileModelFromJson(json);
}
