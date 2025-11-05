// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'save_answers_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SaveAnswersRequest {

 PersonalInformation? get personalInformation; EnterpriseInformation? get enterpriseInformation; FaceRecon? get faceRecognition; OpeningStep get currentStep;
/// Create a copy of SaveAnswersRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveAnswersRequestCopyWith<SaveAnswersRequest> get copyWith => _$SaveAnswersRequestCopyWithImpl<SaveAnswersRequest>(this as SaveAnswersRequest, _$identity);

  /// Serializes this SaveAnswersRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveAnswersRequest&&(identical(other.personalInformation, personalInformation) || other.personalInformation == personalInformation)&&(identical(other.enterpriseInformation, enterpriseInformation) || other.enterpriseInformation == enterpriseInformation)&&(identical(other.faceRecognition, faceRecognition) || other.faceRecognition == faceRecognition)&&(identical(other.currentStep, currentStep) || other.currentStep == currentStep));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,personalInformation,enterpriseInformation,faceRecognition,currentStep);

@override
String toString() {
  return 'SaveAnswersRequest(personalInformation: $personalInformation, enterpriseInformation: $enterpriseInformation, faceRecognition: $faceRecognition, currentStep: $currentStep)';
}


}

/// @nodoc
abstract mixin class $SaveAnswersRequestCopyWith<$Res>  {
  factory $SaveAnswersRequestCopyWith(SaveAnswersRequest value, $Res Function(SaveAnswersRequest) _then) = _$SaveAnswersRequestCopyWithImpl;
@useResult
$Res call({
 PersonalInformation? personalInformation, EnterpriseInformation? enterpriseInformation, FaceRecon? faceRecognition, OpeningStep currentStep
});


$PersonalInformationCopyWith<$Res>? get personalInformation;$EnterpriseInformationCopyWith<$Res>? get enterpriseInformation;$FaceReconCopyWith<$Res>? get faceRecognition;

}
/// @nodoc
class _$SaveAnswersRequestCopyWithImpl<$Res>
    implements $SaveAnswersRequestCopyWith<$Res> {
  _$SaveAnswersRequestCopyWithImpl(this._self, this._then);

  final SaveAnswersRequest _self;
  final $Res Function(SaveAnswersRequest) _then;

/// Create a copy of SaveAnswersRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? personalInformation = freezed,Object? enterpriseInformation = freezed,Object? faceRecognition = freezed,Object? currentStep = null,}) {
  return _then(_self.copyWith(
personalInformation: freezed == personalInformation ? _self.personalInformation : personalInformation // ignore: cast_nullable_to_non_nullable
as PersonalInformation?,enterpriseInformation: freezed == enterpriseInformation ? _self.enterpriseInformation : enterpriseInformation // ignore: cast_nullable_to_non_nullable
as EnterpriseInformation?,faceRecognition: freezed == faceRecognition ? _self.faceRecognition : faceRecognition // ignore: cast_nullable_to_non_nullable
as FaceRecon?,currentStep: null == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as OpeningStep,
  ));
}
/// Create a copy of SaveAnswersRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalInformationCopyWith<$Res>? get personalInformation {
    if (_self.personalInformation == null) {
    return null;
  }

  return $PersonalInformationCopyWith<$Res>(_self.personalInformation!, (value) {
    return _then(_self.copyWith(personalInformation: value));
  });
}/// Create a copy of SaveAnswersRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnterpriseInformationCopyWith<$Res>? get enterpriseInformation {
    if (_self.enterpriseInformation == null) {
    return null;
  }

  return $EnterpriseInformationCopyWith<$Res>(_self.enterpriseInformation!, (value) {
    return _then(_self.copyWith(enterpriseInformation: value));
  });
}/// Create a copy of SaveAnswersRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FaceReconCopyWith<$Res>? get faceRecognition {
    if (_self.faceRecognition == null) {
    return null;
  }

  return $FaceReconCopyWith<$Res>(_self.faceRecognition!, (value) {
    return _then(_self.copyWith(faceRecognition: value));
  });
}
}


