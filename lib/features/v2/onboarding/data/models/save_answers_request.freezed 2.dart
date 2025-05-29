// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'save_answers_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SaveAnswersRequest _$SaveAnswersRequestFromJson(Map<String, dynamic> json) {
  return _SaveAnswersRequest.fromJson(json);
}

/// @nodoc
mixin _$SaveAnswersRequest {
  @JsonKey(name: 'personal-information')
  PersonalInformation? get personalInformation =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'enterprise-information')
  EnterpriseInformation? get enterpriseInformation =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'face-recognition')
  FaceRecon? get faceRecognition => throw _privateConstructorUsedError;
  OpeningStep get currentStep => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SaveAnswersRequestCopyWith<SaveAnswersRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SaveAnswersRequestCopyWith<$Res> {
  factory $SaveAnswersRequestCopyWith(
          SaveAnswersRequest value, $Res Function(SaveAnswersRequest) then) =
      _$SaveAnswersRequestCopyWithImpl<$Res, SaveAnswersRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'personal-information')
      PersonalInformation? personalInformation,
      @JsonKey(name: 'enterprise-information')
      EnterpriseInformation? enterpriseInformation,
      @JsonKey(name: 'face-recognition') FaceRecon? faceRecognition,
      OpeningStep currentStep});

  $PersonalInformationCopyWith<$Res>? get personalInformation;
  $EnterpriseInformationCopyWith<$Res>? get enterpriseInformation;
  $FaceReconCopyWith<$Res>? get faceRecognition;
}

