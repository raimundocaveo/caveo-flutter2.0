// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'required_version_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RequiredVersionResponse _$RequiredVersionResponseFromJson(
    Map<String, dynamic> json) {
  return _RequiredVersionResponse.fromJson(json);
}

/// @nodoc
mixin _$RequiredVersionResponse {
  String get versionNumber => throw _privateConstructorUsedError;
  bool get isRequired => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RequiredVersionResponseCopyWith<RequiredVersionResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RequiredVersionResponseCopyWith<$Res> {
  factory $RequiredVersionResponseCopyWith(RequiredVersionResponse value,
          $Res Function(RequiredVersionResponse) then) =
      _$RequiredVersionResponseCopyWithImpl<$Res, RequiredVersionResponse>;
  @useResult
  $Res call({String versionNumber, bool isRequired});
}

/// @nodoc
class _$RequiredVersionResponseCopyWithImpl<$Res,
        $Val extends RequiredVersionResponse>
    implements $RequiredVersionResponseCopyWith<$Res> {
  _$RequiredVersionResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? versionNumber = null,
    Object? isRequired = null,
  }) {
    return _then(_value.copyWith(
      versionNumber: null == versionNumber
          ? _value.versionNumber
          : versionNumber // ignore: cast_nullable_to_non_nullable
              as String,
      isRequired: null == isRequired
          ? _value.isRequired
          : isRequired // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RequiredVersionResponseImplCopyWith<$Res>
    implements $RequiredVersionResponseCopyWith<$Res> {
  factory _$$RequiredVersionResponseImplCopyWith(
          _$RequiredVersionResponseImpl value,
          $Res Function(_$RequiredVersionResponseImpl) then) =
      __$$RequiredVersionResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String versionNumber, bool isRequired});
}

/// @nodoc
class __$$RequiredVersionResponseImplCopyWithImpl<$Res>
    extends _$RequiredVersionResponseCopyWithImpl<$Res,
        _$RequiredVersionResponseImpl>
    implements _$$RequiredVersionResponseImplCopyWith<$Res> {
  __$$RequiredVersionResponseImplCopyWithImpl(
      _$RequiredVersionResponseImpl _value,
      $Res Function(_$RequiredVersionResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? versionNumber = null,
    Object? isRequired = null,
  }) {
    return _then(_$RequiredVersionResponseImpl(
      versionNumber: null == versionNumber
          ? _value.versionNumber
          : versionNumber // ignore: cast_nullable_to_non_nullable
              as String,
      isRequired: null == isRequired
          ? _value.isRequired
          : isRequired // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RequiredVersionResponseImpl implements _RequiredVersionResponse {
  const _$RequiredVersionResponseImpl(
      {required this.versionNumber, required this.isRequired});

  factory _$RequiredVersionResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$RequiredVersionResponseImplFromJson(json);

  @override
  final String versionNumber;
  @override
  final bool isRequired;

  @override
  String toString() {
    return 'RequiredVersionResponse(versionNumber: $versionNumber, isRequired: $isRequired)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequiredVersionResponseImpl &&
            (identical(other.versionNumber, versionNumber) ||
                other.versionNumber == versionNumber) &&
            (identical(other.isRequired, isRequired) ||
                other.isRequired == isRequired));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, versionNumber, isRequired);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RequiredVersionResponseImplCopyWith<_$RequiredVersionResponseImpl>
      get copyWith => __$$RequiredVersionResponseImplCopyWithImpl<
          _$RequiredVersionResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RequiredVersionResponseImplToJson(
      this,
    );
  }
}

abstract class _RequiredVersionResponse implements RequiredVersionResponse {
  const factory _RequiredVersionResponse(
      {required final String versionNumber,
      required final bool isRequired}) = _$RequiredVersionResponseImpl;

  factory _RequiredVersionResponse.fromJson(Map<String, dynamic> json) =
      _$RequiredVersionResponseImpl.fromJson;

  @override
  String get versionNumber;
  @override
  bool get isRequired;
  @override
  @JsonKey(ignore: true)
  _$$RequiredVersionResponseImplCopyWith<_$RequiredVersionResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}
