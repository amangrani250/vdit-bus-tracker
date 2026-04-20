// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'live_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LiveLocationModelImpl _$$LiveLocationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LiveLocationModelImpl(
      id: json['id'] as String,
      driverId: json['driverId'] as String,
      tripId: json['tripId'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      speed: (json['speed'] as num?)?.toDouble() ?? 0.0,
      heading: (json['heading'] as num?)?.toDouble() ?? 0.0,
      accuracy: (json['accuracy'] as num?)?.toDouble() ?? 0.0,
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$LiveLocationModelImplToJson(
        _$LiveLocationModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'driverId': instance.driverId,
      'tripId': instance.tripId,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'speed': instance.speed,
      'heading': instance.heading,
      'accuracy': instance.accuracy,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
