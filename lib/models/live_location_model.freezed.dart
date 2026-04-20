// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live_location_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LiveLocationModel _$LiveLocationModelFromJson(Map<String, dynamic> json) {
  return _LiveLocationModel.fromJson(json);
}

/// @nodoc
mixin _$LiveLocationModel {
  String get id => throw _privateConstructorUsedError;
  String get driverId => throw _privateConstructorUsedError;
  String? get tripId => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  double get speed => throw _privateConstructorUsedError;
  double get heading => throw _privateConstructorUsedError;
  double get accuracy => throw _privateConstructorUsedError;
  DateTime? get timestamp => throw _privateConstructorUsedError;

  /// Serializes this LiveLocationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LiveLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LiveLocationModelCopyWith<LiveLocationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LiveLocationModelCopyWith<$Res> {
  factory $LiveLocationModelCopyWith(
          LiveLocationModel value, $Res Function(LiveLocationModel) then) =
      _$LiveLocationModelCopyWithImpl<$Res, LiveLocationModel>;
  @useResult
  $Res call(
      {String id,
      String driverId,
      String? tripId,
      double latitude,
      double longitude,
      double speed,
      double heading,
      double accuracy,
      DateTime? timestamp});
}

/// @nodoc
class _$LiveLocationModelCopyWithImpl<$Res, $Val extends LiveLocationModel>
    implements $LiveLocationModelCopyWith<$Res> {
  _$LiveLocationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LiveLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = null,
    Object? tripId = freezed,
    Object? latitude = null,
    Object? longitude = null,
    Object? speed = null,
    Object? heading = null,
    Object? accuracy = null,
    Object? timestamp = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: null == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String,
      tripId: freezed == tripId
          ? _value.tripId
          : tripId // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      speed: null == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double,
      heading: null == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double,
      accuracy: null == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LiveLocationModelImplCopyWith<$Res>
    implements $LiveLocationModelCopyWith<$Res> {
  factory _$$LiveLocationModelImplCopyWith(_$LiveLocationModelImpl value,
          $Res Function(_$LiveLocationModelImpl) then) =
      __$$LiveLocationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String driverId,
      String? tripId,
      double latitude,
      double longitude,
      double speed,
      double heading,
      double accuracy,
      DateTime? timestamp});
}

/// @nodoc
class __$$LiveLocationModelImplCopyWithImpl<$Res>
    extends _$LiveLocationModelCopyWithImpl<$Res, _$LiveLocationModelImpl>
    implements _$$LiveLocationModelImplCopyWith<$Res> {
  __$$LiveLocationModelImplCopyWithImpl(_$LiveLocationModelImpl _value,
      $Res Function(_$LiveLocationModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LiveLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = null,
    Object? tripId = freezed,
    Object? latitude = null,
    Object? longitude = null,
    Object? speed = null,
    Object? heading = null,
    Object? accuracy = null,
    Object? timestamp = freezed,
  }) {
    return _then(_$LiveLocationModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: null == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String,
      tripId: freezed == tripId
          ? _value.tripId
          : tripId // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      speed: null == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double,
      heading: null == heading
          ? _value.heading
          : heading // ignore: cast_nullable_to_non_nullable
              as double,
      accuracy: null == accuracy
          ? _value.accuracy
          : accuracy // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LiveLocationModelImpl implements _LiveLocationModel {
  const _$LiveLocationModelImpl(
      {required this.id,
      required this.driverId,
      this.tripId,
      required this.latitude,
      required this.longitude,
      this.speed = 0.0,
      this.heading = 0.0,
      this.accuracy = 0.0,
      this.timestamp});

  factory _$LiveLocationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LiveLocationModelImplFromJson(json);

  @override
  final String id;
  @override
  final String driverId;
  @override
  final String? tripId;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  @JsonKey()
  final double speed;
  @override
  @JsonKey()
  final double heading;
  @override
  @JsonKey()
  final double accuracy;
  @override
  final DateTime? timestamp;

  @override
  String toString() {
    return 'LiveLocationModel(id: $id, driverId: $driverId, tripId: $tripId, latitude: $latitude, longitude: $longitude, speed: $speed, heading: $heading, accuracy: $accuracy, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LiveLocationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.tripId, tripId) || other.tripId == tripId) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.speed, speed) || other.speed == speed) &&
            (identical(other.heading, heading) || other.heading == heading) &&
            (identical(other.accuracy, accuracy) ||
                other.accuracy == accuracy) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, driverId, tripId, latitude,
      longitude, speed, heading, accuracy, timestamp);

  /// Create a copy of LiveLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LiveLocationModelImplCopyWith<_$LiveLocationModelImpl> get copyWith =>
      __$$LiveLocationModelImplCopyWithImpl<_$LiveLocationModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LiveLocationModelImplToJson(
      this,
    );
  }
}

abstract class _LiveLocationModel implements LiveLocationModel {
  const factory _LiveLocationModel(
      {required final String id,
      required final String driverId,
      final String? tripId,
      required final double latitude,
      required final double longitude,
      final double speed,
      final double heading,
      final double accuracy,
      final DateTime? timestamp}) = _$LiveLocationModelImpl;

  factory _LiveLocationModel.fromJson(Map<String, dynamic> json) =
      _$LiveLocationModelImpl.fromJson;

  @override
  String get id;
  @override
  String get driverId;
  @override
  String? get tripId;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  double get speed;
  @override
  double get heading;
  @override
  double get accuracy;
  @override
  DateTime? get timestamp;

  /// Create a copy of LiveLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LiveLocationModelImplCopyWith<_$LiveLocationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
