// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentProfileModelImpl _$$StudentProfileModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StudentProfileModelImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      usnId: json['usnId'] as String,
      fullName: json['fullName'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      assignedRouteId: json['assignedRouteId'] as String?,
      department: json['department'] as String?,
      yearOfStudy: (json['yearOfStudy'] as num?)?.toInt(),
      profilePhoto: json['profilePhoto'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$StudentProfileModelImplToJson(
        _$StudentProfileModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'usnId': instance.usnId,
      'fullName': instance.fullName,
      'phoneNumber': instance.phoneNumber,
      'assignedRouteId': instance.assignedRouteId,
      'department': instance.department,
      'yearOfStudy': instance.yearOfStudy,
      'profilePhoto': instance.profilePhoto,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