/// Adds pattern-matching-related methods to [SaveAnswersRequest].
extension SaveAnswersRequestPatterns on SaveAnswersRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveAnswersRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveAnswersRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveAnswersRequest value)  $default,){
final _that = this;
switch (_that) {
case _SaveAnswersRequest():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveAnswersRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SaveAnswersRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PersonalInformation? personalInformation,  EnterpriseInformation? enterpriseInformation,  FaceRecon? faceRecognition,  OpeningStep currentStep)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveAnswersRequest() when $default != null:
return $default(_that.personalInformation,_that.enterpriseInformation,_that.faceRecognition,_that.currentStep);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PersonalInformation? personalInformation,  EnterpriseInformation? enterpriseInformation,  FaceRecon? faceRecognition,  OpeningStep currentStep)  $default,) {final _that = this;
switch (_that) {
case _SaveAnswersRequest():
return $default(_that.personalInformation,_that.enterpriseInformation,_that.faceRecognition,_that.currentStep);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PersonalInformation? personalInformation,  EnterpriseInformation? enterpriseInformation,  FaceRecon? faceRecognition,  OpeningStep currentStep)?  $default,) {final _that = this;
switch (_that) {
case _SaveAnswersRequest() when $default != null:
return $default(_that.personalInformation,_that.enterpriseInformation,_that.faceRecognition,_that.currentStep);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaveAnswersRequest implements SaveAnswersRequest {
  const _SaveAnswersRequest({this.personalInformation, this.enterpriseInformation, this.faceRecognition, required this.currentStep});
  factory _SaveAnswersRequest.fromJson(Map<String, dynamic> json) => _$SaveAnswersRequestFromJson(json);

@override final  PersonalInformation? personalInformation;
@override final  EnterpriseInformation? enterpriseInformation;
@override final  FaceRecon? faceRecognition;
@override final  OpeningStep currentStep;

/// Create a copy of SaveAnswersRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveAnswersRequestCopyWith<_SaveAnswersRequest> get copyWith => __$SaveAnswersRequestCopyWithImpl<_SaveAnswersRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaveAnswersRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveAnswersRequest&&(identical(other.personalInformation, personalInformation) || other.personalInformation == personalInformation)&&(identical(other.enterpriseInformation, enterpriseInformation) || other.enterpriseInformation == enterpriseInformation)&&(identical(other.faceRecognition, faceRecognition) || other.faceRecognition == faceRecognition)&&(identical(other.currentStep, currentStep) || other.currentStep == currentStep));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,personalInformation,enterpriseInformation,faceRecognition,currentStep);

@override
String toString() {
  return 'SaveAnswersRequest(personalInformation: $personalInformation, enterpriseInformation: $enterpriseInformation, faceRecognition: $faceRecognition, currentStep: $currentStep)';
}


}

/// @nodoc
abstract mixin class _$SaveAnswersRequestCopyWith<$Res> implements $SaveAnswersRequestCopyWith<$Res> {
  factory _$SaveAnswersRequestCopyWith(_SaveAnswersRequest value, $Res Function(_SaveAnswersRequest) _then) = __$SaveAnswersRequestCopyWithImpl;
@override @useResult
$Res call({
 PersonalInformation? personalInformation, EnterpriseInformation? enterpriseInformation, FaceRecon? faceRecognition, OpeningStep currentStep
});


@override $PersonalInformationCopyWith<$Res>? get personalInformation;@override $EnterpriseInformationCopyWith<$Res>? get enterpriseInformation;@override $FaceReconCopyWith<$Res>? get faceRecognition;

}
/// @nodoc
class __$SaveAnswersRequestCopyWithImpl<$Res>
    implements _$SaveAnswersRequestCopyWith<$Res> {
  __$SaveAnswersRequestCopyWithImpl(this._self, this._then);

  final _SaveAnswersRequest _self;
  final $Res Function(_SaveAnswersRequest) _then;

/// Create a copy of SaveAnswersRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? personalInformation = freezed,Object? enterpriseInformation = freezed,Object? faceRecognition = freezed,Object? currentStep = null,}) {
  return _then(_SaveAnswersRequest(
personalInformation: freezed == personalInformation ? _self.personalInformation : personalInformation // ignore: cast_nullable_to_non_nullable
as PersonalInformation?,enterpriseInformation: freezed == enterpriseInformation ? _self.enterpriseInformation : enterpriseInformation // ignore: cast_nullable_to_non_nullable
as EnterpriseInformation?,faceRecognition: freezed == faceRecognition ? _self.faceRecognition : faceRecognition // ignore: cast_nullable_to_non_nullable
as FaceRecon?,currentStep: null == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as OpeningStep,
  ));
}

/// Create a copy of SaveAnswersRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalInformationCopyWith<$Res>? get personalInformation {
    if (_self.personalInformation == null) {
    return null;
  }

  return $PersonalInformationCopyWith<$Res>(_self.personalInformation!, (value) {
    return _then(_self.copyWith(personalInformation: value));
  });
}/// Create a copy of SaveAnswersRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnterpriseInformationCopyWith<$Res>? get enterpriseInformation {
    if (_self.enterpriseInformation == null) {
    return null;
  }

  return $EnterpriseInformationCopyWith<$Res>(_self.enterpriseInformation!, (value) {
    return _then(_self.copyWith(enterpriseInformation: value));
  });
}/// Create a copy of SaveAnswersRequest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FaceReconCopyWith<$Res>? get faceRecognition {
    if (_self.faceRecognition == null) {
    return null;
  }

  return $FaceReconCopyWith<$Res>(_self.faceRecognition!, (value) {
    return _then(_self.copyWith(faceRecognition: value));
  });
}
}


/// @nodoc
mixin _$FaceRecon {

 String get key; String get sessionId;
/// Create a copy of FaceRecon
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FaceReconCopyWith<FaceRecon> get copyWith => _$FaceReconCopyWithImpl<FaceRecon>(this as FaceRecon, _$identity);

  /// Serializes this FaceRecon to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FaceRecon&&(identical(other.key, key) || other.key == key)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,sessionId);

@override
String toString() {
  return 'FaceRecon(key: $key, sessionId: $sessionId)';
}


}

