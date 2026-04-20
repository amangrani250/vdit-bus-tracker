// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assignment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AssignmentModel _$AssignmentModelFromJson(Map<String, dynamic> json) {
  return _AssignmentModel.fromJson(json);
}

/// @nodoc
mixin _$AssignmentModel {
  String get id => throw _privateConstructorUsedError;
  String? get driverId => throw _privateConstructorUsedError;
  String? get busId => throw _privateConstructorUsedError;
  String? get routeId => throw _privateConstructorUsedError;
  DateTime? get scheduleTime => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  String? get createdBy => throw _privateConstructorUsedError; // Joined data
  BusModel? get buses => throw _privateConstructorUsedError;
  RouteModel? get routes =>
      throw _privateConstructorUsedError; // Legacy fields for convenience
  String? get driverName => throw _privateConstructorUsedError;
  String? get busNumber => throw _privateConstructorUsedError;
  String? get routeName => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this AssignmentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssignmentModelCopyWith<AssignmentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssignmentModelCopyWith<$Res> {
  factory $AssignmentModelCopyWith(
          AssignmentModel value, $Res Function(AssignmentModel) then) =
      _$AssignmentModelCopyWithImpl<$Res, AssignmentModel>;
  @useResult
  $Res call(
      {String id,
      String? driverId,
      String? busId,
      String? routeId,
      DateTime? scheduleTime,
      bool isActive,
      String? createdBy,
      BusModel? buses,
      RouteModel? routes,
      String? driverName,
      String? busNumber,
      String? routeName,
      DateTime? createdAt,
      DateTime? updatedAt});

  $BusModelCopyWith<$Res>? get buses;
  $RouteModelCopyWith<$Res>? get routes;
}

/// @nodoc
class _$AssignmentModelCopyWithImpl<$Res, $Val extends AssignmentModel>
    implements $AssignmentModelCopyWith<$Res> {
  _$AssignmentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = freezed,
    Object? busId = freezed,
    Object? routeId = freezed,
    Object? scheduleTime = freezed,
    Object? isActive = null,
    Object? createdBy = freezed,
    Object? buses = freezed,
    Object? routes = freezed,
    Object? driverName = freezed,
    Object? busNumber = freezed,
    Object? routeName = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: freezed == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String?,
      busId: freezed == busId
          ? _value.busId
          : busId // ignore: cast_nullable_to_non_nullable
              as String?,
      routeId: freezed == routeId
          ? _value.routeId
          : routeId // ignore: cast_nullable_to_non_nullable
              as String?,
      scheduleTime: freezed == scheduleTime
          ? _value.scheduleTime
          : scheduleTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      buses: freezed == buses
          ? _value.buses
          : buses // ignore: cast_nullable_to_non_nullable
              as BusModel?,
      routes: freezed == routes
          ? _value.routes
          : routes // ignore: cast_nullable_to_non_nullable
              as RouteModel?,
      driverName: freezed == driverName
          ? _value.driverName
          : driverName // ignore: cast_nullable_to_non_nullable
              as String?,
      busNumber: freezed == busNumber
          ? _value.busNumber
          : busNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      routeName: freezed == routeName
          ? _value.routeName
          : routeName // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  /// Create a copy of AssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BusModelCopyWith<$Res>? get buses {
    if (_value.buses == null) {
      return null;
    }

    return $BusModelCopyWith<$Res>(_value.buses!, (value) {
      return _then(_value.copyWith(buses: value) as $Val);
    });
  }

  /// Create a copy of AssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RouteModelCopyWith<$Res>? get routes {
    if (_value.routes == null) {
      return null;
    }

    return $RouteModelCopyWith<$Res>(_value.routes!, (value) {
      return _then(_value.copyWith(routes: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AssignmentModelImplCopyWith<$Res>
    implements $AssignmentModelCopyWith<$Res> {
  factory _$$AssignmentModelImplCopyWith(_$AssignmentModelImpl value,
          $Res Function(_$AssignmentModelImpl) then) =
      __$$AssignmentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? driverId,
      String? busId,
      String? routeId,
      DateTime? scheduleTime,
      bool isActive,
      String? createdBy,
      BusModel? buses,
      RouteModel? routes,
      String? driverName,
      String? busNumber,
      String? routeName,
      DateTime? createdAt,
      DateTime? updatedAt});

  @override
  $BusModelCopyWith<$Res>? get buses;
  @override
  $RouteModelCopyWith<$Res>? get routes;
}

/// @nodoc
class __$$AssignmentModelImplCopyWithImpl<$Res>
    extends _$AssignmentModelCopyWithImpl<$Res, _$AssignmentModelImpl>
    implements _$$AssignmentModelImplCopyWith<$Res> {
  __$$AssignmentModelImplCopyWithImpl(
      _$AssignmentModelImpl _value, $Res Function(_$AssignmentModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? driverId = freezed,
    Object? busId = freezed,
    Object? routeId = freezed,
    Object? scheduleTime = freezed,
    Object? isActive = null,
    Object? createdBy = freezed,
    Object? buses = freezed,
    Object? routes = freezed,
    Object? driverName = freezed,
    Object? busNumber = freezed,
    Object? routeName = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$AssignmentModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      driverId: freezed == driverId
          ? _value.driverId
          : driverId // ignore: cast_nullable_to_non_nullable
              as String?,
      busId: freezed == busId
          ? _value.busId
          : busId // ignore: cast_nullable_to_non_nullable
              as String?,
      routeId: freezed == routeId
          ? _value.routeId
          : routeId // ignore: cast_nullable_to_non_nullable
              as String?,
      scheduleTime: freezed == scheduleTime
          ? _value.scheduleTime
          : scheduleTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      buses: freezed == buses
          ? _value.buses
          : buses // ignore: cast_nullable_to_non_nullable
              as BusModel?,
      routes: freezed == routes
          ? _value.routes
          : routes // ignore: cast_nullable_to_non_nullable
              as RouteModel?,
      driverName: freezed == driverName
          ? _value.driverName
          : driverName // ignore: cast_nullable_to_non_nullable
              as String?,
      busNumber: freezed == busNumber
          ? _value.busNumber
          : busNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      routeName: freezed == routeName
          ? _value.routeName
          : routeName // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AssignmentModelImpl implements _AssignmentModel {
  const _$AssignmentModelImpl(
      {required this.id,
      this.driverId,
      this.busId,
      this.routeId,
      this.scheduleTime,
      this.isActive = true,
      this.createdBy,
      this.buses,
      this.routes,
      this.driverName,
      this.busNumber,
      this.routeName,
      this.createdAt,
      this.updatedAt});

  factory _$AssignmentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssignmentModelImplFromJson(json);

  @override
  final String id;
  @override
  final String? driverId;
  @override
  final String? busId;
  @override
  final String? routeId;
  @override
  final DateTime? scheduleTime;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final String? createdBy;
// Joined data
  @override
  final BusModel? buses;
  @override
  final RouteModel? routes;
// Legacy fields for convenience
  @override
  final String? driverName;
  @override
  final String? busNumber;
  @override
  final String? routeName;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'AssignmentModel(id: $id, driverId: $driverId, busId: $busId, routeId: $routeId, scheduleTime: $scheduleTime, isActive: $isActive, createdBy: $createdBy, buses: $buses, routes: $routes, driverName: $driverName, busNumber: $busNumber, routeName: $routeName, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssignmentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.busId, busId) || other.busId == busId) &&
            (identical(other.routeId, routeId) || other.routeId == routeId) &&
            (identical(other.scheduleTime, scheduleTime) ||
                other.scheduleTime == scheduleTime) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.buses, buses) || other.buses == buses) &&
            (identical(other.routes, routes) || other.routes == routes) &&
            (identical(other.driverName, driverName) ||
                other.driverName == driverName) &&
            (identical(other.busNumber, busNumber) ||
                other.busNumber == busNumber) &&
            (identical(other.routeName, routeName) ||
                other.routeName == routeName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      driverId,
      busId,
      routeId,
      scheduleTime,
      isActive,
      createdBy,
      buses,
      routes,
      driverName,
      busNumber,
      routeName,
      createdAt,
      updatedAt);

  /// Create a copy of AssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssignmentModelImplCopyWith<_$AssignmentModelImpl> get copyWith =>
      __$$AssignmentModelImplCopyWithImpl<_$AssignmentModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AssignmentModelImplToJson(
      this,
    );
  }
}

abstract class _AssignmentModel implements AssignmentModel {
  const factory _AssignmentModel(
      {required final String id,
      final String? driverId,
      final String? busId,
      final String? routeId,
      final DateTime? scheduleTime,
      final bool isActive,
      final String? createdBy,
      final BusModel? buses,
      final RouteModel? routes,
      final String? driverName,
      final String? busNumber,
      final String? routeName,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$AssignmentModelImpl;

  factory _AssignmentModel.fromJson(Map<String, dynamic> json) =
      _$AssignmentModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get driverId;
  @override
  String? get busId;
  @override
  String? get routeId;
  @override
  DateTime? get scheduleTime;
  @override
  bool get isActive;
  @override
  String? get createdBy; // Joined data
  @override
  BusModel? get buses;
  @override
  RouteModel? get routes; // Legacy fields for convenience
  @override
  String? get driverName;
  @override
  String? get busNumber;
  @override
  String? get routeName;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of AssignmentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssignmentModelImplCopyWith<_$AssignmentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
