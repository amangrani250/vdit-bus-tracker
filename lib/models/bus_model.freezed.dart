// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bus_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BusModel _$BusModelFromJson(Map<String, dynamic> json) {
  return _BusModel.fromJson(json);
}

/// @nodoc
mixin _$BusModel {
  String get id => throw _privateConstructorUsedError;
  String get busNumber => throw _privateConstructorUsedError;
  String? get registrationNo => throw _privateConstructorUsedError;
  int? get capacity => throw _privateConstructorUsedError;
  String? get model => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this BusModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BusModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BusModelCopyWith<BusModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BusModelCopyWith<$Res> {
  factory $BusModelCopyWith(BusModel value, $Res Function(BusModel) then) =
      _$BusModelCopyWithImpl<$Res, BusModel>;
  @useResult
  $Res call(
      {String id,
      String busNumber,
      String? registrationNo,
      int? capacity,
      String? model,
      bool isActive,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$BusModelCopyWithImpl<$Res, $Val extends BusModel>
    implements $BusModelCopyWith<$Res> {
  _$BusModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BusModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? busNumber = null,
    Object? registrationNo = freezed,
    Object? capacity = freezed,
    Object? model = freezed,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      busNumber: null == busNumber
          ? _value.busNumber
          : busNumber // ignore: cast_nullable_to_non_nullable
              as String,
      registrationNo: freezed == registrationNo
          ? _value.registrationNo
          : registrationNo // ignore: cast_nullable_to_non_nullable
              as String?,
      capacity: freezed == capacity
          ? _value.capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as int?,
      model: freezed == model
          ? _value.model
          : model // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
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
}

/// @nodoc
abstract class _$$BusModelImplCopyWith<$Res>
    implements $BusModelCopyWith<$Res> {
  factory _$$BusModelImplCopyWith(
          _$BusModelImpl value, $Res Function(_$BusModelImpl) then) =
      __$$BusModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String busNumber,
      String? registrationNo,
      int? capacity,
      String? model,
      bool isActive,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$BusModelImplCopyWithImpl<$Res>
    extends _$BusModelCopyWithImpl<$Res, _$BusModelImpl>
    implements _$$BusModelImplCopyWith<$Res> {
  __$$BusModelImplCopyWithImpl(
      _$BusModelImpl _value, $Res Function(_$BusModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of BusModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? busNumber = null,
    Object? registrationNo = freezed,
    Object? capacity = freezed,
    Object? model = freezed,
    Object? isActive = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$BusModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      busNumber: null == busNumber
          ? _value.busNumber
          : busNumber // ignore: cast_nullable_to_non_nullable
              as String,
      registrationNo: freezed == registrationNo
          ? _value.registrationNo
          : registrationNo // ignore: cast_nullable_to_non_nullable
              as String?,
      capacity: freezed == capacity
          ? _value.capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as int?,
      model: freezed == model
          ? _value.model
          : model // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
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
class _$BusModelImpl implements _BusModel {
  const _$BusModelImpl(
      {required this.id,
      required this.busNumber,
      this.registrationNo,
      this.capacity,
      this.model,
      this.isActive = true,
      this.createdAt,
      this.updatedAt});

  factory _$BusModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BusModelImplFromJson(json);

  @override
  final String id;
  @override
  final String busNumber;
  @override
  final String? registrationNo;
  @override
  final int? capacity;
  @override
  final String? model;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'BusModel(id: $id, busNumber: $busNumber, registrationNo: $registrationNo, capacity: $capacity, model: $model, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BusModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.busNumber, busNumber) ||
                other.busNumber == busNumber) &&
            (identical(other.registrationNo, registrationNo) ||
                other.registrationNo == registrationNo) &&
            (identical(other.capacity, capacity) ||
                other.capacity == capacity) &&
            (identical(other.model, model) || other.model == model) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, busNumber, registrationNo,
      capacity, model, isActive, createdAt, updatedAt);

  /// Create a copy of BusModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BusModelImplCopyWith<_$BusModelImpl> get copyWith =>
      __$$BusModelImplCopyWithImpl<_$BusModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BusModelImplToJson(
      this,
    );
  }
}

abstract class _BusModel implements BusModel {
  const factory _BusModel(
      {required final String id,
      required final String busNumber,
      final String? registrationNo,
      final int? capacity,
      final String? model,
      final bool isActive,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$BusModelImpl;

  factory _BusModel.fromJson(Map<String, dynamic> json) =
      _$BusModelImpl.fromJson;

  @override
  String get id;
  @override
  String get busNumber;
  @override
  String? get registrationNo;
  @override
  int? get capacity;
  @override
  String? get model;
  @override
  bool get isActive;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of BusModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BusModelImplCopyWith<_$BusModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
