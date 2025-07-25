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
  String? get rg => throw _privateConstructorUsedError;
  String? get cpf => throw _privateConstructorUsedError;
  String? get birthDate => throw _privateConstructorUsedError;
  String? get maritalStatus => throw _privateConstructorUsedError;
  String? get motherName => throw _privateConstructorUsedError;
  String? get placeOfBirth => throw _privateConstructorUsedError;
  bool get isPublicServant => throw _privateConstructorUsedError;
  bool get hasMei => throw _privateConstructorUsedError;
  bool get isPartner => throw _privateConstructorUsedError;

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
  $Res call(
      {String? rg,
      String? cpf,
      String? birthDate,
      String? maritalStatus,
      String? motherName,
      String? placeOfBirth,
      bool isPublicServant,
      bool hasMei,
      bool isPartner});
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
    Object? rg = freezed,
    Object? cpf = freezed,
    Object? birthDate = freezed,
    Object? maritalStatus = freezed,
    Object? motherName = freezed,
    Object? placeOfBirth = freezed,
    Object? isPublicServant = null,
    Object? hasMei = null,
    Object? isPartner = null,
  }) {
    return _then(_value.copyWith(
      rg: freezed == rg
          ? _value.rg
          : rg // ignore: cast_nullable_to_non_nullable
              as String?,
      cpf: freezed == cpf
          ? _value.cpf
          : cpf // ignore: cast_nullable_to_non_nullable
              as String?,
      birthDate: freezed == birthDate
          ? _value.birthDate
          : birthDate // ignore: cast_nullable_to_non_nullable
              as String?,
      maritalStatus: freezed == maritalStatus
          ? _value.maritalStatus
          : maritalStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      motherName: freezed == motherName
          ? _value.motherName
          : motherName // ignore: cast_nullable_to_non_nullable
              as String?,
      placeOfBirth: freezed == placeOfBirth
          ? _value.placeOfBirth
          : placeOfBirth // ignore: cast_nullable_to_non_nullable
              as String?,
      isPublicServant: null == isPublicServant
          ? _value.isPublicServant
          : isPublicServant // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMei: null == hasMei
          ? _value.hasMei
          : hasMei // ignore: cast_nullable_to_non_nullable
              as bool,
      isPartner: null == isPartner
          ? _value.isPartner
          : isPartner // ignore: cast_nullable_to_non_nullable
              as bool,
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
  $Res call(
      {String? rg,
      String? cpf,
      String? birthDate,
      String? maritalStatus,
      String? motherName,
      String? placeOfBirth,
      bool isPublicServant,
      bool hasMei,
      bool isPartner});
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
    Object? rg = freezed,
    Object? cpf = freezed,
    Object? birthDate = freezed,
    Object? maritalStatus = freezed,
    Object? motherName = freezed,
    Object? placeOfBirth = freezed,
    Object? isPublicServant = null,
    Object? hasMei = null,
    Object? isPartner = null,
  }) {
    return _then(_$PersonalInformationSuccessImpl(
      rg: freezed == rg
          ? _value.rg
          : rg // ignore: cast_nullable_to_non_nullable
              as String?,
      cpf: freezed == cpf
          ? _value.cpf
          : cpf // ignore: cast_nullable_to_non_nullable
              as String?,
      birthDate: freezed == birthDate
          ? _value.birthDate
          : birthDate // ignore: cast_nullable_to_non_nullable
              as String?,
      maritalStatus: freezed == maritalStatus
          ? _value.maritalStatus
          : maritalStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      motherName: freezed == motherName
          ? _value.motherName
          : motherName // ignore: cast_nullable_to_non_nullable
              as String?,
      placeOfBirth: freezed == placeOfBirth
          ? _value.placeOfBirth
          : placeOfBirth // ignore: cast_nullable_to_non_nullable
              as String?,
      isPublicServant: null == isPublicServant
          ? _value.isPublicServant
          : isPublicServant // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMei: null == hasMei
          ? _value.hasMei
          : hasMei // ignore: cast_nullable_to_non_nullable
              as bool,
      isPartner: null == isPartner
          ? _value.isPartner
          : isPartner // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PersonalInformationSuccessImpl implements PersonalInformationSuccess {
  const _$PersonalInformationSuccessImpl(
      {required this.rg,
      required this.cpf,
      required this.birthDate,
      required this.maritalStatus,
      required this.motherName,
      required this.placeOfBirth,
      required this.isPublicServant,
      required this.hasMei,
      required this.isPartner});

  factory _$PersonalInformationSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PersonalInformationSuccessImplFromJson(json);

  @override
  final String? rg;
  @override
  final String? cpf;
  @override
  final String? birthDate;
  @override
  final String? maritalStatus;
  @override
  final String? motherName;
  @override
  final String? placeOfBirth;
  @override
  final bool isPublicServant;
  @override
  final bool hasMei;
  @override
  final bool isPartner;

  @override
  String toString() {
    return 'PersonalInformation(rg: $rg, cpf: $cpf, birthDate: $birthDate, maritalStatus: $maritalStatus, motherName: $motherName, placeOfBirth: $placeOfBirth, isPublicServant: $isPublicServant, hasMei: $hasMei, isPartner: $isPartner)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalInformationSuccessImpl &&
            (identical(other.rg, rg) || other.rg == rg) &&
            (identical(other.cpf, cpf) || other.cpf == cpf) &&
            (identical(other.birthDate, birthDate) ||
                other.birthDate == birthDate) &&
            (identical(other.maritalStatus, maritalStatus) ||
                other.maritalStatus == maritalStatus) &&
            (identical(other.motherName, motherName) ||
                other.motherName == motherName) &&
            (identical(other.placeOfBirth, placeOfBirth) ||
                other.placeOfBirth == placeOfBirth) &&
            (identical(other.isPublicServant, isPublicServant) ||
                other.isPublicServant == isPublicServant) &&
            (identical(other.hasMei, hasMei) || other.hasMei == hasMei) &&
            (identical(other.isPartner, isPartner) ||
                other.isPartner == isPartner));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      rg,
      cpf,
      birthDate,
      maritalStatus,
      motherName,
      placeOfBirth,
      isPublicServant,
      hasMei,
      isPartner);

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
  const factory PersonalInformationSuccess(
      {required final String? rg,
      required final String? cpf,
      required final String? birthDate,
      required final String? maritalStatus,
      required final String? motherName,
      required final String? placeOfBirth,
      required final bool isPublicServant,
      required final bool hasMei,
      required final bool isPartner}) = _$PersonalInformationSuccessImpl;

  factory PersonalInformationSuccess.fromJson(Map<String, dynamic> json) =
      _$PersonalInformationSuccessImpl.fromJson;

  @override
  String? get rg;
  @override
  String? get cpf;
  @override
  String? get birthDate;
  @override
  String? get maritalStatus;
  @override
  String? get motherName;
  @override
  String? get placeOfBirth;
  @override
  bool get isPublicServant;
  @override
  bool get hasMei;
  @override
  bool get isPartner;
  @override
  @JsonKey(ignore: true)
  _$$PersonalInformationSuccessImplCopyWith<_$PersonalInformationSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PersonalInformationAddress _$PersonalInformationAddressFromJson(
    Map<String, dynamic> json) {
  return PersonalInformationAddressSuccess.fromJson(json);
}

/// @nodoc
mixin _$PersonalInformationAddress {
  String? get state => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PersonalInformationAddressCopyWith<PersonalInformationAddress>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PersonalInformationAddressCopyWith<$Res> {
  factory $PersonalInformationAddressCopyWith(PersonalInformationAddress value,
          $Res Function(PersonalInformationAddress) then) =
      _$PersonalInformationAddressCopyWithImpl<$Res,
          PersonalInformationAddress>;
  @useResult
  $Res call({String? state, String? city});
}

/// @nodoc
class _$PersonalInformationAddressCopyWithImpl<$Res,
        $Val extends PersonalInformationAddress>
    implements $PersonalInformationAddressCopyWith<$Res> {
  _$PersonalInformationAddressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? state = freezed,
    Object? city = freezed,
  }) {
    return _then(_value.copyWith(
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PersonalInformationAddressSuccessImplCopyWith<$Res>
    implements $PersonalInformationAddressCopyWith<$Res> {
  factory _$$PersonalInformationAddressSuccessImplCopyWith(
          _$PersonalInformationAddressSuccessImpl value,
          $Res Function(_$PersonalInformationAddressSuccessImpl) then) =
      __$$PersonalInformationAddressSuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? state, String? city});
}

/// @nodoc
class __$$PersonalInformationAddressSuccessImplCopyWithImpl<$Res>
    extends _$PersonalInformationAddressCopyWithImpl<$Res,
        _$PersonalInformationAddressSuccessImpl>
    implements _$$PersonalInformationAddressSuccessImplCopyWith<$Res> {
  __$$PersonalInformationAddressSuccessImplCopyWithImpl(
      _$PersonalInformationAddressSuccessImpl _value,
      $Res Function(_$PersonalInformationAddressSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? state = freezed,
    Object? city = freezed,
  }) {
    return _then(_$PersonalInformationAddressSuccessImpl(
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PersonalInformationAddressSuccessImpl
    implements PersonalInformationAddressSuccess {
  const _$PersonalInformationAddressSuccessImpl(
      {required this.state, required this.city});

  factory _$PersonalInformationAddressSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PersonalInformationAddressSuccessImplFromJson(json);

  @override
  final String? state;
  @override
  final String? city;

  @override
  String toString() {
    return 'PersonalInformationAddress(state: $state, city: $city)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalInformationAddressSuccessImpl &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.city, city) || other.city == city));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, state, city);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PersonalInformationAddressSuccessImplCopyWith<
          _$PersonalInformationAddressSuccessImpl>
      get copyWith => __$$PersonalInformationAddressSuccessImplCopyWithImpl<
          _$PersonalInformationAddressSuccessImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PersonalInformationAddressSuccessImplToJson(
      this,
    );
  }
}

abstract class PersonalInformationAddressSuccess
    implements PersonalInformationAddress {
  const factory PersonalInformationAddressSuccess(
      {required final String? state,
      required final String? city}) = _$PersonalInformationAddressSuccessImpl;

  factory PersonalInformationAddressSuccess.fromJson(
          Map<String, dynamic> json) =
      _$PersonalInformationAddressSuccessImpl.fromJson;

  @override
  String? get state;
  @override
  String? get city;
  @override
  @JsonKey(ignore: true)
  _$$PersonalInformationAddressSuccessImplCopyWith<
          _$PersonalInformationAddressSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

EnterpriseInformation _$EnterpriseInformationFromJson(
    Map<String, dynamic> json) {
  return EnterpriseInformationSuccess.fromJson(json);
}

/// @nodoc
mixin _$EnterpriseInformation {
  EnterpriseAddress? get address => throw _privateConstructorUsedError;
  bool get isVirtualOfficeOptant => throw _privateConstructorUsedError;
  String? get iptuFile => throw _privateConstructorUsedError;
  String? get rentalContractFile => throw _privateConstructorUsedError;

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
  $Res call(
      {EnterpriseAddress? address,
      bool isVirtualOfficeOptant,
      String? iptuFile,
      String? rentalContractFile});

  $EnterpriseAddressCopyWith<$Res>? get address;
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
    Object? address = freezed,
    Object? isVirtualOfficeOptant = null,
    Object? iptuFile = freezed,
    Object? rentalContractFile = freezed,
  }) {
    return _then(_value.copyWith(
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as EnterpriseAddress?,
      isVirtualOfficeOptant: null == isVirtualOfficeOptant
          ? _value.isVirtualOfficeOptant
          : isVirtualOfficeOptant // ignore: cast_nullable_to_non_nullable
              as bool,
      iptuFile: freezed == iptuFile
          ? _value.iptuFile
          : iptuFile // ignore: cast_nullable_to_non_nullable
              as String?,
      rentalContractFile: freezed == rentalContractFile
          ? _value.rentalContractFile
          : rentalContractFile // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $EnterpriseAddressCopyWith<$Res>? get address {
    if (_value.address == null) {
      return null;
    }

    return $EnterpriseAddressCopyWith<$Res>(_value.address!, (value) {
      return _then(_value.copyWith(address: value) as $Val);
    });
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
  $Res call(
      {EnterpriseAddress? address,
      bool isVirtualOfficeOptant,
      String? iptuFile,
      String? rentalContractFile});

  @override
  $EnterpriseAddressCopyWith<$Res>? get address;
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
    Object? address = freezed,
    Object? isVirtualOfficeOptant = null,
    Object? iptuFile = freezed,
    Object? rentalContractFile = freezed,
  }) {
    return _then(_$EnterpriseInformationSuccessImpl(
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as EnterpriseAddress?,
      isVirtualOfficeOptant: null == isVirtualOfficeOptant
          ? _value.isVirtualOfficeOptant
          : isVirtualOfficeOptant // ignore: cast_nullable_to_non_nullable
              as bool,
      iptuFile: freezed == iptuFile
          ? _value.iptuFile
          : iptuFile // ignore: cast_nullable_to_non_nullable
              as String?,
      rentalContractFile: freezed == rentalContractFile
          ? _value.rentalContractFile
          : rentalContractFile // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EnterpriseInformationSuccessImpl
    implements EnterpriseInformationSuccess {
  const _$EnterpriseInformationSuccessImpl(
      {required this.address,
      required this.isVirtualOfficeOptant,
      required this.iptuFile,
      required this.rentalContractFile});

  factory _$EnterpriseInformationSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$EnterpriseInformationSuccessImplFromJson(json);

  @override
  final EnterpriseAddress? address;
  @override
  final bool isVirtualOfficeOptant;
  @override
  final String? iptuFile;
  @override
  final String? rentalContractFile;

  @override
  String toString() {
    return 'EnterpriseInformation(address: $address, isVirtualOfficeOptant: $isVirtualOfficeOptant, iptuFile: $iptuFile, rentalContractFile: $rentalContractFile)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnterpriseInformationSuccessImpl &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.isVirtualOfficeOptant, isVirtualOfficeOptant) ||
                other.isVirtualOfficeOptant == isVirtualOfficeOptant) &&
            (identical(other.iptuFile, iptuFile) ||
                other.iptuFile == iptuFile) &&
            (identical(other.rentalContractFile, rentalContractFile) ||
                other.rentalContractFile == rentalContractFile));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, address, isVirtualOfficeOptant,
      iptuFile, rentalContractFile);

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
          {required final EnterpriseAddress? address,
          required final bool isVirtualOfficeOptant,
          required final String? iptuFile,
          required final String? rentalContractFile}) =
      _$EnterpriseInformationSuccessImpl;

  factory EnterpriseInformationSuccess.fromJson(Map<String, dynamic> json) =
      _$EnterpriseInformationSuccessImpl.fromJson;

  @override
  EnterpriseAddress? get address;
  @override
  bool get isVirtualOfficeOptant;
  @override
  String? get iptuFile;
  @override
  String? get rentalContractFile;
  @override
  @JsonKey(ignore: true)
  _$$EnterpriseInformationSuccessImplCopyWith<
          _$EnterpriseInformationSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

EnterpriseAddress _$EnterpriseAddressFromJson(Map<String, dynamic> json) {
  return _EnterpriseAddress.fromJson(json);
}

/// @nodoc
mixin _$EnterpriseAddress {
  EnterprisePropertyType? get addressType => throw _privateConstructorUsedError;
  String? get street => throw _privateConstructorUsedError;
  String? get number => throw _privateConstructorUsedError;
  String? get neighborhood => throw _privateConstructorUsedError;
  String? get city => throw _privateConstructorUsedError;
  String? get state => throw _privateConstructorUsedError;
  String? get zipCode => throw _privateConstructorUsedError;
  String? get complement => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EnterpriseAddressCopyWith<EnterpriseAddress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnterpriseAddressCopyWith<$Res> {
  factory $EnterpriseAddressCopyWith(
          EnterpriseAddress value, $Res Function(EnterpriseAddress) then) =
      _$EnterpriseAddressCopyWithImpl<$Res, EnterpriseAddress>;
  @useResult
  $Res call(
      {EnterprisePropertyType? addressType,
      String? street,
      String? number,
      String? neighborhood,
      String? city,
      String? state,
      String? zipCode,
      String? complement});
}

/// @nodoc
class _$EnterpriseAddressCopyWithImpl<$Res, $Val extends EnterpriseAddress>
    implements $EnterpriseAddressCopyWith<$Res> {
  _$EnterpriseAddressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addressType = freezed,
    Object? street = freezed,
    Object? number = freezed,
    Object? neighborhood = freezed,
    Object? city = freezed,
    Object? state = freezed,
    Object? zipCode = freezed,
    Object? complement = freezed,
  }) {
    return _then(_value.copyWith(
      addressType: freezed == addressType
          ? _value.addressType
          : addressType // ignore: cast_nullable_to_non_nullable
              as EnterprisePropertyType?,
      street: freezed == street
          ? _value.street
          : street // ignore: cast_nullable_to_non_nullable
              as String?,
      number: freezed == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String?,
      neighborhood: freezed == neighborhood
          ? _value.neighborhood
          : neighborhood // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      zipCode: freezed == zipCode
          ? _value.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String?,
      complement: freezed == complement
          ? _value.complement
          : complement // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EnterpriseAddressImplCopyWith<$Res>
    implements $EnterpriseAddressCopyWith<$Res> {
  factory _$$EnterpriseAddressImplCopyWith(_$EnterpriseAddressImpl value,
          $Res Function(_$EnterpriseAddressImpl) then) =
      __$$EnterpriseAddressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {EnterprisePropertyType? addressType,
      String? street,
      String? number,
      String? neighborhood,
      String? city,
      String? state,
      String? zipCode,
      String? complement});
}

/// @nodoc
class __$$EnterpriseAddressImplCopyWithImpl<$Res>
    extends _$EnterpriseAddressCopyWithImpl<$Res, _$EnterpriseAddressImpl>
    implements _$$EnterpriseAddressImplCopyWith<$Res> {
  __$$EnterpriseAddressImplCopyWithImpl(_$EnterpriseAddressImpl _value,
      $Res Function(_$EnterpriseAddressImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? addressType = freezed,
    Object? street = freezed,
    Object? number = freezed,
    Object? neighborhood = freezed,
    Object? city = freezed,
    Object? state = freezed,
    Object? zipCode = freezed,
    Object? complement = freezed,
  }) {
    return _then(_$EnterpriseAddressImpl(
      addressType: freezed == addressType
          ? _value.addressType
          : addressType // ignore: cast_nullable_to_non_nullable
              as EnterprisePropertyType?,
      street: freezed == street
          ? _value.street
          : street // ignore: cast_nullable_to_non_nullable
              as String?,
      number: freezed == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String?,
      neighborhood: freezed == neighborhood
          ? _value.neighborhood
          : neighborhood // ignore: cast_nullable_to_non_nullable
              as String?,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
      zipCode: freezed == zipCode
          ? _value.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String?,
      complement: freezed == complement
          ? _value.complement
          : complement // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EnterpriseAddressImpl implements _EnterpriseAddress {
  _$EnterpriseAddressImpl(
      {required this.addressType,
      required this.street,
      required this.number,
      required this.neighborhood,
      required this.city,
      required this.state,
      required this.zipCode,
      required this.complement});

  factory _$EnterpriseAddressImpl.fromJson(Map<String, dynamic> json) =>
      _$$EnterpriseAddressImplFromJson(json);

  @override
  final EnterprisePropertyType? addressType;
  @override
  final String? street;
  @override
  final String? number;
  @override
  final String? neighborhood;
  @override
  final String? city;
  @override
  final String? state;
  @override
  final String? zipCode;
  @override
  final String? complement;

  @override
  String toString() {
    return 'EnterpriseAddress(addressType: $addressType, street: $street, number: $number, neighborhood: $neighborhood, city: $city, state: $state, zipCode: $zipCode, complement: $complement)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnterpriseAddressImpl &&
            (identical(other.addressType, addressType) ||
                other.addressType == addressType) &&
            (identical(other.street, street) || other.street == street) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.neighborhood, neighborhood) ||
                other.neighborhood == neighborhood) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.zipCode, zipCode) || other.zipCode == zipCode) &&
            (identical(other.complement, complement) ||
                other.complement == complement));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, addressType, street, number,
      neighborhood, city, state, zipCode, complement);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EnterpriseAddressImplCopyWith<_$EnterpriseAddressImpl> get copyWith =>
      __$$EnterpriseAddressImplCopyWithImpl<_$EnterpriseAddressImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EnterpriseAddressImplToJson(
      this,
    );
  }
}

abstract class _EnterpriseAddress implements EnterpriseAddress {
  factory _EnterpriseAddress(
      {required final EnterprisePropertyType? addressType,
      required final String? street,
      required final String? number,
      required final String? neighborhood,
      required final String? city,
      required final String? state,
      required final String? zipCode,
      required final String? complement}) = _$EnterpriseAddressImpl;

  factory _EnterpriseAddress.fromJson(Map<String, dynamic> json) =
      _$EnterpriseAddressImpl.fromJson;

  @override
  EnterprisePropertyType? get addressType;
  @override
  String? get street;
  @override
  String? get number;
  @override
  String? get neighborhood;
  @override
  String? get city;
  @override
  String? get state;
  @override
  String? get zipCode;
  @override
  String? get complement;
  @override
  @JsonKey(ignore: true)
  _$$EnterpriseAddressImplCopyWith<_$EnterpriseAddressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
