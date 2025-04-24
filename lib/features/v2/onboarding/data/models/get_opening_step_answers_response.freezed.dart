// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_opening_step_answers_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetOpeningStepAnswersResponse _$GetOpeningStepAnswersResponseFromJson(
    Map<String, dynamic> json) {
  return GetOpeningStepAnswersResponseSuccess.fromJson(json);
}

/// @nodoc
mixin _$GetOpeningStepAnswersResponse {
  PersonalInformation get personalInformation =>
      throw _privateConstructorUsedError;
  EnterpriseInformation get enterpriseInformation =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(PersonalInformation personalInformation,
            EnterpriseInformation enterpriseInformation)
        success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PersonalInformation personalInformation,
            EnterpriseInformation enterpriseInformation)?
        success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PersonalInformation personalInformation,
            EnterpriseInformation enterpriseInformation)?
        success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetOpeningStepAnswersResponseSuccess value)
        success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetOpeningStepAnswersResponseSuccess value)? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetOpeningStepAnswersResponseSuccess value)? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GetOpeningStepAnswersResponseCopyWith<GetOpeningStepAnswersResponse>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetOpeningStepAnswersResponseCopyWith<$Res> {
  factory $GetOpeningStepAnswersResponseCopyWith(
          GetOpeningStepAnswersResponse value,
          $Res Function(GetOpeningStepAnswersResponse) then) =
      _$GetOpeningStepAnswersResponseCopyWithImpl<$Res,
          GetOpeningStepAnswersResponse>;
  @useResult
  $Res call(
      {PersonalInformation personalInformation,
      EnterpriseInformation enterpriseInformation});

  $PersonalInformationCopyWith<$Res> get personalInformation;
  $EnterpriseInformationCopyWith<$Res> get enterpriseInformation;
}

