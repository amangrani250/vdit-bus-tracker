// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AssignmentModelImpl _$$AssignmentModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AssignmentModelImpl(
      id: json['id'] as String,
      driverId: json['driverId'] as String?,
      busId: json['busId'] as String?,
      routeId: json['routeId'] as String?,
      scheduleTime: json['scheduleTime'] == null
          ? null
          : DateTime.parse(json['scheduleTime'] as String),
      isActive: json['isActive'] as bool? ?? true,
      createdBy: json['createdBy'] as String?,
      buses: json['buses'] == null
          ? null
          : BusModel.fromJson(json['buses'] as Map<String, dynamic>),
      routes: json['routes'] == null
          ? null
          : RouteModel.fromJson(json['routes'] as Map<String, dynamic>),
      driverName: json['driverName'] as String?,
      busNumber: json['busNumber'] as String?,
      routeName: json['routeName'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$AssignmentModelImplToJson(
        _$AssignmentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'driverId': instance.driverId,
      'busId': instance.busId,
      'routeId': instance.routeId,
      'scheduleTime': instance.scheduleTime?.toIso8601String(),
      'isActive': instance.isActive,
      'createdBy': instance.createdBy,
      'buses': instance.buses,
      'routes': instance.routes,
      'driverName': instance.driverName,
      'busNumber': instance.busNumber,
      'routeName': instance.routeName,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
