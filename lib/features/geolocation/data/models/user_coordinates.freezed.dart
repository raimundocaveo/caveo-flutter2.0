// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_coordinates.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserCoordinates _$UserCoordinatesFromJson(Map<String, dynamic> json) {
  return _UserCoordinates.fromJson(json);
}

/// @nodoc
mixin _$UserCoordinates {
  double get latitude => throw _privateConstructorUsedError;
  set latitude(double value) => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  set longitude(double value) => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserCoordinatesCopyWith<UserCoordinates> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCoordinatesCopyWith<$Res> {
  factory $UserCoordinatesCopyWith(
          UserCoordinates value, $Res Function(UserCoordinates) then) =
      _$UserCoordinatesCopyWithImpl<$Res, UserCoordinates>;
  @useResult
  $Res call({double latitude, double longitude});
}

/// @nodoc
class _$UserCoordinatesCopyWithImpl<$Res, $Val extends UserCoordinates>
    implements $UserCoordinatesCopyWith<$Res> {
  _$UserCoordinatesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserCoordinatesImplCopyWith<$Res>
    implements $UserCoordinatesCopyWith<$Res> {
  factory _$$UserCoordinatesImplCopyWith(_$UserCoordinatesImpl value,
          $Res Function(_$UserCoordinatesImpl) then) =
      __$$UserCoordinatesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double latitude, double longitude});
}

/// @nodoc
class __$$UserCoordinatesImplCopyWithImpl<$Res>
    extends _$UserCoordinatesCopyWithImpl<$Res, _$UserCoordinatesImpl>
    implements _$$UserCoordinatesImplCopyWith<$Res> {
  __$$UserCoordinatesImplCopyWithImpl(
      _$UserCoordinatesImpl _value, $Res Function(_$UserCoordinatesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
  }) {
    return _then(_$UserCoordinatesImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserCoordinatesImpl implements _UserCoordinates {
  _$UserCoordinatesImpl({required this.latitude, required this.longitude});

  factory _$UserCoordinatesImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserCoordinatesImplFromJson(json);

  @override
  double latitude;
  @override
  double longitude;

  @override
  String toString() {
    return 'UserCoordinates(latitude: $latitude, longitude: $longitude)';
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserCoordinatesImplCopyWith<_$UserCoordinatesImpl> get copyWith =>
      __$$UserCoordinatesImplCopyWithImpl<_$UserCoordinatesImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserCoordinatesImplToJson(
      this,
    );
  }
}

abstract class _UserCoordinates implements UserCoordinates {
  factory _UserCoordinates(
      {required double latitude,
      required double longitude}) = _$UserCoordinatesImpl;

  factory _UserCoordinates.fromJson(Map<String, dynamic> json) =
      _$UserCoordinatesImpl.fromJson;

  @override
  double get latitude;
  set latitude(double value);
  @override
  double get longitude;
  set longitude(double value);
  @override
  @JsonKey(ignore: true)
  _$$UserCoordinatesImplCopyWith<_$UserCoordinatesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
