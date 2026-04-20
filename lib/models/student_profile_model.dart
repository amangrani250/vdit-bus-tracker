// lib/models/student_profile_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_profile_model.freezed.dart';
part 'student_profile_model.g.dart';

@freezed
class StudentProfileModel with _$StudentProfileModel {
  const factory StudentProfileModel({
    required String id,
    required String userId,
    required String usnId,
    String? fullName,
    String? phoneNumber,
    String? assignedRouteId,
    String? department,
    int? yearOfStudy,
    String? profilePhoto,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _StudentProfileModel;

  factory StudentProfileModel.fromJson(Map<String, dynamic> json) =>
      _$StudentProfileModelFromJson(json);
}
