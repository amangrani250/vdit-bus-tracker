// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bus_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BusModelImpl _$$BusModelImplFromJson(Map<String, dynamic> json) =>
    _$BusModelImpl(
      id: json['id'] as String,
      busNumber: json['busNumber'] as String,
      registrationNo: json['registrationNo'] as String?,
      capacity: (json['capacity'] as num?)?.toInt(),
      model: json['model'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$BusModelImplToJson(_$BusModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'busNumber': instance.busNumber,
      'registrationNo': instance.registrationNo,
      'capacity': instance.capacity,
      'model': instance.model,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