/// @nodoc
class _$GetOpeningStepAnswersResponseCopyWithImpl<$Res,
        $Val extends GetOpeningStepAnswersResponse>
    implements $GetOpeningStepAnswersResponseCopyWith<$Res> {
  _$GetOpeningStepAnswersResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? personalInformation = null,
    Object? enterpriseInformation = null,
  }) {
    return _then(_value.copyWith(
      personalInformation: null == personalInformation
          ? _value.personalInformation
          : personalInformation // ignore: cast_nullable_to_non_nullable
              as PersonalInformation,
      enterpriseInformation: null == enterpriseInformation
          ? _value.enterpriseInformation
          : enterpriseInformation // ignore: cast_nullable_to_non_nullable
              as EnterpriseInformation,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PersonalInformationCopyWith<$Res> get personalInformation {
    return $PersonalInformationCopyWith<$Res>(_value.personalInformation,
        (value) {
      return _then(_value.copyWith(personalInformation: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $EnterpriseInformationCopyWith<$Res> get enterpriseInformation {
    return $EnterpriseInformationCopyWith<$Res>(_value.enterpriseInformation,
        (value) {
      return _then(_value.copyWith(enterpriseInformation: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$GetOpeningStepAnswersResponseSuccessImplCopyWith<$Res>
    implements $GetOpeningStepAnswersResponseCopyWith<$Res> {
  factory _$$GetOpeningStepAnswersResponseSuccessImplCopyWith(
          _$GetOpeningStepAnswersResponseSuccessImpl value,
          $Res Function(_$GetOpeningStepAnswersResponseSuccessImpl) then) =
      __$$GetOpeningStepAnswersResponseSuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {PersonalInformation personalInformation,
      EnterpriseInformation enterpriseInformation});

  @override
  $PersonalInformationCopyWith<$Res> get personalInformation;
  @override
  $EnterpriseInformationCopyWith<$Res> get enterpriseInformation;
}

/// @nodoc
class __$$GetOpeningStepAnswersResponseSuccessImplCopyWithImpl<$Res>
    extends _$GetOpeningStepAnswersResponseCopyWithImpl<$Res,
        _$GetOpeningStepAnswersResponseSuccessImpl>
    implements _$$GetOpeningStepAnswersResponseSuccessImplCopyWith<$Res> {
  __$$GetOpeningStepAnswersResponseSuccessImplCopyWithImpl(
      _$GetOpeningStepAnswersResponseSuccessImpl _value,
      $Res Function(_$GetOpeningStepAnswersResponseSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? personalInformation = null,
    Object? enterpriseInformation = null,
  }) {
    return _then(_$GetOpeningStepAnswersResponseSuccessImpl(
      personalInformation: null == personalInformation
          ? _value.personalInformation
          : personalInformation // ignore: cast_nullable_to_non_nullable
              as PersonalInformation,
      enterpriseInformation: null == enterpriseInformation
          ? _value.enterpriseInformation
          : enterpriseInformation // ignore: cast_nullable_to_non_nullable
              as EnterpriseInformation,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetOpeningStepAnswersResponseSuccessImpl
    implements GetOpeningStepAnswersResponseSuccess {
  const _$GetOpeningStepAnswersResponseSuccessImpl(
      {required this.personalInformation, required this.enterpriseInformation});

  factory _$GetOpeningStepAnswersResponseSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetOpeningStepAnswersResponseSuccessImplFromJson(json);

  @override
  final PersonalInformation personalInformation;
  @override
  final EnterpriseInformation enterpriseInformation;

  @override
  String toString() {
    return 'GetOpeningStepAnswersResponse.success(personalInformation: $personalInformation, enterpriseInformation: $enterpriseInformation)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetOpeningStepAnswersResponseSuccessImpl &&
            (identical(other.personalInformation, personalInformation) ||
                other.personalInformation == personalInformation) &&
            (identical(other.enterpriseInformation, enterpriseInformation) ||
                other.enterpriseInformation == enterpriseInformation));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, personalInformation, enterpriseInformation);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GetOpeningStepAnswersResponseSuccessImplCopyWith<
          _$GetOpeningStepAnswersResponseSuccessImpl>
      get copyWith => __$$GetOpeningStepAnswersResponseSuccessImplCopyWithImpl<
          _$GetOpeningStepAnswersResponseSuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(PersonalInformation personalInformation,
            EnterpriseInformation enterpriseInformation)
        success,
  }) {
    return success(personalInformation, enterpriseInformation);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(PersonalInformation personalInformation,
            EnterpriseInformation enterpriseInformation)?
        success,
  }) {
    return success?.call(personalInformation, enterpriseInformation);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(PersonalInformation personalInformation,
            EnterpriseInformation enterpriseInformation)?
        success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(personalInformation, enterpriseInformation);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetOpeningStepAnswersResponseSuccess value)
        success,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetOpeningStepAnswersResponseSuccess value)? success,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetOpeningStepAnswersResponseSuccess value)? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$GetOpeningStepAnswersResponseSuccessImplToJson(
      this,
    );
  }
}

abstract class GetOpeningStepAnswersResponseSuccess
    implements GetOpeningStepAnswersResponse {
  const factory GetOpeningStepAnswersResponseSuccess(
          {required final PersonalInformation personalInformation,
          required final EnterpriseInformation enterpriseInformation}) =
      _$GetOpeningStepAnswersResponseSuccessImpl;

  factory GetOpeningStepAnswersResponseSuccess.fromJson(
          Map<String, dynamic> json) =
      _$GetOpeningStepAnswersResponseSuccessImpl.fromJson;

  @override
  PersonalInformation get personalInformation;
  @override
  EnterpriseInformation get enterpriseInformation;
  @override
  @JsonKey(ignore: true)
  _$$GetOpeningStepAnswersResponseSuccessImplCopyWith<
          _$GetOpeningStepAnswersResponseSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PersonalInformation _$PersonalInformationFromJson(Map<String, dynamic> json) {
  return PersonalInformationSuccess.fromJson(json);
}

/// @nodoc
mixin _$PersonalInformation {
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PersonalInformationCopyWith<PersonalInformation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PersonalInformationCopyWith<$Res> {
  factory $PersonalInformationCopyWith(
          PersonalInformation value, $Res Function(PersonalInformation) then) =
      _$PersonalInformationCopyWithImpl<$Res, PersonalInformation>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class _$PersonalInformationCopyWithImpl<$Res, $Val extends PersonalInformation>
    implements $PersonalInformationCopyWith<$Res> {
  _$PersonalInformationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PersonalInformationSuccessImplCopyWith<$Res>
    implements $PersonalInformationCopyWith<$Res> {
  factory _$$PersonalInformationSuccessImplCopyWith(
          _$PersonalInformationSuccessImpl value,
          $Res Function(_$PersonalInformationSuccessImpl) then) =
      __$$PersonalInformationSuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$PersonalInformationSuccessImplCopyWithImpl<$Res>
    extends _$PersonalInformationCopyWithImpl<$Res,
        _$PersonalInformationSuccessImpl>
    implements _$$PersonalInformationSuccessImplCopyWith<$Res> {
  __$$PersonalInformationSuccessImplCopyWithImpl(
      _$PersonalInformationSuccessImpl _value,
      $Res Function(_$PersonalInformationSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_$PersonalInformationSuccessImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PersonalInformationSuccessImpl implements PersonalInformationSuccess {
  const _$PersonalInformationSuccessImpl({required this.name});

  factory _$PersonalInformationSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PersonalInformationSuccessImplFromJson(json);

  @override
  final String name;

  @override
  String toString() {
    return 'PersonalInformation(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalInformationSuccessImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PersonalInformationSuccessImplCopyWith<_$PersonalInformationSuccessImpl>
      get copyWith => __$$PersonalInformationSuccessImplCopyWithImpl<
          _$PersonalInformationSuccessImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PersonalInformationSuccessImplToJson(
      this,
    );
  }
}

abstract class PersonalInformationSuccess implements PersonalInformation {
  const factory PersonalInformationSuccess({required final String name}) =
      _$PersonalInformationSuccessImpl;

  factory PersonalInformationSuccess.fromJson(Map<String, dynamic> json) =
      _$PersonalInformationSuccessImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$PersonalInformationSuccessImplCopyWith<_$PersonalInformationSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

EnterpriseInformation _$EnterpriseInformationFromJson(
    Map<String, dynamic> json) {
  return EnterpriseInformationSuccess.fromJson(json);
}

/// @nodoc
mixin _$EnterpriseInformation {
  String get openingAddressState => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EnterpriseInformationCopyWith<EnterpriseInformation> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnterpriseInformationCopyWith<$Res> {
  factory $EnterpriseInformationCopyWith(EnterpriseInformation value,
          $Res Function(EnterpriseInformation) then) =
      _$EnterpriseInformationCopyWithImpl<$Res, EnterpriseInformation>;
  @useResult
  $Res call({String openingAddressState});
}

/// @nodoc
class _$EnterpriseInformationCopyWithImpl<$Res,
        $Val extends EnterpriseInformation>
    implements $EnterpriseInformationCopyWith<$Res> {
  _$EnterpriseInformationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? openingAddressState = null,
  }) {
    return _then(_value.copyWith(
      openingAddressState: null == openingAddressState
          ? _value.openingAddressState
          : openingAddressState // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EnterpriseInformationSuccessImplCopyWith<$Res>
    implements $EnterpriseInformationCopyWith<$Res> {
  factory _$$EnterpriseInformationSuccessImplCopyWith(
          _$EnterpriseInformationSuccessImpl value,
          $Res Function(_$EnterpriseInformationSuccessImpl) then) =
      __$$EnterpriseInformationSuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String openingAddressState});
}

/// @nodoc
class __$$EnterpriseInformationSuccessImplCopyWithImpl<$Res>
    extends _$EnterpriseInformationCopyWithImpl<$Res,
        _$EnterpriseInformationSuccessImpl>
    implements _$$EnterpriseInformationSuccessImplCopyWith<$Res> {
  __$$EnterpriseInformationSuccessImplCopyWithImpl(
      _$EnterpriseInformationSuccessImpl _value,
      $Res Function(_$EnterpriseInformationSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? openingAddressState = null,
  }) {
    return _then(_$EnterpriseInformationSuccessImpl(
      openingAddressState: null == openingAddressState
          ? _value.openingAddressState
          : openingAddressState // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EnterpriseInformationSuccessImpl
    implements EnterpriseInformationSuccess {
  const _$EnterpriseInformationSuccessImpl({required this.openingAddressState});

  factory _$EnterpriseInformationSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$EnterpriseInformationSuccessImplFromJson(json);

  @override
  final String openingAddressState;

  @override
  String toString() {
    return 'EnterpriseInformation(openingAddressState: $openingAddressState)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnterpriseInformationSuccessImpl &&
            (identical(other.openingAddressState, openingAddressState) ||
                other.openingAddressState == openingAddressState));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, openingAddressState);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EnterpriseInformationSuccessImplCopyWith<
          _$EnterpriseInformationSuccessImpl>
      get copyWith => __$$EnterpriseInformationSuccessImplCopyWithImpl<
          _$EnterpriseInformationSuccessImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EnterpriseInformationSuccessImplToJson(
      this,
    );
  }
}

abstract class EnterpriseInformationSuccess implements EnterpriseInformation {
  const factory EnterpriseInformationSuccess(
          {required final String openingAddressState}) =
      _$EnterpriseInformationSuccessImpl;

  factory EnterpriseInformationSuccess.fromJson(Map<String, dynamic> json) =
      _$EnterpriseInformationSuccessImpl.fromJson;

  @override
  String get openingAddressState;
  @override
  @JsonKey(ignore: true)
  _$$EnterpriseInformationSuccessImplCopyWith<
          _$EnterpriseInformationSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}