/// @nodoc
abstract mixin class $FaceReconCopyWith<$Res>  {
  factory $FaceReconCopyWith(FaceRecon value, $Res Function(FaceRecon) _then) = _$FaceReconCopyWithImpl;
@useResult
$Res call({
 String key, String sessionId
});




}
/// @nodoc
class _$FaceReconCopyWithImpl<$Res>
    implements $FaceReconCopyWith<$Res> {
  _$FaceReconCopyWithImpl(this._self, this._then);

  final FaceRecon _self;
  final $Res Function(FaceRecon) _then;

/// Create a copy of FaceRecon
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? sessionId = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FaceRecon].
extension FaceReconPatterns on FaceRecon {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FaceRecon value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FaceRecon() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FaceRecon value)  $default,){
final _that = this;
switch (_that) {
case _FaceRecon():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FaceRecon value)?  $default,){
final _that = this;
switch (_that) {
case _FaceRecon() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String sessionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FaceRecon() when $default != null:
return $default(_that.key,_that.sessionId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String sessionId)  $default,) {final _that = this;
switch (_that) {
case _FaceRecon():
return $default(_that.key,_that.sessionId);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String sessionId)?  $default,) {final _that = this;
switch (_that) {
case _FaceRecon() when $default != null:
return $default(_that.key,_that.sessionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FaceRecon implements FaceRecon {
  const _FaceRecon({required this.key, required this.sessionId});
  factory _FaceRecon.fromJson(Map<String, dynamic> json) => _$FaceReconFromJson(json);

@override final  String key;
@override final  String sessionId;

/// Create a copy of FaceRecon
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FaceReconCopyWith<_FaceRecon> get copyWith => __$FaceReconCopyWithImpl<_FaceRecon>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FaceReconToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FaceRecon&&(identical(other.key, key) || other.key == key)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,sessionId);

@override
String toString() {
  return 'FaceRecon(key: $key, sessionId: $sessionId)';
}


}

/// @nodoc
abstract mixin class _$FaceReconCopyWith<$Res> implements $FaceReconCopyWith<$Res> {
  factory _$FaceReconCopyWith(_FaceRecon value, $Res Function(_FaceRecon) _then) = __$FaceReconCopyWithImpl;
@override @useResult
$Res call({
 String key, String sessionId
});




}
/// @nodoc
class __$FaceReconCopyWithImpl<$Res>
    implements _$FaceReconCopyWith<$Res> {
  __$FaceReconCopyWithImpl(this._self, this._then);

  final _FaceRecon _self;
  final $Res Function(_FaceRecon) _then;

/// Create a copy of FaceRecon
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? sessionId = null,}) {
  return _then(_FaceRecon(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PersonalInformation {

 String get rg; String get cpf; String get birthDate; String get maritalStatus; String get motherName; String get placeOfBirth; bool get isPublicServant; bool get hasMei; bool get isPartner; String? get matrimonialRegime;
/// Create a copy of PersonalInformation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalInformationCopyWith<PersonalInformation> get copyWith => _$PersonalInformationCopyWithImpl<PersonalInformation>(this as PersonalInformation, _$identity);

  /// Serializes this PersonalInformation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalInformation&&(identical(other.rg, rg) || other.rg == rg)&&(identical(other.cpf, cpf) || other.cpf == cpf)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.maritalStatus, maritalStatus) || other.maritalStatus == maritalStatus)&&(identical(other.motherName, motherName) || other.motherName == motherName)&&(identical(other.placeOfBirth, placeOfBirth) || other.placeOfBirth == placeOfBirth)&&(identical(other.isPublicServant, isPublicServant) || other.isPublicServant == isPublicServant)&&(identical(other.hasMei, hasMei) || other.hasMei == hasMei)&&(identical(other.isPartner, isPartner) || other.isPartner == isPartner)&&(identical(other.matrimonialRegime, matrimonialRegime) || other.matrimonialRegime == matrimonialRegime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rg,cpf,birthDate,maritalStatus,motherName,placeOfBirth,isPublicServant,hasMei,isPartner,matrimonialRegime);

@override
String toString() {
  return 'PersonalInformation(rg: $rg, cpf: $cpf, birthDate: $birthDate, maritalStatus: $maritalStatus, motherName: $motherName, placeOfBirth: $placeOfBirth, isPublicServant: $isPublicServant, hasMei: $hasMei, isPartner: $isPartner, matrimonialRegime: $matrimonialRegime)';
}


}

/// @nodoc
abstract mixin class $PersonalInformationCopyWith<$Res>  {
  factory $PersonalInformationCopyWith(PersonalInformation value, $Res Function(PersonalInformation) _then) = _$PersonalInformationCopyWithImpl;
@useResult
$Res call({
 String rg, String cpf, String birthDate, String maritalStatus, String motherName, String placeOfBirth, bool isPublicServant, bool hasMei, bool isPartner, String? matrimonialRegime
});




}
/// @nodoc
class _$PersonalInformationCopyWithImpl<$Res>
    implements $PersonalInformationCopyWith<$Res> {
  _$PersonalInformationCopyWithImpl(this._self, this._then);

  final PersonalInformation _self;
  final $Res Function(PersonalInformation) _then;

/// Create a copy of PersonalInformation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rg = null,Object? cpf = null,Object? birthDate = null,Object? maritalStatus = null,Object? motherName = null,Object? placeOfBirth = null,Object? isPublicServant = null,Object? hasMei = null,Object? isPartner = null,Object? matrimonialRegime = freezed,}) {
  return _then(_self.copyWith(
rg: null == rg ? _self.rg : rg // ignore: cast_nullable_to_non_nullable
as String,cpf: null == cpf ? _self.cpf : cpf // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,maritalStatus: null == maritalStatus ? _self.maritalStatus : maritalStatus // ignore: cast_nullable_to_non_nullable
as String,motherName: null == motherName ? _self.motherName : motherName // ignore: cast_nullable_to_non_nullable
as String,placeOfBirth: null == placeOfBirth ? _self.placeOfBirth : placeOfBirth // ignore: cast_nullable_to_non_nullable
as String,isPublicServant: null == isPublicServant ? _self.isPublicServant : isPublicServant // ignore: cast_nullable_to_non_nullable
as bool,hasMei: null == hasMei ? _self.hasMei : hasMei // ignore: cast_nullable_to_non_nullable
as bool,isPartner: null == isPartner ? _self.isPartner : isPartner // ignore: cast_nullable_to_non_nullable
as bool,matrimonialRegime: freezed == matrimonialRegime ? _self.matrimonialRegime : matrimonialRegime // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonalInformation].
extension PersonalInformationPatterns on PersonalInformation {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PersonalInformation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PersonalInformation() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PersonalInformation value)  $default,){
final _that = this;
switch (_that) {
case _PersonalInformation():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PersonalInformation value)?  $default,){
final _that = this;
switch (_that) {
case _PersonalInformation() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String rg,  String cpf,  String birthDate,  String maritalStatus,  String motherName,  String placeOfBirth,  bool isPublicServant,  bool hasMei,  bool isPartner,  String? matrimonialRegime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PersonalInformation() when $default != null:
return $default(_that.rg,_that.cpf,_that.birthDate,_that.maritalStatus,_that.motherName,_that.placeOfBirth,_that.isPublicServant,_that.hasMei,_that.isPartner,_that.matrimonialRegime);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String rg,  String cpf,  String birthDate,  String maritalStatus,  String motherName,  String placeOfBirth,  bool isPublicServant,  bool hasMei,  bool isPartner,  String? matrimonialRegime)  $default,) {final _that = this;
switch (_that) {
case _PersonalInformation():
return $default(_that.rg,_that.cpf,_that.birthDate,_that.maritalStatus,_that.motherName,_that.placeOfBirth,_that.isPublicServant,_that.hasMei,_that.isPartner,_that.matrimonialRegime);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String rg,  String cpf,  String birthDate,  String maritalStatus,  String motherName,  String placeOfBirth,  bool isPublicServant,  bool hasMei,  bool isPartner,  String? matrimonialRegime)?  $default,) {final _that = this;
switch (_that) {
case _PersonalInformation() when $default != null:
return $default(_that.rg,_that.cpf,_that.birthDate,_that.maritalStatus,_that.motherName,_that.placeOfBirth,_that.isPublicServant,_that.hasMei,_that.isPartner,_that.matrimonialRegime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PersonalInformation implements PersonalInformation {
  const _PersonalInformation({required this.rg, required this.cpf, required this.birthDate, required this.maritalStatus, required this.motherName, required this.placeOfBirth, required this.isPublicServant, required this.hasMei, required this.isPartner, required this.matrimonialRegime});
  factory _PersonalInformation.fromJson(Map<String, dynamic> json) => _$PersonalInformationFromJson(json);

@override final  String rg;
@override final  String cpf;
@override final  String birthDate;
@override final  String maritalStatus;
@override final  String motherName;
@override final  String placeOfBirth;
@override final  bool isPublicServant;
@override final  bool hasMei;
@override final  bool isPartner;
@override final  String? matrimonialRegime;

/// Create a copy of PersonalInformation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PersonalInformationCopyWith<_PersonalInformation> get copyWith => __$PersonalInformationCopyWithImpl<_PersonalInformation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalInformationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PersonalInformation&&(identical(other.rg, rg) || other.rg == rg)&&(identical(other.cpf, cpf) || other.cpf == cpf)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.maritalStatus, maritalStatus) || other.maritalStatus == maritalStatus)&&(identical(other.motherName, motherName) || other.motherName == motherName)&&(identical(other.placeOfBirth, placeOfBirth) || other.placeOfBirth == placeOfBirth)&&(identical(other.isPublicServant, isPublicServant) || other.isPublicServant == isPublicServant)&&(identical(other.hasMei, hasMei) || other.hasMei == hasMei)&&(identical(other.isPartner, isPartner) || other.isPartner == isPartner)&&(identical(other.matrimonialRegime, matrimonialRegime) || other.matrimonialRegime == matrimonialRegime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rg,cpf,birthDate,maritalStatus,motherName,placeOfBirth,isPublicServant,hasMei,isPartner,matrimonialRegime);

@override
String toString() {
  return 'PersonalInformation(rg: $rg, cpf: $cpf, birthDate: $birthDate, maritalStatus: $maritalStatus, motherName: $motherName, placeOfBirth: $placeOfBirth, isPublicServant: $isPublicServant, hasMei: $hasMei, isPartner: $isPartner, matrimonialRegime: $matrimonialRegime)';
}


}

/// @nodoc
abstract mixin class _$PersonalInformationCopyWith<$Res> implements $PersonalInformationCopyWith<$Res> {
  factory _$PersonalInformationCopyWith(_PersonalInformation value, $Res Function(_PersonalInformation) _then) = __$PersonalInformationCopyWithImpl;
@override @useResult
$Res call({
 String rg, String cpf, String birthDate, String maritalStatus, String motherName, String placeOfBirth, bool isPublicServant, bool hasMei, bool isPartner, String? matrimonialRegime
});




}
/// @nodoc
class __$PersonalInformationCopyWithImpl<$Res>
    implements _$PersonalInformationCopyWith<$Res> {
  __$PersonalInformationCopyWithImpl(this._self, this._then);

  final _PersonalInformation _self;
  final $Res Function(_PersonalInformation) _then;

/// Create a copy of PersonalInformation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rg = null,Object? cpf = null,Object? birthDate = null,Object? maritalStatus = null,Object? motherName = null,Object? placeOfBirth = null,Object? isPublicServant = null,Object? hasMei = null,Object? isPartner = null,Object? matrimonialRegime = freezed,}) {
  return _then(_PersonalInformation(
rg: null == rg ? _self.rg : rg // ignore: cast_nullable_to_non_nullable
as String,cpf: null == cpf ? _self.cpf : cpf // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,maritalStatus: null == maritalStatus ? _self.maritalStatus : maritalStatus // ignore: cast_nullable_to_non_nullable
as String,motherName: null == motherName ? _self.motherName : motherName // ignore: cast_nullable_to_non_nullable
as String,placeOfBirth: null == placeOfBirth ? _self.placeOfBirth : placeOfBirth // ignore: cast_nullable_to_non_nullable
as String,isPublicServant: null == isPublicServant ? _self.isPublicServant : isPublicServant // ignore: cast_nullable_to_non_nullable
as bool,hasMei: null == hasMei ? _self.hasMei : hasMei // ignore: cast_nullable_to_non_nullable
as bool,isPartner: null == isPartner ? _self.isPartner : isPartner // ignore: cast_nullable_to_non_nullable
as bool,matrimonialRegime: freezed == matrimonialRegime ? _self.matrimonialRegime : matrimonialRegime // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PlaceOfBirth {

 String get state; String get city; int get cityId;
/// Create a copy of PlaceOfBirth
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceOfBirthCopyWith<PlaceOfBirth> get copyWith => _$PlaceOfBirthCopyWithImpl<PlaceOfBirth>(this as PlaceOfBirth, _$identity);

  /// Serializes this PlaceOfBirth to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaceOfBirth&&(identical(other.state, state) || other.state == state)&&(identical(other.city, city) || other.city == city)&&(identical(other.cityId, cityId) || other.cityId == cityId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,state,city,cityId);

@override
String toString() {
  return 'PlaceOfBirth(state: $state, city: $city, cityId: $cityId)';
}


}

/// @nodoc
abstract mixin class $PlaceOfBirthCopyWith<$Res>  {
  factory $PlaceOfBirthCopyWith(PlaceOfBirth value, $Res Function(PlaceOfBirth) _then) = _$PlaceOfBirthCopyWithImpl;
@useResult
$Res call({
 String state, String city, int cityId
});




}
/// @nodoc
class _$PlaceOfBirthCopyWithImpl<$Res>
    implements $PlaceOfBirthCopyWith<$Res> {
  _$PlaceOfBirthCopyWithImpl(this._self, this._then);

  final PlaceOfBirth _self;
  final $Res Function(PlaceOfBirth) _then;

/// Create a copy of PlaceOfBirth
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? city = null,Object? cityId = null,}) {
  return _then(_self.copyWith(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,cityId: null == cityId ? _self.cityId : cityId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaceOfBirth].
extension PlaceOfBirthPatterns on PlaceOfBirth {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaceOfBirth value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaceOfBirth() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaceOfBirth value)  $default,){
final _that = this;
switch (_that) {
case _PlaceOfBirth():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaceOfBirth value)?  $default,){
final _that = this;
switch (_that) {
case _PlaceOfBirth() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String state,  String city,  int cityId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaceOfBirth() when $default != null:
return $default(_that.state,_that.city,_that.cityId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String state,  String city,  int cityId)  $default,) {final _that = this;
switch (_that) {
case _PlaceOfBirth():
return $default(_that.state,_that.city,_that.cityId);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String state,  String city,  int cityId)?  $default,) {final _that = this;
switch (_that) {
case _PlaceOfBirth() when $default != null:
return $default(_that.state,_that.city,_that.cityId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaceOfBirth implements PlaceOfBirth {
  const _PlaceOfBirth({required this.state, required this.city, required this.cityId});
  factory _PlaceOfBirth.fromJson(Map<String, dynamic> json) => _$PlaceOfBirthFromJson(json);

@override final  String state;
@override final  String city;
@override final  int cityId;

/// Create a copy of PlaceOfBirth
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceOfBirthCopyWith<_PlaceOfBirth> get copyWith => __$PlaceOfBirthCopyWithImpl<_PlaceOfBirth>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaceOfBirthToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaceOfBirth&&(identical(other.state, state) || other.state == state)&&(identical(other.city, city) || other.city == city)&&(identical(other.cityId, cityId) || other.cityId == cityId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,state,city,cityId);

@override
String toString() {
  return 'PlaceOfBirth(state: $state, city: $city, cityId: $cityId)';
}


}

/// @nodoc
abstract mixin class _$PlaceOfBirthCopyWith<$Res> implements $PlaceOfBirthCopyWith<$Res> {
  factory _$PlaceOfBirthCopyWith(_PlaceOfBirth value, $Res Function(_PlaceOfBirth) _then) = __$PlaceOfBirthCopyWithImpl;
@override @useResult
$Res call({
 String state, String city, int cityId
});




}
/// @nodoc
class __$PlaceOfBirthCopyWithImpl<$Res>
    implements _$PlaceOfBirthCopyWith<$Res> {
  __$PlaceOfBirthCopyWithImpl(this._self, this._then);

  final _PlaceOfBirth _self;
  final $Res Function(_PlaceOfBirth) _then;

/// Create a copy of PlaceOfBirth
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? city = null,Object? cityId = null,}) {
  return _then(_PlaceOfBirth(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,cityId: null == cityId ? _self.cityId : cityId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$EnterpriseInformation {

 String? get iptuFile; String? get rentalContractFile; Address get address; bool get isVirtualOfficeOptant; bool get hasOtherPartners; String get tradingName;
/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnterpriseInformationCopyWith<EnterpriseInformation> get copyWith => _$EnterpriseInformationCopyWithImpl<EnterpriseInformation>(this as EnterpriseInformation, _$identity);

  /// Serializes this EnterpriseInformation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnterpriseInformation&&(identical(other.iptuFile, iptuFile) || other.iptuFile == iptuFile)&&(identical(other.rentalContractFile, rentalContractFile) || other.rentalContractFile == rentalContractFile)&&(identical(other.address, address) || other.address == address)&&(identical(other.isVirtualOfficeOptant, isVirtualOfficeOptant) || other.isVirtualOfficeOptant == isVirtualOfficeOptant)&&(identical(other.hasOtherPartners, hasOtherPartners) || other.hasOtherPartners == hasOtherPartners)&&(identical(other.tradingName, tradingName) || other.tradingName == tradingName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,iptuFile,rentalContractFile,address,isVirtualOfficeOptant,hasOtherPartners,tradingName);

@override
String toString() {
  return 'EnterpriseInformation(iptuFile: $iptuFile, rentalContractFile: $rentalContractFile, address: $address, isVirtualOfficeOptant: $isVirtualOfficeOptant, hasOtherPartners: $hasOtherPartners, tradingName: $tradingName)';
}


}

/// @nodoc
abstract mixin class $EnterpriseInformationCopyWith<$Res>  {
  factory $EnterpriseInformationCopyWith(EnterpriseInformation value, $Res Function(EnterpriseInformation) _then) = _$EnterpriseInformationCopyWithImpl;
@useResult
$Res call({
 String? iptuFile, String? rentalContractFile, Address address, bool isVirtualOfficeOptant, bool hasOtherPartners, String tradingName
});


$AddressCopyWith<$Res> get address;

}
/// @nodoc
class _$EnterpriseInformationCopyWithImpl<$Res>
    implements $EnterpriseInformationCopyWith<$Res> {
  _$EnterpriseInformationCopyWithImpl(this._self, this._then);

  final EnterpriseInformation _self;
  final $Res Function(EnterpriseInformation) _then;

/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? iptuFile = freezed,Object? rentalContractFile = freezed,Object? address = null,Object? isVirtualOfficeOptant = null,Object? hasOtherPartners = null,Object? tradingName = null,}) {
  return _then(_self.copyWith(
iptuFile: freezed == iptuFile ? _self.iptuFile : iptuFile // ignore: cast_nullable_to_non_nullable
as String?,rentalContractFile: freezed == rentalContractFile ? _self.rentalContractFile : rentalContractFile // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,isVirtualOfficeOptant: null == isVirtualOfficeOptant ? _self.isVirtualOfficeOptant : isVirtualOfficeOptant // ignore: cast_nullable_to_non_nullable
as bool,hasOtherPartners: null == hasOtherPartners ? _self.hasOtherPartners : hasOtherPartners // ignore: cast_nullable_to_non_nullable
as bool,tradingName: null == tradingName ? _self.tradingName : tradingName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}


/// Adds pattern-matching-related methods to [EnterpriseInformation].
extension EnterpriseInformationPatterns on EnterpriseInformation {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnterpriseInformation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnterpriseInformation() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnterpriseInformation value)  $default,){
final _that = this;
switch (_that) {
case _EnterpriseInformation():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnterpriseInformation value)?  $default,){
final _that = this;
switch (_that) {
case _EnterpriseInformation() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? iptuFile,  String? rentalContractFile,  Address address,  bool isVirtualOfficeOptant,  bool hasOtherPartners,  String tradingName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnterpriseInformation() when $default != null:
return $default(_that.iptuFile,_that.rentalContractFile,_that.address,_that.isVirtualOfficeOptant,_that.hasOtherPartners,_that.tradingName);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? iptuFile,  String? rentalContractFile,  Address address,  bool isVirtualOfficeOptant,  bool hasOtherPartners,  String tradingName)  $default,) {final _that = this;
switch (_that) {
case _EnterpriseInformation():
return $default(_that.iptuFile,_that.rentalContractFile,_that.address,_that.isVirtualOfficeOptant,_that.hasOtherPartners,_that.tradingName);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? iptuFile,  String? rentalContractFile,  Address address,  bool isVirtualOfficeOptant,  bool hasOtherPartners,  String tradingName)?  $default,) {final _that = this;
switch (_that) {
case _EnterpriseInformation() when $default != null:
return $default(_that.iptuFile,_that.rentalContractFile,_that.address,_that.isVirtualOfficeOptant,_that.hasOtherPartners,_that.tradingName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnterpriseInformation implements EnterpriseInformation {
  const _EnterpriseInformation({this.iptuFile, this.rentalContractFile, required this.address, required this.isVirtualOfficeOptant, required this.hasOtherPartners, required this.tradingName});
  factory _EnterpriseInformation.fromJson(Map<String, dynamic> json) => _$EnterpriseInformationFromJson(json);

@override final  String? iptuFile;
@override final  String? rentalContractFile;
@override final  Address address;
@override final  bool isVirtualOfficeOptant;
@override final  bool hasOtherPartners;
@override final  String tradingName;

/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnterpriseInformationCopyWith<_EnterpriseInformation> get copyWith => __$EnterpriseInformationCopyWithImpl<_EnterpriseInformation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnterpriseInformationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnterpriseInformation&&(identical(other.iptuFile, iptuFile) || other.iptuFile == iptuFile)&&(identical(other.rentalContractFile, rentalContractFile) || other.rentalContractFile == rentalContractFile)&&(identical(other.address, address) || other.address == address)&&(identical(other.isVirtualOfficeOptant, isVirtualOfficeOptant) || other.isVirtualOfficeOptant == isVirtualOfficeOptant)&&(identical(other.hasOtherPartners, hasOtherPartners) || other.hasOtherPartners == hasOtherPartners)&&(identical(other.tradingName, tradingName) || other.tradingName == tradingName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,iptuFile,rentalContractFile,address,isVirtualOfficeOptant,hasOtherPartners,tradingName);

@override
String toString() {
  return 'EnterpriseInformation(iptuFile: $iptuFile, rentalContractFile: $rentalContractFile, address: $address, isVirtualOfficeOptant: $isVirtualOfficeOptant, hasOtherPartners: $hasOtherPartners, tradingName: $tradingName)';
}


}

/// @nodoc
abstract mixin class _$EnterpriseInformationCopyWith<$Res> implements $EnterpriseInformationCopyWith<$Res> {
  factory _$EnterpriseInformationCopyWith(_EnterpriseInformation value, $Res Function(_EnterpriseInformation) _then) = __$EnterpriseInformationCopyWithImpl;
@override @useResult
$Res call({
 String? iptuFile, String? rentalContractFile, Address address, bool isVirtualOfficeOptant, bool hasOtherPartners, String tradingName
});


@override $AddressCopyWith<$Res> get address;

}
/// @nodoc
class __$EnterpriseInformationCopyWithImpl<$Res>
    implements _$EnterpriseInformationCopyWith<$Res> {
  __$EnterpriseInformationCopyWithImpl(this._self, this._then);

  final _EnterpriseInformation _self;
  final $Res Function(_EnterpriseInformation) _then;

/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? iptuFile = freezed,Object? rentalContractFile = freezed,Object? address = null,Object? isVirtualOfficeOptant = null,Object? hasOtherPartners = null,Object? tradingName = null,}) {
  return _then(_EnterpriseInformation(
iptuFile: freezed == iptuFile ? _self.iptuFile : iptuFile // ignore: cast_nullable_to_non_nullable
as String?,rentalContractFile: freezed == rentalContractFile ? _self.rentalContractFile : rentalContractFile // ignore: cast_nullable_to_non_nullable
as String?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,isVirtualOfficeOptant: null == isVirtualOfficeOptant ? _self.isVirtualOfficeOptant : isVirtualOfficeOptant // ignore: cast_nullable_to_non_nullable
as bool,hasOtherPartners: null == hasOtherPartners ? _self.hasOtherPartners : hasOtherPartners // ignore: cast_nullable_to_non_nullable
as bool,tradingName: null == tradingName ? _self.tradingName : tradingName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}


/// @nodoc
mixin _$Address {

 String? get city; String? get state; String? get street; String? get number; String? get neighborhood; String? get complement; String? get zipCode; EnterprisePropertyType? get addressType;
/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressCopyWith<Address> get copyWith => _$AddressCopyWithImpl<Address>(this as Address, _$identity);

  /// Serializes this Address to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Address&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.street, street) || other.street == street)&&(identical(other.number, number) || other.number == number)&&(identical(other.neighborhood, neighborhood) || other.neighborhood == neighborhood)&&(identical(other.complement, complement) || other.complement == complement)&&(identical(other.zipCode, zipCode) || other.zipCode == zipCode)&&(identical(other.addressType, addressType) || other.addressType == addressType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,state,street,number,neighborhood,complement,zipCode,addressType);

@override
String toString() {
  return 'Address(city: $city, state: $state, street: $street, number: $number, neighborhood: $neighborhood, complement: $complement, zipCode: $zipCode, addressType: $addressType)';
}


}

/// @nodoc
abstract mixin class $AddressCopyWith<$Res>  {
  factory $AddressCopyWith(Address value, $Res Function(Address) _then) = _$AddressCopyWithImpl;
@useResult
$Res call({
 String? city, String? state, String? street, String? number, String? neighborhood, String? complement, String? zipCode, EnterprisePropertyType? addressType
});




}
/// @nodoc
class _$AddressCopyWithImpl<$Res>
    implements $AddressCopyWith<$Res> {
  _$AddressCopyWithImpl(this._self, this._then);

  final Address _self;
  final $Res Function(Address) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? city = freezed,Object? state = freezed,Object? street = freezed,Object? number = freezed,Object? neighborhood = freezed,Object? complement = freezed,Object? zipCode = freezed,Object? addressType = freezed,}) {
  return _then(_self.copyWith(
city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,neighborhood: freezed == neighborhood ? _self.neighborhood : neighborhood // ignore: cast_nullable_to_non_nullable
as String?,complement: freezed == complement ? _self.complement : complement // ignore: cast_nullable_to_non_nullable
as String?,zipCode: freezed == zipCode ? _self.zipCode : zipCode // ignore: cast_nullable_to_non_nullable
as String?,addressType: freezed == addressType ? _self.addressType : addressType // ignore: cast_nullable_to_non_nullable
as EnterprisePropertyType?,
  ));
}

}


/// Adds pattern-matching-related methods to [Address].
extension AddressPatterns on Address {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Address value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Address value)  $default,){
final _that = this;
switch (_that) {
case _Address():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Address value)?  $default,){
final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? city,  String? state,  String? street,  String? number,  String? neighborhood,  String? complement,  String? zipCode,  EnterprisePropertyType? addressType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that.city,_that.state,_that.street,_that.number,_that.neighborhood,_that.complement,_that.zipCode,_that.addressType);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? city,  String? state,  String? street,  String? number,  String? neighborhood,  String? complement,  String? zipCode,  EnterprisePropertyType? addressType)  $default,) {final _that = this;
switch (_that) {
case _Address():
return $default(_that.city,_that.state,_that.street,_that.number,_that.neighborhood,_that.complement,_that.zipCode,_that.addressType);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? city,  String? state,  String? street,  String? number,  String? neighborhood,  String? complement,  String? zipCode,  EnterprisePropertyType? addressType)?  $default,) {final _that = this;
switch (_that) {
case _Address() when $default != null:
return $default(_that.city,_that.state,_that.street,_that.number,_that.neighborhood,_that.complement,_that.zipCode,_that.addressType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Address implements Address {
  const _Address({required this.city, required this.state, required this.street, required this.number, required this.neighborhood, required this.complement, required this.zipCode, required this.addressType});
  factory _Address.fromJson(Map<String, dynamic> json) => _$AddressFromJson(json);

@override final  String? city;
@override final  String? state;
@override final  String? street;
@override final  String? number;
@override final  String? neighborhood;
@override final  String? complement;
@override final  String? zipCode;
@override final  EnterprisePropertyType? addressType;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressCopyWith<_Address> get copyWith => __$AddressCopyWithImpl<_Address>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Address&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.street, street) || other.street == street)&&(identical(other.number, number) || other.number == number)&&(identical(other.neighborhood, neighborhood) || other.neighborhood == neighborhood)&&(identical(other.complement, complement) || other.complement == complement)&&(identical(other.zipCode, zipCode) || other.zipCode == zipCode)&&(identical(other.addressType, addressType) || other.addressType == addressType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,state,street,number,neighborhood,complement,zipCode,addressType);

@override
String toString() {
  return 'Address(city: $city, state: $state, street: $street, number: $number, neighborhood: $neighborhood, complement: $complement, zipCode: $zipCode, addressType: $addressType)';
}


}

/// @nodoc
abstract mixin class _$AddressCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$AddressCopyWith(_Address value, $Res Function(_Address) _then) = __$AddressCopyWithImpl;
@override @useResult
$Res call({
 String? city, String? state, String? street, String? number, String? neighborhood, String? complement, String? zipCode, EnterprisePropertyType? addressType
});




}
/// @nodoc
class __$AddressCopyWithImpl<$Res>
    implements _$AddressCopyWith<$Res> {
  __$AddressCopyWithImpl(this._self, this._then);

  final _Address _self;
  final $Res Function(_Address) _then;

/// Create a copy of Address
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? city = freezed,Object? state = freezed,Object? street = freezed,Object? number = freezed,Object? neighborhood = freezed,Object? complement = freezed,Object? zipCode = freezed,Object? addressType = freezed,}) {
  return _then(_Address(
city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,neighborhood: freezed == neighborhood ? _self.neighborhood : neighborhood // ignore: cast_nullable_to_non_nullable
as String?,complement: freezed == complement ? _self.complement : complement // ignore: cast_nullable_to_non_nullable
as String?,zipCode: freezed == zipCode ? _self.zipCode : zipCode // ignore: cast_nullable_to_non_nullable
as String?,addressType: freezed == addressType ? _self.addressType : addressType // ignore: cast_nullable_to_non_nullable
as EnterprisePropertyType?,
  ));
}


}

// dart format on
