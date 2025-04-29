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
  PersonalInformationDocuments get personalInformationDocuments =>
      throw _privateConstructorUsedError;
  PersonalInformationComplementaryData
      get personalInformationComplementaryData =>
          throw _privateConstructorUsedError;
  PersonalInformationProfessionalStatus
      get personalInformationProfessionalStatus =>
          throw _privateConstructorUsedError;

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
      {String name,
      PersonalInformationDocuments personalInformationDocuments,
      PersonalInformationComplementaryData personalInformationComplementaryData,
      PersonalInformationProfessionalStatus
          personalInformationProfessionalStatus});

  $PersonalInformationDocumentsCopyWith<$Res> get personalInformationDocuments;
  $PersonalInformationComplementaryDataCopyWith<$Res>
      get personalInformationComplementaryData;
  $PersonalInformationProfessionalStatusCopyWith<$Res>
      get personalInformationProfessionalStatus;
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
    Object? personalInformationDocuments = null,
    Object? personalInformationComplementaryData = null,
    Object? personalInformationProfessionalStatus = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      personalInformationDocuments: null == personalInformationDocuments
          ? _value.personalInformationDocuments
          : personalInformationDocuments // ignore: cast_nullable_to_non_nullable
              as PersonalInformationDocuments,
      personalInformationComplementaryData: null ==
              personalInformationComplementaryData
          ? _value.personalInformationComplementaryData
          : personalInformationComplementaryData // ignore: cast_nullable_to_non_nullable
              as PersonalInformationComplementaryData,
      personalInformationProfessionalStatus: null ==
              personalInformationProfessionalStatus
          ? _value.personalInformationProfessionalStatus
          : personalInformationProfessionalStatus // ignore: cast_nullable_to_non_nullable
              as PersonalInformationProfessionalStatus,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PersonalInformationDocumentsCopyWith<$Res> get personalInformationDocuments {
    return $PersonalInformationDocumentsCopyWith<$Res>(
        _value.personalInformationDocuments, (value) {
      return _then(
          _value.copyWith(personalInformationDocuments: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PersonalInformationComplementaryDataCopyWith<$Res>
      get personalInformationComplementaryData {
    return $PersonalInformationComplementaryDataCopyWith<$Res>(
        _value.personalInformationComplementaryData, (value) {
      return _then(
          _value.copyWith(personalInformationComplementaryData: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PersonalInformationProfessionalStatusCopyWith<$Res>
      get personalInformationProfessionalStatus {
    return $PersonalInformationProfessionalStatusCopyWith<$Res>(
        _value.personalInformationProfessionalStatus, (value) {
      return _then(_value.copyWith(personalInformationProfessionalStatus: value)
          as $Val);
    });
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
      {String name,
      PersonalInformationDocuments personalInformationDocuments,
      PersonalInformationComplementaryData personalInformationComplementaryData,
      PersonalInformationProfessionalStatus
          personalInformationProfessionalStatus});

  @override
  $PersonalInformationDocumentsCopyWith<$Res> get personalInformationDocuments;
  @override
  $PersonalInformationComplementaryDataCopyWith<$Res>
      get personalInformationComplementaryData;
  @override
  $PersonalInformationProfessionalStatusCopyWith<$Res>
      get personalInformationProfessionalStatus;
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
    Object? personalInformationDocuments = null,
    Object? personalInformationComplementaryData = null,
    Object? personalInformationProfessionalStatus = null,
  }) {
    return _then(_$PersonalInformationSuccessImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      personalInformationDocuments: null == personalInformationDocuments
          ? _value.personalInformationDocuments
          : personalInformationDocuments // ignore: cast_nullable_to_non_nullable
              as PersonalInformationDocuments,
      personalInformationComplementaryData: null ==
              personalInformationComplementaryData
          ? _value.personalInformationComplementaryData
          : personalInformationComplementaryData // ignore: cast_nullable_to_non_nullable
              as PersonalInformationComplementaryData,
      personalInformationProfessionalStatus: null ==
              personalInformationProfessionalStatus
          ? _value.personalInformationProfessionalStatus
          : personalInformationProfessionalStatus // ignore: cast_nullable_to_non_nullable
              as PersonalInformationProfessionalStatus,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PersonalInformationSuccessImpl implements PersonalInformationSuccess {
  const _$PersonalInformationSuccessImpl(
      {required this.name,
      required this.personalInformationDocuments,
      required this.personalInformationComplementaryData,
      required this.personalInformationProfessionalStatus});

  factory _$PersonalInformationSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PersonalInformationSuccessImplFromJson(json);

  @override
  final String name;
  @override
  final PersonalInformationDocuments personalInformationDocuments;
  @override
  final PersonalInformationComplementaryData
      personalInformationComplementaryData;
  @override
  final PersonalInformationProfessionalStatus
      personalInformationProfessionalStatus;

  @override
  String toString() {
    return 'PersonalInformation(name: $name, personalInformationDocuments: $personalInformationDocuments, personalInformationComplementaryData: $personalInformationComplementaryData, personalInformationProfessionalStatus: $personalInformationProfessionalStatus)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalInformationSuccessImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.personalInformationDocuments,
                    personalInformationDocuments) ||
                other.personalInformationDocuments ==
                    personalInformationDocuments) &&
            (identical(other.personalInformationComplementaryData,
                    personalInformationComplementaryData) ||
                other.personalInformationComplementaryData ==
                    personalInformationComplementaryData) &&
            (identical(other.personalInformationProfessionalStatus,
                    personalInformationProfessionalStatus) ||
                other.personalInformationProfessionalStatus ==
                    personalInformationProfessionalStatus));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      name,
      personalInformationDocuments,
      personalInformationComplementaryData,
      personalInformationProfessionalStatus);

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
          {required final String name,
          required final PersonalInformationDocuments personalInformationDocuments,
          required final PersonalInformationComplementaryData
              personalInformationComplementaryData,
          required final PersonalInformationProfessionalStatus
              personalInformationProfessionalStatus}) =
      _$PersonalInformationSuccessImpl;

  factory PersonalInformationSuccess.fromJson(Map<String, dynamic> json) =
      _$PersonalInformationSuccessImpl.fromJson;

  @override
  String get name;
  @override
  PersonalInformationDocuments get personalInformationDocuments;
  @override
  PersonalInformationComplementaryData get personalInformationComplementaryData;
  @override
  PersonalInformationProfessionalStatus
      get personalInformationProfessionalStatus;
  @override
  @JsonKey(ignore: true)
  _$$PersonalInformationSuccessImplCopyWith<_$PersonalInformationSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PersonalInformationDocuments _$PersonalInformationDocumentsFromJson(
    Map<String, dynamic> json) {
  return PersonalInformationDocumentsSuccess.fromJson(json);
}

/// @nodoc
mixin _$PersonalInformationDocuments {
  String? get rg => throw _privateConstructorUsedError;
  String? get cpf => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PersonalInformationDocumentsCopyWith<PersonalInformationDocuments>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PersonalInformationDocumentsCopyWith<$Res> {
  factory $PersonalInformationDocumentsCopyWith(
          PersonalInformationDocuments value,
          $Res Function(PersonalInformationDocuments) then) =
      _$PersonalInformationDocumentsCopyWithImpl<$Res,
          PersonalInformationDocuments>;
  @useResult
  $Res call({String? rg, String? cpf});
}

/// @nodoc
class _$PersonalInformationDocumentsCopyWithImpl<$Res,
        $Val extends PersonalInformationDocuments>
    implements $PersonalInformationDocumentsCopyWith<$Res> {
  _$PersonalInformationDocumentsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rg = freezed,
    Object? cpf = freezed,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PersonalInformationDocumentsSuccessImplCopyWith<$Res>
    implements $PersonalInformationDocumentsCopyWith<$Res> {
  factory _$$PersonalInformationDocumentsSuccessImplCopyWith(
          _$PersonalInformationDocumentsSuccessImpl value,
          $Res Function(_$PersonalInformationDocumentsSuccessImpl) then) =
      __$$PersonalInformationDocumentsSuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? rg, String? cpf});
}

/// @nodoc
class __$$PersonalInformationDocumentsSuccessImplCopyWithImpl<$Res>
    extends _$PersonalInformationDocumentsCopyWithImpl<$Res,
        _$PersonalInformationDocumentsSuccessImpl>
    implements _$$PersonalInformationDocumentsSuccessImplCopyWith<$Res> {
  __$$PersonalInformationDocumentsSuccessImplCopyWithImpl(
      _$PersonalInformationDocumentsSuccessImpl _value,
      $Res Function(_$PersonalInformationDocumentsSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rg = freezed,
    Object? cpf = freezed,
  }) {
    return _then(_$PersonalInformationDocumentsSuccessImpl(
      rg: freezed == rg
          ? _value.rg
          : rg // ignore: cast_nullable_to_non_nullable
              as String?,
      cpf: freezed == cpf
          ? _value.cpf
          : cpf // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PersonalInformationDocumentsSuccessImpl
    implements PersonalInformationDocumentsSuccess {
  const _$PersonalInformationDocumentsSuccessImpl(
      {required this.rg, required this.cpf});

  factory _$PersonalInformationDocumentsSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PersonalInformationDocumentsSuccessImplFromJson(json);

  @override
  final String? rg;
  @override
  final String? cpf;

  @override
  String toString() {
    return 'PersonalInformationDocuments(rg: $rg, cpf: $cpf)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalInformationDocumentsSuccessImpl &&
            (identical(other.rg, rg) || other.rg == rg) &&
            (identical(other.cpf, cpf) || other.cpf == cpf));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, rg, cpf);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PersonalInformationDocumentsSuccessImplCopyWith<
          _$PersonalInformationDocumentsSuccessImpl>
      get copyWith => __$$PersonalInformationDocumentsSuccessImplCopyWithImpl<
          _$PersonalInformationDocumentsSuccessImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PersonalInformationDocumentsSuccessImplToJson(
      this,
    );
  }
}

abstract class PersonalInformationDocumentsSuccess
    implements PersonalInformationDocuments {
  const factory PersonalInformationDocumentsSuccess(
      {required final String? rg,
      required final String? cpf}) = _$PersonalInformationDocumentsSuccessImpl;

  factory PersonalInformationDocumentsSuccess.fromJson(
          Map<String, dynamic> json) =
      _$PersonalInformationDocumentsSuccessImpl.fromJson;

  @override
  String? get rg;
  @override
  String? get cpf;
  @override
  @JsonKey(ignore: true)
  _$$PersonalInformationDocumentsSuccessImplCopyWith<
          _$PersonalInformationDocumentsSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PersonalInformationComplementaryData
    _$PersonalInformationComplementaryDataFromJson(Map<String, dynamic> json) {
  return PersonalInformationComplementaryDataSuccess.fromJson(json);
}

/// @nodoc
mixin _$PersonalInformationComplementaryData {
  String? get birthOfDate => throw _privateConstructorUsedError;
  String? get maritalStatus => throw _privateConstructorUsedError;
  String? get montherName => throw _privateConstructorUsedError;
  PersonalInformationAddress? get address => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PersonalInformationComplementaryDataCopyWith<
          PersonalInformationComplementaryData>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PersonalInformationComplementaryDataCopyWith<$Res> {
  factory $PersonalInformationComplementaryDataCopyWith(
          PersonalInformationComplementaryData value,
          $Res Function(PersonalInformationComplementaryData) then) =
      _$PersonalInformationComplementaryDataCopyWithImpl<$Res,
          PersonalInformationComplementaryData>;
  @useResult
  $Res call(
      {String? birthOfDate,
      String? maritalStatus,
      String? montherName,
      PersonalInformationAddress? address});

  $PersonalInformationAddressCopyWith<$Res>? get address;
}

/// @nodoc
class _$PersonalInformationComplementaryDataCopyWithImpl<$Res,
        $Val extends PersonalInformationComplementaryData>
    implements $PersonalInformationComplementaryDataCopyWith<$Res> {
  _$PersonalInformationComplementaryDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? birthOfDate = freezed,
    Object? maritalStatus = freezed,
    Object? montherName = freezed,
    Object? address = freezed,
  }) {
    return _then(_value.copyWith(
      birthOfDate: freezed == birthOfDate
          ? _value.birthOfDate
          : birthOfDate // ignore: cast_nullable_to_non_nullable
              as String?,
      maritalStatus: freezed == maritalStatus
          ? _value.maritalStatus
          : maritalStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      montherName: freezed == montherName
          ? _value.montherName
          : montherName // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as PersonalInformationAddress?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PersonalInformationAddressCopyWith<$Res>? get address {
    if (_value.address == null) {
      return null;
    }

    return $PersonalInformationAddressCopyWith<$Res>(_value.address!, (value) {
      return _then(_value.copyWith(address: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PersonalInformationComplementaryDataSuccessImplCopyWith<$Res>
    implements $PersonalInformationComplementaryDataCopyWith<$Res> {
  factory _$$PersonalInformationComplementaryDataSuccessImplCopyWith(
          _$PersonalInformationComplementaryDataSuccessImpl value,
          $Res Function(_$PersonalInformationComplementaryDataSuccessImpl)
              then) =
      __$$PersonalInformationComplementaryDataSuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? birthOfDate,
      String? maritalStatus,
      String? montherName,
      PersonalInformationAddress? address});

  @override
  $PersonalInformationAddressCopyWith<$Res>? get address;
}

/// @nodoc
class __$$PersonalInformationComplementaryDataSuccessImplCopyWithImpl<$Res>
    extends _$PersonalInformationComplementaryDataCopyWithImpl<$Res,
        _$PersonalInformationComplementaryDataSuccessImpl>
    implements
        _$$PersonalInformationComplementaryDataSuccessImplCopyWith<$Res> {
  __$$PersonalInformationComplementaryDataSuccessImplCopyWithImpl(
      _$PersonalInformationComplementaryDataSuccessImpl _value,
      $Res Function(_$PersonalInformationComplementaryDataSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? birthOfDate = freezed,
    Object? maritalStatus = freezed,
    Object? montherName = freezed,
    Object? address = freezed,
  }) {
    return _then(_$PersonalInformationComplementaryDataSuccessImpl(
      birthOfDate: freezed == birthOfDate
          ? _value.birthOfDate
          : birthOfDate // ignore: cast_nullable_to_non_nullable
              as String?,
      maritalStatus: freezed == maritalStatus
          ? _value.maritalStatus
          : maritalStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      montherName: freezed == montherName
          ? _value.montherName
          : montherName // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as PersonalInformationAddress?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PersonalInformationComplementaryDataSuccessImpl
    implements PersonalInformationComplementaryDataSuccess {
  const _$PersonalInformationComplementaryDataSuccessImpl(
      {required this.birthOfDate,
      required this.maritalStatus,
      required this.montherName,
      required this.address});

  factory _$PersonalInformationComplementaryDataSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PersonalInformationComplementaryDataSuccessImplFromJson(json);

  @override
  final String? birthOfDate;
  @override
  final String? maritalStatus;
  @override
  final String? montherName;
  @override
  final PersonalInformationAddress? address;

  @override
  String toString() {
    return 'PersonalInformationComplementaryData(birthOfDate: $birthOfDate, maritalStatus: $maritalStatus, montherName: $montherName, address: $address)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalInformationComplementaryDataSuccessImpl &&
            (identical(other.birthOfDate, birthOfDate) ||
                other.birthOfDate == birthOfDate) &&
            (identical(other.maritalStatus, maritalStatus) ||
                other.maritalStatus == maritalStatus) &&
            (identical(other.montherName, montherName) ||
                other.montherName == montherName) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, birthOfDate, maritalStatus, montherName, address);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PersonalInformationComplementaryDataSuccessImplCopyWith<
          _$PersonalInformationComplementaryDataSuccessImpl>
      get copyWith =>
          __$$PersonalInformationComplementaryDataSuccessImplCopyWithImpl<
                  _$PersonalInformationComplementaryDataSuccessImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PersonalInformationComplementaryDataSuccessImplToJson(
      this,
    );
  }
}

abstract class PersonalInformationComplementaryDataSuccess
    implements PersonalInformationComplementaryData {
  const factory PersonalInformationComplementaryDataSuccess(
          {required final String? birthOfDate,
          required final String? maritalStatus,
          required final String? montherName,
          required final PersonalInformationAddress? address}) =
      _$PersonalInformationComplementaryDataSuccessImpl;

  factory PersonalInformationComplementaryDataSuccess.fromJson(
          Map<String, dynamic> json) =
      _$PersonalInformationComplementaryDataSuccessImpl.fromJson;

  @override
  String? get birthOfDate;
  @override
  String? get maritalStatus;
  @override
  String? get montherName;
  @override
  PersonalInformationAddress? get address;
  @override
  @JsonKey(ignore: true)
  _$$PersonalInformationComplementaryDataSuccessImplCopyWith<
          _$PersonalInformationComplementaryDataSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PersonalInformationAddress _$PersonalInformationAddressFromJson(
    Map<String, dynamic> json) {
  return PersonalInformationAddressSuccess.fromJson(json);
}

/// @nodoc
mixin _$PersonalInformationAddress {
  String? get city => throw _privateConstructorUsedError;
  String? get state => throw _privateConstructorUsedError;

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
  $Res call({String? city, String? state});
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
    Object? city = freezed,
    Object? state = freezed,
  }) {
    return _then(_value.copyWith(
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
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
  $Res call({String? city, String? state});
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
    Object? city = freezed,
    Object? state = freezed,
  }) {
    return _then(_$PersonalInformationAddressSuccessImpl(
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PersonalInformationAddressSuccessImpl
    implements PersonalInformationAddressSuccess {
  const _$PersonalInformationAddressSuccessImpl(
      {required this.city, required this.state});

  factory _$PersonalInformationAddressSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PersonalInformationAddressSuccessImplFromJson(json);

  @override
  final String? city;
  @override
  final String? state;

  @override
  String toString() {
    return 'PersonalInformationAddress(city: $city, state: $state)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalInformationAddressSuccessImpl &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, city, state);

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
      {required final String? city,
      required final String? state}) = _$PersonalInformationAddressSuccessImpl;

  factory PersonalInformationAddressSuccess.fromJson(
          Map<String, dynamic> json) =
      _$PersonalInformationAddressSuccessImpl.fromJson;

  @override
  String? get city;
  @override
  String? get state;
  @override
  @JsonKey(ignore: true)
  _$$PersonalInformationAddressSuccessImplCopyWith<
          _$PersonalInformationAddressSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PersonalInformationProfessionalStatus
    _$PersonalInformationProfessionalStatusFromJson(Map<String, dynamic> json) {
  return PersonalInformationProfessionalStatusSuccess.fromJson(json);
}

/// @nodoc
mixin _$PersonalInformationProfessionalStatus {
  bool get isPublicServant => throw _privateConstructorUsedError;
  bool get hasMEI => throw _privateConstructorUsedError;
  bool get isPartner => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PersonalInformationProfessionalStatusCopyWith<
          PersonalInformationProfessionalStatus>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PersonalInformationProfessionalStatusCopyWith<$Res> {
  factory $PersonalInformationProfessionalStatusCopyWith(
          PersonalInformationProfessionalStatus value,
          $Res Function(PersonalInformationProfessionalStatus) then) =
      _$PersonalInformationProfessionalStatusCopyWithImpl<$Res,
          PersonalInformationProfessionalStatus>;
  @useResult
  $Res call({bool isPublicServant, bool hasMEI, bool isPartner});
}

/// @nodoc
class _$PersonalInformationProfessionalStatusCopyWithImpl<$Res,
        $Val extends PersonalInformationProfessionalStatus>
    implements $PersonalInformationProfessionalStatusCopyWith<$Res> {
  _$PersonalInformationProfessionalStatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isPublicServant = null,
    Object? hasMEI = null,
    Object? isPartner = null,
  }) {
    return _then(_value.copyWith(
      isPublicServant: null == isPublicServant
          ? _value.isPublicServant
          : isPublicServant // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMEI: null == hasMEI
          ? _value.hasMEI
          : hasMEI // ignore: cast_nullable_to_non_nullable
              as bool,
      isPartner: null == isPartner
          ? _value.isPartner
          : isPartner // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PersonalInformationProfessionalStatusSuccessImplCopyWith<$Res>
    implements $PersonalInformationProfessionalStatusCopyWith<$Res> {
  factory _$$PersonalInformationProfessionalStatusSuccessImplCopyWith(
          _$PersonalInformationProfessionalStatusSuccessImpl value,
          $Res Function(_$PersonalInformationProfessionalStatusSuccessImpl)
              then) =
      __$$PersonalInformationProfessionalStatusSuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isPublicServant, bool hasMEI, bool isPartner});
}

/// @nodoc
class __$$PersonalInformationProfessionalStatusSuccessImplCopyWithImpl<$Res>
    extends _$PersonalInformationProfessionalStatusCopyWithImpl<$Res,
        _$PersonalInformationProfessionalStatusSuccessImpl>
    implements
        _$$PersonalInformationProfessionalStatusSuccessImplCopyWith<$Res> {
  __$$PersonalInformationProfessionalStatusSuccessImplCopyWithImpl(
      _$PersonalInformationProfessionalStatusSuccessImpl _value,
      $Res Function(_$PersonalInformationProfessionalStatusSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isPublicServant = null,
    Object? hasMEI = null,
    Object? isPartner = null,
  }) {
    return _then(_$PersonalInformationProfessionalStatusSuccessImpl(
      isPublicServant: null == isPublicServant
          ? _value.isPublicServant
          : isPublicServant // ignore: cast_nullable_to_non_nullable
              as bool,
      hasMEI: null == hasMEI
          ? _value.hasMEI
          : hasMEI // ignore: cast_nullable_to_non_nullable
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
class _$PersonalInformationProfessionalStatusSuccessImpl
    implements PersonalInformationProfessionalStatusSuccess {
  const _$PersonalInformationProfessionalStatusSuccessImpl(
      {required this.isPublicServant,
      required this.hasMEI,
      required this.isPartner});

  factory _$PersonalInformationProfessionalStatusSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$PersonalInformationProfessionalStatusSuccessImplFromJson(json);

  @override
  final bool isPublicServant;
  @override
  final bool hasMEI;
  @override
  final bool isPartner;

  @override
  String toString() {
    return 'PersonalInformationProfessionalStatus(isPublicServant: $isPublicServant, hasMEI: $hasMEI, isPartner: $isPartner)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalInformationProfessionalStatusSuccessImpl &&
            (identical(other.isPublicServant, isPublicServant) ||
                other.isPublicServant == isPublicServant) &&
            (identical(other.hasMEI, hasMEI) || other.hasMEI == hasMEI) &&
            (identical(other.isPartner, isPartner) ||
                other.isPartner == isPartner));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, isPublicServant, hasMEI, isPartner);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PersonalInformationProfessionalStatusSuccessImplCopyWith<
          _$PersonalInformationProfessionalStatusSuccessImpl>
      get copyWith =>
          __$$PersonalInformationProfessionalStatusSuccessImplCopyWithImpl<
                  _$PersonalInformationProfessionalStatusSuccessImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PersonalInformationProfessionalStatusSuccessImplToJson(
      this,
    );
  }
}

abstract class PersonalInformationProfessionalStatusSuccess
    implements PersonalInformationProfessionalStatus {
  const factory PersonalInformationProfessionalStatusSuccess(
          {required final bool isPublicServant,
          required final bool hasMEI,
          required final bool isPartner}) =
      _$PersonalInformationProfessionalStatusSuccessImpl;

  factory PersonalInformationProfessionalStatusSuccess.fromJson(
          Map<String, dynamic> json) =
      _$PersonalInformationProfessionalStatusSuccessImpl.fromJson;

  @override
  bool get isPublicServant;
  @override
  bool get hasMEI;
  @override
  bool get isPartner;
  @override
  @JsonKey(ignore: true)
  _$$PersonalInformationProfessionalStatusSuccessImplCopyWith<
          _$PersonalInformationProfessionalStatusSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

EnterpriseInformation _$EnterpriseInformationFromJson(
    Map<String, dynamic> json) {
  return EnterpriseInformationSuccess.fromJson(json);
}

/// @nodoc
mixin _$EnterpriseInformation {
  EnterpriseAddress get enterpriseAddress => throw _privateConstructorUsedError;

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
  $Res call({EnterpriseAddress enterpriseAddress});

  $EnterpriseAddressCopyWith<$Res> get enterpriseAddress;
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
    Object? enterpriseAddress = null,
  }) {
    return _then(_value.copyWith(
      enterpriseAddress: null == enterpriseAddress
          ? _value.enterpriseAddress
          : enterpriseAddress // ignore: cast_nullable_to_non_nullable
              as EnterpriseAddress,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $EnterpriseAddressCopyWith<$Res> get enterpriseAddress {
    return $EnterpriseAddressCopyWith<$Res>(_value.enterpriseAddress, (value) {
      return _then(_value.copyWith(enterpriseAddress: value) as $Val);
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
  $Res call({EnterpriseAddress enterpriseAddress});

  @override
  $EnterpriseAddressCopyWith<$Res> get enterpriseAddress;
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
    Object? enterpriseAddress = null,
  }) {
    return _then(_$EnterpriseInformationSuccessImpl(
      enterpriseAddress: null == enterpriseAddress
          ? _value.enterpriseAddress
          : enterpriseAddress // ignore: cast_nullable_to_non_nullable
              as EnterpriseAddress,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EnterpriseInformationSuccessImpl
    implements EnterpriseInformationSuccess {
  const _$EnterpriseInformationSuccessImpl({required this.enterpriseAddress});

  factory _$EnterpriseInformationSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$EnterpriseInformationSuccessImplFromJson(json);

  @override
  final EnterpriseAddress enterpriseAddress;

  @override
  String toString() {
    return 'EnterpriseInformation(enterpriseAddress: $enterpriseAddress)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnterpriseInformationSuccessImpl &&
            (identical(other.enterpriseAddress, enterpriseAddress) ||
                other.enterpriseAddress == enterpriseAddress));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, enterpriseAddress);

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
          {required final EnterpriseAddress enterpriseAddress}) =
      _$EnterpriseInformationSuccessImpl;

  factory EnterpriseInformationSuccess.fromJson(Map<String, dynamic> json) =
      _$EnterpriseInformationSuccessImpl.fromJson;

  @override
  EnterpriseAddress get enterpriseAddress;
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
  String get street => throw _privateConstructorUsedError;
  String get number => throw _privateConstructorUsedError;
  String get neighborhood => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;
  String get zipCode => throw _privateConstructorUsedError;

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
      {String street,
      String number,
      String neighborhood,
      String city,
      String state,
      String zipCode});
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
    Object? street = null,
    Object? number = null,
    Object? neighborhood = null,
    Object? city = null,
    Object? state = null,
    Object? zipCode = null,
  }) {
    return _then(_value.copyWith(
      street: null == street
          ? _value.street
          : street // ignore: cast_nullable_to_non_nullable
              as String,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
      neighborhood: null == neighborhood
          ? _value.neighborhood
          : neighborhood // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      zipCode: null == zipCode
          ? _value.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String,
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
      {String street,
      String number,
      String neighborhood,
      String city,
      String state,
      String zipCode});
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
    Object? street = null,
    Object? number = null,
    Object? neighborhood = null,
    Object? city = null,
    Object? state = null,
    Object? zipCode = null,
  }) {
    return _then(_$EnterpriseAddressImpl(
      street: null == street
          ? _value.street
          : street // ignore: cast_nullable_to_non_nullable
              as String,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
      neighborhood: null == neighborhood
          ? _value.neighborhood
          : neighborhood // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      zipCode: null == zipCode
          ? _value.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EnterpriseAddressImpl implements _EnterpriseAddress {
  _$EnterpriseAddressImpl(
      {required this.street,
      required this.number,
      required this.neighborhood,
      required this.city,
      required this.state,
      required this.zipCode});

  factory _$EnterpriseAddressImpl.fromJson(Map<String, dynamic> json) =>
      _$$EnterpriseAddressImplFromJson(json);

  @override
  final String street;
  @override
  final String number;
  @override
  final String neighborhood;
  @override
  final String city;
  @override
  final String state;
  @override
  final String zipCode;

  @override
  String toString() {
    return 'EnterpriseAddress(street: $street, number: $number, neighborhood: $neighborhood, city: $city, state: $state, zipCode: $zipCode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnterpriseAddressImpl &&
            (identical(other.street, street) || other.street == street) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.neighborhood, neighborhood) ||
                other.neighborhood == neighborhood) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.zipCode, zipCode) || other.zipCode == zipCode));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, street, number, neighborhood, city, state, zipCode);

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
      {required final String street,
      required final String number,
      required final String neighborhood,
      required final String city,
      required final String state,
      required final String zipCode}) = _$EnterpriseAddressImpl;

  factory _EnterpriseAddress.fromJson(Map<String, dynamic> json) =
      _$EnterpriseAddressImpl.fromJson;

  @override
  String get street;
  @override
  String get number;
  @override
  String get neighborhood;
  @override
  String get city;
  @override
  String get state;
  @override
  String get zipCode;
  @override
  @JsonKey(ignore: true)
  _$$EnterpriseAddressImplCopyWith<_$EnterpriseAddressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
