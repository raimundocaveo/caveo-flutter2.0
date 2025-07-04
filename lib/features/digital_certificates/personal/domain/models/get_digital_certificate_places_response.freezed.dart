// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_digital_certificate_places_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetDigitalCertificatePlacesResponse
    _$GetDigitalCertificatePlacesResponseFromJson(Map<String, dynamic> json) {
  return _GetDigitalCertificatePlacesResponse.fromJson(json);
}

/// @nodoc
mixin _$GetDigitalCertificatePlacesResponse {
  List<DigitalCertificatePlace> get places =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<DigitalCertificatePlace> places) success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<DigitalCertificatePlace> places)? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<DigitalCertificatePlace> places)? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetDigitalCertificatePlacesResponse value)
        success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetDigitalCertificatePlacesResponse value)? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetDigitalCertificatePlacesResponse value)? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GetDigitalCertificatePlacesResponseCopyWith<
          GetDigitalCertificatePlacesResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetDigitalCertificatePlacesResponseCopyWith<$Res> {
  factory $GetDigitalCertificatePlacesResponseCopyWith(
          GetDigitalCertificatePlacesResponse value,
          $Res Function(GetDigitalCertificatePlacesResponse) then) =
      _$GetDigitalCertificatePlacesResponseCopyWithImpl<$Res,
          GetDigitalCertificatePlacesResponse>;
  @useResult
  $Res call({List<DigitalCertificatePlace> places});
}

/// @nodoc
class _$GetDigitalCertificatePlacesResponseCopyWithImpl<$Res,
        $Val extends GetDigitalCertificatePlacesResponse>
    implements $GetDigitalCertificatePlacesResponseCopyWith<$Res> {
  _$GetDigitalCertificatePlacesResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? places = null,
  }) {
    return _then(_value.copyWith(
      places: null == places
          ? _value.places
          : places // ignore: cast_nullable_to_non_nullable
              as List<DigitalCertificatePlace>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetDigitalCertificatePlacesResponseImplCopyWith<$Res>
    implements $GetDigitalCertificatePlacesResponseCopyWith<$Res> {
  factory _$$GetDigitalCertificatePlacesResponseImplCopyWith(
          _$GetDigitalCertificatePlacesResponseImpl value,
          $Res Function(_$GetDigitalCertificatePlacesResponseImpl) then) =
      __$$GetDigitalCertificatePlacesResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<DigitalCertificatePlace> places});
}

/// @nodoc
class __$$GetDigitalCertificatePlacesResponseImplCopyWithImpl<$Res>
    extends _$GetDigitalCertificatePlacesResponseCopyWithImpl<$Res,
        _$GetDigitalCertificatePlacesResponseImpl>
    implements _$$GetDigitalCertificatePlacesResponseImplCopyWith<$Res> {
  __$$GetDigitalCertificatePlacesResponseImplCopyWithImpl(
      _$GetDigitalCertificatePlacesResponseImpl _value,
      $Res Function(_$GetDigitalCertificatePlacesResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? places = null,
  }) {
    return _then(_$GetDigitalCertificatePlacesResponseImpl(
      places: null == places
          ? _value._places
          : places // ignore: cast_nullable_to_non_nullable
              as List<DigitalCertificatePlace>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetDigitalCertificatePlacesResponseImpl
    implements _GetDigitalCertificatePlacesResponse {
  const _$GetDigitalCertificatePlacesResponseImpl(
      {required final List<DigitalCertificatePlace> places})
      : _places = places;

  factory _$GetDigitalCertificatePlacesResponseImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetDigitalCertificatePlacesResponseImplFromJson(json);

  final List<DigitalCertificatePlace> _places;
  @override
  List<DigitalCertificatePlace> get places {
    if (_places is EqualUnmodifiableListView) return _places;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_places);
  }

  @override
  String toString() {
    return 'GetDigitalCertificatePlacesResponse.success(places: $places)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetDigitalCertificatePlacesResponseImpl &&
            const DeepCollectionEquality().equals(other._places, _places));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_places));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GetDigitalCertificatePlacesResponseImplCopyWith<
          _$GetDigitalCertificatePlacesResponseImpl>
      get copyWith => __$$GetDigitalCertificatePlacesResponseImplCopyWithImpl<
          _$GetDigitalCertificatePlacesResponseImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<DigitalCertificatePlace> places) success,
  }) {
    return success(places);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<DigitalCertificatePlace> places)? success,
  }) {
    return success?.call(places);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<DigitalCertificatePlace> places)? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(places);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetDigitalCertificatePlacesResponse value)
        success,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetDigitalCertificatePlacesResponse value)? success,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetDigitalCertificatePlacesResponse value)? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$GetDigitalCertificatePlacesResponseImplToJson(
      this,
    );
  }
}

abstract class _GetDigitalCertificatePlacesResponse
    implements GetDigitalCertificatePlacesResponse {
  const factory _GetDigitalCertificatePlacesResponse(
          {required final List<DigitalCertificatePlace> places}) =
      _$GetDigitalCertificatePlacesResponseImpl;

  factory _GetDigitalCertificatePlacesResponse.fromJson(
          Map<String, dynamic> json) =
      _$GetDigitalCertificatePlacesResponseImpl.fromJson;

  @override
  List<DigitalCertificatePlace> get places;
  @override
  @JsonKey(ignore: true)
  _$$GetDigitalCertificatePlacesResponseImplCopyWith<
          _$GetDigitalCertificatePlacesResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