/// @nodoc
class _$SaveAnswersRequestCopyWithImpl<$Res, $Val extends SaveAnswersRequest>
    implements $SaveAnswersRequestCopyWith<$Res> {
  _$SaveAnswersRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? personalInformation = freezed,
    Object? enterpriseInformation = freezed,
    Object? faceRecognition = freezed,
    Object? currentStep = null,
  }) {
    return _then(_value.copyWith(
      personalInformation: freezed == personalInformation
          ? _value.personalInformation
          : personalInformation // ignore: cast_nullable_to_non_nullable
              as PersonalInformation?,
      enterpriseInformation: freezed == enterpriseInformation
          ? _value.enterpriseInformation
          : enterpriseInformation // ignore: cast_nullable_to_non_nullable
              as EnterpriseInformation?,
      faceRecognition: freezed == faceRecognition
          ? _value.faceRecognition
          : faceRecognition // ignore: cast_nullable_to_non_nullable
              as FaceRecon?,
      currentStep: null == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as OpeningStep,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PersonalInformationCopyWith<$Res>? get personalInformation {
    if (_value.personalInformation == null) {
      return null;
    }

    return $PersonalInformationCopyWith<$Res>(_value.personalInformation!,
        (value) {
      return _then(_value.copyWith(personalInformation: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $EnterpriseInformationCopyWith<$Res>? get enterpriseInformation {
    if (_value.enterpriseInformation == null) {
      return null;
    }

    return $EnterpriseInformationCopyWith<$Res>(_value.enterpriseInformation!,
        (value) {
      return _then(_value.copyWith(enterpriseInformation: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $FaceReconCopyWith<$Res>? get faceRecognition {
    if (_value.faceRecognition == null) {
      return null;
    }

    return $FaceReconCopyWith<$Res>(_value.faceRecognition!, (value) {
      return _then(_value.copyWith(faceRecognition: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SaveAnswersRequestImplCopyWith<$Res>
    implements $SaveAnswersRequestCopyWith<$Res> {
  factory _$$SaveAnswersRequestImplCopyWith(_$SaveAnswersRequestImpl value,
          $Res Function(_$SaveAnswersRequestImpl) then) =
      __$$SaveAnswersRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'personal-information')
      PersonalInformation? personalInformation,
      @JsonKey(name: 'enterprise-information')
      EnterpriseInformation? enterpriseInformation,
      @JsonKey(name: 'face-recognition') FaceRecon? faceRecognition,
      OpeningStep currentStep});

  @override
  $PersonalInformationCopyWith<$Res>? get personalInformation;
  @override
  $EnterpriseInformationCopyWith<$Res>? get enterpriseInformation;
  @override
  $FaceReconCopyWith<$Res>? get faceRecognition;
}

/// @nodoc
class __$$SaveAnswersRequestImplCopyWithImpl<$Res>
    extends _$SaveAnswersRequestCopyWithImpl<$Res, _$SaveAnswersRequestImpl>
    implements _$$SaveAnswersRequestImplCopyWith<$Res> {
  __$$SaveAnswersRequestImplCopyWithImpl(_$SaveAnswersRequestImpl _value,
      $Res Function(_$SaveAnswersRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? personalInformation = freezed,
    Object? enterpriseInformation = freezed,
    Object? faceRecognition = freezed,
    Object? currentStep = null,
  }) {
    return _then(_$SaveAnswersRequestImpl(
      personalInformation: freezed == personalInformation
          ? _value.personalInformation
          : personalInformation // ignore: cast_nullable_to_non_nullable
              as PersonalInformation?,
      enterpriseInformation: freezed == enterpriseInformation
          ? _value.enterpriseInformation
          : enterpriseInformation // ignore: cast_nullable_to_non_nullable
              as EnterpriseInformation?,
      faceRecognition: freezed == faceRecognition
          ? _value.faceRecognition
          : faceRecognition // ignore: cast_nullable_to_non_nullable
              as FaceRecon?,
      currentStep: null == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as OpeningStep,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SaveAnswersRequestImpl implements _SaveAnswersRequest {
  const _$SaveAnswersRequestImpl(
      {@JsonKey(name: 'personal-information') this.personalInformation,
      @JsonKey(name: 'enterprise-information') this.enterpriseInformation,
      @JsonKey(name: 'face-recognition') this.faceRecognition,
      required this.currentStep});

  factory _$SaveAnswersRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SaveAnswersRequestImplFromJson(json);

  @override
  @JsonKey(name: 'personal-information')
  final PersonalInformation? personalInformation;
  @override
  @JsonKey(name: 'enterprise-information')
  final EnterpriseInformation? enterpriseInformation;
  @override
  @JsonKey(name: 'face-recognition')
  final FaceRecon? faceRecognition;
  @override
  final OpeningStep currentStep;

  @override
  String toString() {
    return 'SaveAnswersRequest(personalInformation: $personalInformation, enterpriseInformation: $enterpriseInformation, faceRecognition: $faceRecognition, currentStep: $currentStep)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaveAnswersRequestImpl &&
            (identical(other.personalInformation, personalInformation) ||
                other.personalInformation == personalInformation) &&
            (identical(other.enterpriseInformation, enterpriseInformation) ||
                other.enterpriseInformation == enterpriseInformation) &&
            (identical(other.faceRecognition, faceRecognition) ||
                other.faceRecognition == faceRecognition) &&
            (identical(other.currentStep, currentStep) ||
                other.currentStep == currentStep));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, personalInformation,
      enterpriseInformation, faceRecognition, currentStep);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SaveAnswersRequestImplCopyWith<_$SaveAnswersRequestImpl> get copyWith =>
      __$$SaveAnswersRequestImplCopyWithImpl<_$SaveAnswersRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SaveAnswersRequestImplToJson(
      this,
    );
  }
}

abstract class _SaveAnswersRequest implements SaveAnswersRequest {
  const factory _SaveAnswersRequest(
      {@JsonKey(name: 'personal-information')
      final PersonalInformation? personalInformation,
      @JsonKey(name: 'enterprise-information')
      final EnterpriseInformation? enterpriseInformation,
      @JsonKey(name: 'face-recognition') final FaceRecon? faceRecognition,
      required final OpeningStep currentStep}) = _$SaveAnswersRequestImpl;

  factory _SaveAnswersRequest.fromJson(Map<String, dynamic> json) =
      _$SaveAnswersRequestImpl.fromJson;

  @override
  @JsonKey(name: 'personal-information')
  PersonalInformation? get personalInformation;
  @override
  @JsonKey(name: 'enterprise-information')
  EnterpriseInformation? get enterpriseInformation;
  @override
  @JsonKey(name: 'face-recognition')
  FaceRecon? get faceRecognition;
  @override
  OpeningStep get currentStep;
  @override
  @JsonKey(ignore: true)
  _$$SaveAnswersRequestImplCopyWith<_$SaveAnswersRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FaceRecon _$FaceReconFromJson(Map<String, dynamic> json) {
  return _FaceRecon.fromJson(json);
}

/// @nodoc
mixin _$FaceRecon {
  String get key => throw _privateConstructorUsedError;
  String get sessionId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FaceReconCopyWith<FaceRecon> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FaceReconCopyWith<$Res> {
  factory $FaceReconCopyWith(FaceRecon value, $Res Function(FaceRecon) then) =
      _$FaceReconCopyWithImpl<$Res, FaceRecon>;
  @useResult
  $Res call({String key, String sessionId});
}

/// @nodoc
class _$FaceReconCopyWithImpl<$Res, $Val extends FaceRecon>
    implements $FaceReconCopyWith<$Res> {
  _$FaceReconCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? sessionId = null,
  }) {
    return _then(_value.copyWith(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      sessionId: null == sessionId
          ? _value.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FaceReconImplCopyWith<$Res>
    implements $FaceReconCopyWith<$Res> {
  factory _$$FaceReconImplCopyWith(
          _$FaceReconImpl value, $Res Function(_$FaceReconImpl) then) =
      __$$FaceReconImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key, String sessionId});
}

/// @nodoc
class __$$FaceReconImplCopyWithImpl<$Res>
    extends _$FaceReconCopyWithImpl<$Res, _$FaceReconImpl>
    implements _$$FaceReconImplCopyWith<$Res> {
  __$$FaceReconImplCopyWithImpl(
      _$FaceReconImpl _value, $Res Function(_$FaceReconImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? sessionId = null,
  }) {
    return _then(_$FaceReconImpl(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      sessionId: null == sessionId
          ? _value.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FaceReconImpl implements _FaceRecon {
  const _$FaceReconImpl({required this.key, required this.sessionId});

  factory _$FaceReconImpl.fromJson(Map<String, dynamic> json) =>
      _$$FaceReconImplFromJson(json);

  @override
  final String key;
  @override
  final String sessionId;

  @override
  String toString() {
    return 'FaceRecon(key: $key, sessionId: $sessionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FaceReconImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, key, sessionId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FaceReconImplCopyWith<_$FaceReconImpl> get copyWith =>
      __$$FaceReconImplCopyWithImpl<_$FaceReconImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FaceReconImplToJson(
      this,
    );
  }
}

abstract class _FaceRecon implements FaceRecon {
  const factory _FaceRecon(
      {required final String key,
      required final String sessionId}) = _$FaceReconImpl;

  factory _FaceRecon.fromJson(Map<String, dynamic> json) =
      _$FaceReconImpl.fromJson;

  @override
  String get key;
  @override
  String get sessionId;
  @override
  @JsonKey(ignore: true)
  _$$FaceReconImplCopyWith<_$FaceReconImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PersonalInformation _$PersonalInformationFromJson(Map<String, dynamic> json) {
  return _PersonalInformation.fromJson(json);
}

/// @nodoc
mixin _$PersonalInformation {
  String get rg => throw _privateConstructorUsedError;
  String get cpf => throw _privateConstructorUsedError;
  String get birthDate => throw _privateConstructorUsedError;
  String get maritalStatus => throw _privateConstructorUsedError;
  String get motherName => throw _privateConstructorUsedError;
  String get placeOfBirth => throw _privateConstructorUsedError;
  bool get isPublicServant => throw _privateConstructorUsedError;
  bool get hasMei => throw _privateConstructorUsedError;
  bool get isPartner => throw _privateConstructorUsedError;
  String? get matrimonialRegime => throw _privateConstructorUsedError;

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
      {String rg,
      String cpf,
      String birthDate,
      String maritalStatus,
      String motherName,
      String placeOfBirth,
      bool isPublicServant,
      bool hasMei,
      bool isPartner,
      String? matrimonialRegime});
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
    Object? rg = null,
    Object? cpf = null,
    Object? birthDate = null,
    Object? maritalStatus = null,
    Object? motherName = null,
    Object? placeOfBirth = null,
    Object? isPublicServant = null,
    Object? hasMei = null,
    Object? isPartner = null,
    Object? matrimonialRegime = freezed,
  }) {
    return _then(_value.copyWith(
      rg: null == rg
          ? _value.rg
          : rg // ignore: cast_nullable_to_non_nullable
              as String,
      cpf: null == cpf
          ? _value.cpf
          : cpf // ignore: cast_nullable_to_non_nullable
              as String,
      birthDate: null == birthDate
          ? _value.birthDate
          : birthDate // ignore: cast_nullable_to_non_nullable
              as String,
      maritalStatus: null == maritalStatus
          ? _value.maritalStatus
          : maritalStatus // ignore: cast_nullable_to_non_nullable
              as String,
      motherName: null == motherName
          ? _value.motherName
          : motherName // ignore: cast_nullable_to_non_nullable
              as String,
      placeOfBirth: null == placeOfBirth
          ? _value.placeOfBirth
          : placeOfBirth // ignore: cast_nullable_to_non_nullable
              as String,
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
      matrimonialRegime: freezed == matrimonialRegime
          ? _value.matrimonialRegime
          : matrimonialRegime // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PersonalInformationImplCopyWith<$Res>
    implements $PersonalInformationCopyWith<$Res> {
  factory _$$PersonalInformationImplCopyWith(_$PersonalInformationImpl value,
          $Res Function(_$PersonalInformationImpl) then) =
      __$$PersonalInformationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String rg,
      String cpf,
      String birthDate,
      String maritalStatus,
      String motherName,
      String placeOfBirth,
      bool isPublicServant,
      bool hasMei,
      bool isPartner,
      String? matrimonialRegime});
}

/// @nodoc
class __$$PersonalInformationImplCopyWithImpl<$Res>
    extends _$PersonalInformationCopyWithImpl<$Res, _$PersonalInformationImpl>
    implements _$$PersonalInformationImplCopyWith<$Res> {
  __$$PersonalInformationImplCopyWithImpl(_$PersonalInformationImpl _value,
      $Res Function(_$PersonalInformationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rg = null,
    Object? cpf = null,
    Object? birthDate = null,
    Object? maritalStatus = null,
    Object? motherName = null,
    Object? placeOfBirth = null,
    Object? isPublicServant = null,
    Object? hasMei = null,
    Object? isPartner = null,
    Object? matrimonialRegime = freezed,
  }) {
    return _then(_$PersonalInformationImpl(
      rg: null == rg
          ? _value.rg
          : rg // ignore: cast_nullable_to_non_nullable
              as String,
      cpf: null == cpf
          ? _value.cpf
          : cpf // ignore: cast_nullable_to_non_nullable
              as String,
      birthDate: null == birthDate
          ? _value.birthDate
          : birthDate // ignore: cast_nullable_to_non_nullable
              as String,
      maritalStatus: null == maritalStatus
          ? _value.maritalStatus
          : maritalStatus // ignore: cast_nullable_to_non_nullable
              as String,
      motherName: null == motherName
          ? _value.motherName
          : motherName // ignore: cast_nullable_to_non_nullable
              as String,
      placeOfBirth: null == placeOfBirth
          ? _value.placeOfBirth
          : placeOfBirth // ignore: cast_nullable_to_non_nullable
              as String,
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
      matrimonialRegime: freezed == matrimonialRegime
          ? _value.matrimonialRegime
          : matrimonialRegime // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PersonalInformationImpl implements _PersonalInformation {
  const _$PersonalInformationImpl(
      {required this.rg,
      required this.cpf,
      required this.birthDate,
      required this.maritalStatus,
      required this.motherName,
      required this.placeOfBirth,
      required this.isPublicServant,
      required this.hasMei,
      required this.isPartner,
      required this.matrimonialRegime});

  factory _$PersonalInformationImpl.fromJson(Map<String, dynamic> json) =>
      _$$PersonalInformationImplFromJson(json);

  @override
  final String rg;
  @override
  final String cpf;
  @override
  final String birthDate;
  @override
  final String maritalStatus;
  @override
  final String motherName;
  @override
  final String placeOfBirth;
  @override
  final bool isPublicServant;
  @override
  final bool hasMei;
  @override
  final bool isPartner;
  @override
  final String? matrimonialRegime;

  @override
  String toString() {
    return 'PersonalInformation(rg: $rg, cpf: $cpf, birthDate: $birthDate, maritalStatus: $maritalStatus, motherName: $motherName, placeOfBirth: $placeOfBirth, isPublicServant: $isPublicServant, hasMei: $hasMei, isPartner: $isPartner, matrimonialRegime: $matrimonialRegime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PersonalInformationImpl &&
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
                other.isPartner == isPartner) &&
            (identical(other.matrimonialRegime, matrimonialRegime) ||
                other.matrimonialRegime == matrimonialRegime));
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
      isPartner,
      matrimonialRegime);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PersonalInformationImplCopyWith<_$PersonalInformationImpl> get copyWith =>
      __$$PersonalInformationImplCopyWithImpl<_$PersonalInformationImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PersonalInformationImplToJson(
      this,
    );
  }
}

abstract class _PersonalInformation implements PersonalInformation {
  const factory _PersonalInformation(
      {required final String rg,
      required final String cpf,
      required final String birthDate,
      required final String maritalStatus,
      required final String motherName,
      required final String placeOfBirth,
      required final bool isPublicServant,
      required final bool hasMei,
      required final bool isPartner,
      required final String? matrimonialRegime}) = _$PersonalInformationImpl;

  factory _PersonalInformation.fromJson(Map<String, dynamic> json) =
      _$PersonalInformationImpl.fromJson;

  @override
  String get rg;
  @override
  String get cpf;
  @override
  String get birthDate;
  @override
  String get maritalStatus;
  @override
  String get motherName;
  @override
  String get placeOfBirth;
  @override
  bool get isPublicServant;
  @override
  bool get hasMei;
  @override
  bool get isPartner;
  @override
  String? get matrimonialRegime;
  @override
  @JsonKey(ignore: true)
  _$$PersonalInformationImplCopyWith<_$PersonalInformationImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PlaceOfBirth _$PlaceOfBirthFromJson(Map<String, dynamic> json) {
  return _PlaceOfBirth.fromJson(json);
}

/// @nodoc
mixin _$PlaceOfBirth {
  String get state => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  int get cityId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PlaceOfBirthCopyWith<PlaceOfBirth> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlaceOfBirthCopyWith<$Res> {
  factory $PlaceOfBirthCopyWith(
          PlaceOfBirth value, $Res Function(PlaceOfBirth) then) =
      _$PlaceOfBirthCopyWithImpl<$Res, PlaceOfBirth>;
  @useResult
  $Res call({String state, String city, int cityId});
}

/// @nodoc
class _$PlaceOfBirthCopyWithImpl<$Res, $Val extends PlaceOfBirth>
    implements $PlaceOfBirthCopyWith<$Res> {
  _$PlaceOfBirthCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? state = null,
    Object? city = null,
    Object? cityId = null,
  }) {
    return _then(_value.copyWith(
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      cityId: null == cityId
          ? _value.cityId
          : cityId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlaceOfBirthImplCopyWith<$Res>
    implements $PlaceOfBirthCopyWith<$Res> {
  factory _$$PlaceOfBirthImplCopyWith(
          _$PlaceOfBirthImpl value, $Res Function(_$PlaceOfBirthImpl) then) =
      __$$PlaceOfBirthImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String state, String city, int cityId});
}

/// @nodoc
class __$$PlaceOfBirthImplCopyWithImpl<$Res>
    extends _$PlaceOfBirthCopyWithImpl<$Res, _$PlaceOfBirthImpl>
    implements _$$PlaceOfBirthImplCopyWith<$Res> {
  __$$PlaceOfBirthImplCopyWithImpl(
      _$PlaceOfBirthImpl _value, $Res Function(_$PlaceOfBirthImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? state = null,
    Object? city = null,
    Object? cityId = null,
  }) {
    return _then(_$PlaceOfBirthImpl(
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      city: null == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String,
      cityId: null == cityId
          ? _value.cityId
          : cityId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlaceOfBirthImpl implements _PlaceOfBirth {
  const _$PlaceOfBirthImpl(
      {required this.state, required this.city, required this.cityId});

  factory _$PlaceOfBirthImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlaceOfBirthImplFromJson(json);

  @override
  final String state;
  @override
  final String city;
  @override
  final int cityId;

  @override
  String toString() {
    return 'PlaceOfBirth(state: $state, city: $city, cityId: $cityId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlaceOfBirthImpl &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.cityId, cityId) || other.cityId == cityId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, state, city, cityId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PlaceOfBirthImplCopyWith<_$PlaceOfBirthImpl> get copyWith =>
      __$$PlaceOfBirthImplCopyWithImpl<_$PlaceOfBirthImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlaceOfBirthImplToJson(
      this,
    );
  }
}

abstract class _PlaceOfBirth implements PlaceOfBirth {
  const factory _PlaceOfBirth(
      {required final String state,
      required final String city,
      required final int cityId}) = _$PlaceOfBirthImpl;

  factory _PlaceOfBirth.fromJson(Map<String, dynamic> json) =
      _$PlaceOfBirthImpl.fromJson;

  @override
  String get state;
  @override
  String get city;
  @override
  int get cityId;
  @override
  @JsonKey(ignore: true)
  _$$PlaceOfBirthImplCopyWith<_$PlaceOfBirthImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EnterpriseInformation _$EnterpriseInformationFromJson(
    Map<String, dynamic> json) {
  return _EnterpriseInformation.fromJson(json);
}

/// @nodoc
mixin _$EnterpriseInformation {
  String? get iptuFile => throw _privateConstructorUsedError;
  String? get rentalContractFile => throw _privateConstructorUsedError;
  Address get address => throw _privateConstructorUsedError;
  bool get isVirtualOfficeOptant => throw _privateConstructorUsedError;
  bool get hasOtherPartners => throw _privateConstructorUsedError;
  String get tradingName => throw _privateConstructorUsedError;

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
      {String? iptuFile,
      String? rentalContractFile,
      Address address,
      bool isVirtualOfficeOptant,
      bool hasOtherPartners,
      String tradingName});

  $AddressCopyWith<$Res> get address;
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
    Object? iptuFile = freezed,
    Object? rentalContractFile = freezed,
    Object? address = null,
    Object? isVirtualOfficeOptant = null,
    Object? hasOtherPartners = null,
    Object? tradingName = null,
  }) {
    return _then(_value.copyWith(
      iptuFile: freezed == iptuFile
          ? _value.iptuFile
          : iptuFile // ignore: cast_nullable_to_non_nullable
              as String?,
      rentalContractFile: freezed == rentalContractFile
          ? _value.rentalContractFile
          : rentalContractFile // ignore: cast_nullable_to_non_nullable
              as String?,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as Address,
      isVirtualOfficeOptant: null == isVirtualOfficeOptant
          ? _value.isVirtualOfficeOptant
          : isVirtualOfficeOptant // ignore: cast_nullable_to_non_nullable
              as bool,
      hasOtherPartners: null == hasOtherPartners
          ? _value.hasOtherPartners
          : hasOtherPartners // ignore: cast_nullable_to_non_nullable
              as bool,
      tradingName: null == tradingName
          ? _value.tradingName
          : tradingName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $AddressCopyWith<$Res> get address {
    return $AddressCopyWith<$Res>(_value.address, (value) {
      return _then(_value.copyWith(address: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EnterpriseInformationImplCopyWith<$Res>
    implements $EnterpriseInformationCopyWith<$Res> {
  factory _$$EnterpriseInformationImplCopyWith(
          _$EnterpriseInformationImpl value,
          $Res Function(_$EnterpriseInformationImpl) then) =
      __$$EnterpriseInformationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? iptuFile,
      String? rentalContractFile,
      Address address,
      bool isVirtualOfficeOptant,
      bool hasOtherPartners,
      String tradingName});

  @override
  $AddressCopyWith<$Res> get address;
}

/// @nodoc
class __$$EnterpriseInformationImplCopyWithImpl<$Res>
    extends _$EnterpriseInformationCopyWithImpl<$Res,
        _$EnterpriseInformationImpl>
    implements _$$EnterpriseInformationImplCopyWith<$Res> {
  __$$EnterpriseInformationImplCopyWithImpl(_$EnterpriseInformationImpl _value,
      $Res Function(_$EnterpriseInformationImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? iptuFile = freezed,
    Object? rentalContractFile = freezed,
    Object? address = null,
    Object? isVirtualOfficeOptant = null,
    Object? hasOtherPartners = null,
    Object? tradingName = null,
  }) {
    return _then(_$EnterpriseInformationImpl(
      iptuFile: freezed == iptuFile
          ? _value.iptuFile
          : iptuFile // ignore: cast_nullable_to_non_nullable
              as String?,
      rentalContractFile: freezed == rentalContractFile
          ? _value.rentalContractFile
          : rentalContractFile // ignore: cast_nullable_to_non_nullable
              as String?,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as Address,
      isVirtualOfficeOptant: null == isVirtualOfficeOptant
          ? _value.isVirtualOfficeOptant
          : isVirtualOfficeOptant // ignore: cast_nullable_to_non_nullable
              as bool,
      hasOtherPartners: null == hasOtherPartners
          ? _value.hasOtherPartners
          : hasOtherPartners // ignore: cast_nullable_to_non_nullable
              as bool,
      tradingName: null == tradingName
          ? _value.tradingName
          : tradingName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EnterpriseInformationImpl implements _EnterpriseInformation {
  const _$EnterpriseInformationImpl(
      {this.iptuFile,
      this.rentalContractFile,
      required this.address,
      required this.isVirtualOfficeOptant,
      required this.hasOtherPartners,
      required this.tradingName});

  factory _$EnterpriseInformationImpl.fromJson(Map<String, dynamic> json) =>
      _$$EnterpriseInformationImplFromJson(json);

  @override
  final String? iptuFile;
  @override
  final String? rentalContractFile;
  @override
  final Address address;
  @override
  final bool isVirtualOfficeOptant;
  @override
  final bool hasOtherPartners;
  @override
  final String tradingName;

  @override
  String toString() {
    return 'EnterpriseInformation(iptuFile: $iptuFile, rentalContractFile: $rentalContractFile, address: $address, isVirtualOfficeOptant: $isVirtualOfficeOptant, hasOtherPartners: $hasOtherPartners, tradingName: $tradingName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnterpriseInformationImpl &&
            (identical(other.iptuFile, iptuFile) ||
                other.iptuFile == iptuFile) &&
            (identical(other.rentalContractFile, rentalContractFile) ||
                other.rentalContractFile == rentalContractFile) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.isVirtualOfficeOptant, isVirtualOfficeOptant) ||
                other.isVirtualOfficeOptant == isVirtualOfficeOptant) &&
            (identical(other.hasOtherPartners, hasOtherPartners) ||
                other.hasOtherPartners == hasOtherPartners) &&
            (identical(other.tradingName, tradingName) ||
                other.tradingName == tradingName));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, iptuFile, rentalContractFile,
      address, isVirtualOfficeOptant, hasOtherPartners, tradingName);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EnterpriseInformationImplCopyWith<_$EnterpriseInformationImpl>
      get copyWith => __$$EnterpriseInformationImplCopyWithImpl<
          _$EnterpriseInformationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EnterpriseInformationImplToJson(
      this,
    );
  }
}

abstract class _EnterpriseInformation implements EnterpriseInformation {
  const factory _EnterpriseInformation(
      {final String? iptuFile,
      final String? rentalContractFile,
      required final Address address,
      required final bool isVirtualOfficeOptant,
      required final bool hasOtherPartners,
      required final String tradingName}) = _$EnterpriseInformationImpl;

  factory _EnterpriseInformation.fromJson(Map<String, dynamic> json) =
      _$EnterpriseInformationImpl.fromJson;

  @override
  String? get iptuFile;
  @override
  String? get rentalContractFile;
  @override
  Address get address;
  @override
  bool get isVirtualOfficeOptant;
  @override
  bool get hasOtherPartners;
  @override
  String get tradingName;
  @override
  @JsonKey(ignore: true)
  _$$EnterpriseInformationImplCopyWith<_$EnterpriseInformationImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Address _$AddressFromJson(Map<String, dynamic> json) {
  return _Address.fromJson(json);
}

/// @nodoc
mixin _$Address {
  String? get city => throw _privateConstructorUsedError;
  String? get state => throw _privateConstructorUsedError;
  String? get street => throw _privateConstructorUsedError;
  String? get number => throw _privateConstructorUsedError;
  String? get neighborhood => throw _privateConstructorUsedError;
  String? get complement => throw _privateConstructorUsedError;
  String? get zipCode => throw _privateConstructorUsedError;
  EnterprisePropertyType? get addressType => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AddressCopyWith<Address> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddressCopyWith<$Res> {
  factory $AddressCopyWith(Address value, $Res Function(Address) then) =
      _$AddressCopyWithImpl<$Res, Address>;
  @useResult
  $Res call(
      {String? city,
      String? state,
      String? street,
      String? number,
      String? neighborhood,
      String? complement,
      String? zipCode,
      EnterprisePropertyType? addressType});
}

/// @nodoc
class _$AddressCopyWithImpl<$Res, $Val extends Address>
    implements $AddressCopyWith<$Res> {
  _$AddressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? city = freezed,
    Object? state = freezed,
    Object? street = freezed,
    Object? number = freezed,
    Object? neighborhood = freezed,
    Object? complement = freezed,
    Object? zipCode = freezed,
    Object? addressType = freezed,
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
      complement: freezed == complement
          ? _value.complement
          : complement // ignore: cast_nullable_to_non_nullable
              as String?,
      zipCode: freezed == zipCode
          ? _value.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String?,
      addressType: freezed == addressType
          ? _value.addressType
          : addressType // ignore: cast_nullable_to_non_nullable
              as EnterprisePropertyType?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AddressImplCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$$AddressImplCopyWith(
          _$AddressImpl value, $Res Function(_$AddressImpl) then) =
      __$$AddressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? city,
      String? state,
      String? street,
      String? number,
      String? neighborhood,
      String? complement,
      String? zipCode,
      EnterprisePropertyType? addressType});
}

/// @nodoc
class __$$AddressImplCopyWithImpl<$Res>
    extends _$AddressCopyWithImpl<$Res, _$AddressImpl>
    implements _$$AddressImplCopyWith<$Res> {
  __$$AddressImplCopyWithImpl(
      _$AddressImpl _value, $Res Function(_$AddressImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? city = freezed,
    Object? state = freezed,
    Object? street = freezed,
    Object? number = freezed,
    Object? neighborhood = freezed,
    Object? complement = freezed,
    Object? zipCode = freezed,
    Object? addressType = freezed,
  }) {
    return _then(_$AddressImpl(
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as String?,
      state: freezed == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String?,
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
      complement: freezed == complement
          ? _value.complement
          : complement // ignore: cast_nullable_to_non_nullable
              as String?,
      zipCode: freezed == zipCode
          ? _value.zipCode
          : zipCode // ignore: cast_nullable_to_non_nullable
              as String?,
      addressType: freezed == addressType
          ? _value.addressType
          : addressType // ignore: cast_nullable_to_non_nullable
              as EnterprisePropertyType?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AddressImpl implements _Address {
  const _$AddressImpl(
      {required this.city,
      required this.state,
      required this.street,
      required this.number,
      required this.neighborhood,
      required this.complement,
      required this.zipCode,
      required this.addressType});

  factory _$AddressImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddressImplFromJson(json);

  @override
  final String? city;
  @override
  final String? state;
  @override
  final String? street;
  @override
  final String? number;
  @override
  final String? neighborhood;
  @override
  final String? complement;
  @override
  final String? zipCode;
  @override
  final EnterprisePropertyType? addressType;

  @override
  String toString() {
    return 'Address(city: $city, state: $state, street: $street, number: $number, neighborhood: $neighborhood, complement: $complement, zipCode: $zipCode, addressType: $addressType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddressImpl &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.street, street) || other.street == street) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.neighborhood, neighborhood) ||
                other.neighborhood == neighborhood) &&
            (identical(other.complement, complement) ||
                other.complement == complement) &&
            (identical(other.zipCode, zipCode) || other.zipCode == zipCode) &&
            (identical(other.addressType, addressType) ||
                other.addressType == addressType));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, city, state, street, number,
      neighborhood, complement, zipCode, addressType);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AddressImplCopyWith<_$AddressImpl> get copyWith =>
      __$$AddressImplCopyWithImpl<_$AddressImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddressImplToJson(
      this,
    );
  }
}

abstract class _Address implements Address {
  const factory _Address(
      {required final String? city,
      required final String? state,
      required final String? street,
      required final String? number,
      required final String? neighborhood,
      required final String? complement,
      required final String? zipCode,
      required final EnterprisePropertyType? addressType}) = _$AddressImpl;

  factory _Address.fromJson(Map<String, dynamic> json) = _$AddressImpl.fromJson;

  @override
  String? get city;
  @override
  String? get state;
  @override
  String? get street;
  @override
  String? get number;
  @override
  String? get neighborhood;
  @override
  String? get complement;
  @override
  String? get zipCode;
  @override
  EnterprisePropertyType? get addressType;
  @override
  @JsonKey(ignore: true)
  _$$AddressImplCopyWith<_$AddressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
