// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'digital_certificate_place.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DigitalCertificatePlace _$DigitalCertificatePlaceFromJson(
    Map<String, dynamic> json) {
  return _DigitalCertificatePlace.fromJson(json);
}

/// @nodoc
mixin _$DigitalCertificatePlace {
  int get id => throw _privateConstructorUsedError;
  set id(int value) => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  set address(String value) => throw _privateConstructorUsedError;
  String? get distance => throw _privateConstructorUsedError;
  set distance(String? value) => throw _privateConstructorUsedError;
  bool get isRecommended => throw _privateConstructorUsedError;
  set isRecommended(bool value) => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DigitalCertificatePlaceCopyWith<DigitalCertificatePlace> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DigitalCertificatePlaceCopyWith<$Res> {
  factory $DigitalCertificatePlaceCopyWith(DigitalCertificatePlace value,
          $Res Function(DigitalCertificatePlace) then) =
      _$DigitalCertificatePlaceCopyWithImpl<$Res, DigitalCertificatePlace>;
  @useResult
  $Res call({int id, String address, String? distance, bool isRecommended});
}

/// @nodoc
class _$DigitalCertificatePlaceCopyWithImpl<$Res,
        $Val extends DigitalCertificatePlace>
    implements $DigitalCertificatePlaceCopyWith<$Res> {
  _$DigitalCertificatePlaceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? address = null,
    Object? distance = freezed,
    Object? isRecommended = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      distance: freezed == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as String?,
      isRecommended: null == isRecommended
          ? _value.isRecommended
          : isRecommended // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DigitalCertificatePlaceImplCopyWith<$Res>
    implements $DigitalCertificatePlaceCopyWith<$Res> {
  factory _$$DigitalCertificatePlaceImplCopyWith(
          _$DigitalCertificatePlaceImpl value,
          $Res Function(_$DigitalCertificatePlaceImpl) then) =
      __$$DigitalCertificatePlaceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String address, String? distance, bool isRecommended});
}

/// @nodoc
class __$$DigitalCertificatePlaceImplCopyWithImpl<$Res>
    extends _$DigitalCertificatePlaceCopyWithImpl<$Res,
        _$DigitalCertificatePlaceImpl>
    implements _$$DigitalCertificatePlaceImplCopyWith<$Res> {
  __$$DigitalCertificatePlaceImplCopyWithImpl(
      _$DigitalCertificatePlaceImpl _value,
      $Res Function(_$DigitalCertificatePlaceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? address = null,
    Object? distance = freezed,
    Object? isRecommended = null,
  }) {
    return _then(_$DigitalCertificatePlaceImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      distance: freezed == distance
          ? _value.distance
          : distance // ignore: cast_nullable_to_non_nullable
              as String?,
      isRecommended: null == isRecommended
          ? _value.isRecommended
          : isRecommended // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DigitalCertificatePlaceImpl implements _DigitalCertificatePlace {
  _$DigitalCertificatePlaceImpl(
      {required this.id,
      required this.address,
      this.distance,
      this.isRecommended = false});

  factory _$DigitalCertificatePlaceImpl.fromJson(Map<String, dynamic> json) =>
      _$$DigitalCertificatePlaceImplFromJson(json);

  @override
  int id;
  @override
  String address;
  @override
  String? distance;
  @override
  @JsonKey()
  bool isRecommended;

  @override
  String toString() {
    return 'DigitalCertificatePlace(id: $id, address: $address, distance: $distance, isRecommended: $isRecommended)';
  }

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DigitalCertificatePlaceImplCopyWith<_$DigitalCertificatePlaceImpl>
      get copyWith => __$$DigitalCertificatePlaceImplCopyWithImpl<
          _$DigitalCertificatePlaceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DigitalCertificatePlaceImplToJson(
      this,
    );
  }
}

abstract class _DigitalCertificatePlace implements DigitalCertificatePlace {
  factory _DigitalCertificatePlace(
      {required int id,
      required String address,
      String? distance,
      bool isRecommended}) = _$DigitalCertificatePlaceImpl;

  factory _DigitalCertificatePlace.fromJson(Map<String, dynamic> json) =
      _$DigitalCertificatePlaceImpl.fromJson;

  @override
  int get id;
  set id(int value);
  @override
  String get address;
  set address(String value);
  @override
  String? get distance;
  set distance(String? value);
  @override
  bool get isRecommended;
  set isRecommended(bool value);
  @override
  @JsonKey(ignore: true)
  _$$DigitalCertificatePlaceImplCopyWith<_$DigitalCertificatePlaceImpl>
      get copyWith => throw _privateConstructorUsedError;
}
