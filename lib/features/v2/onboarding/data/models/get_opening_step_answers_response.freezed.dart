// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_opening_step_answers_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
GetOpeningStepAnswersResponse _$GetOpeningStepAnswersResponseFromJson(
  Map<String, dynamic> json
) {
    return GetOpeningStepAnswersResponseSuccess.fromJson(
      json
    );
}

/// @nodoc
mixin _$GetOpeningStepAnswersResponse {

 PersonalInformation get personalInformation; EnterpriseInformation get enterpriseInformation;
/// Create a copy of GetOpeningStepAnswersResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetOpeningStepAnswersResponseCopyWith<GetOpeningStepAnswersResponse> get copyWith => _$GetOpeningStepAnswersResponseCopyWithImpl<GetOpeningStepAnswersResponse>(this as GetOpeningStepAnswersResponse, _$identity);

  /// Serializes this GetOpeningStepAnswersResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetOpeningStepAnswersResponse&&(identical(other.personalInformation, personalInformation) || other.personalInformation == personalInformation)&&(identical(other.enterpriseInformation, enterpriseInformation) || other.enterpriseInformation == enterpriseInformation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,personalInformation,enterpriseInformation);

@override
String toString() {
  return 'GetOpeningStepAnswersResponse(personalInformation: $personalInformation, enterpriseInformation: $enterpriseInformation)';
}


}

/// @nodoc
abstract mixin class $GetOpeningStepAnswersResponseCopyWith<$Res>  {
  factory $GetOpeningStepAnswersResponseCopyWith(GetOpeningStepAnswersResponse value, $Res Function(GetOpeningStepAnswersResponse) _then) = _$GetOpeningStepAnswersResponseCopyWithImpl;
@useResult
$Res call({
 PersonalInformation personalInformation, EnterpriseInformation enterpriseInformation
});


$PersonalInformationCopyWith<$Res> get personalInformation;$EnterpriseInformationCopyWith<$Res> get enterpriseInformation;

}
/// @nodoc
class _$GetOpeningStepAnswersResponseCopyWithImpl<$Res>
    implements $GetOpeningStepAnswersResponseCopyWith<$Res> {
  _$GetOpeningStepAnswersResponseCopyWithImpl(this._self, this._then);

  final GetOpeningStepAnswersResponse _self;
  final $Res Function(GetOpeningStepAnswersResponse) _then;

/// Create a copy of GetOpeningStepAnswersResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? personalInformation = null,Object? enterpriseInformation = null,}) {
  return _then(_self.copyWith(
personalInformation: null == personalInformation ? _self.personalInformation : personalInformation // ignore: cast_nullable_to_non_nullable
as PersonalInformation,enterpriseInformation: null == enterpriseInformation ? _self.enterpriseInformation : enterpriseInformation // ignore: cast_nullable_to_non_nullable
as EnterpriseInformation,
  ));
}
/// Create a copy of GetOpeningStepAnswersResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalInformationCopyWith<$Res> get personalInformation {
  
  return $PersonalInformationCopyWith<$Res>(_self.personalInformation, (value) {
    return _then(_self.copyWith(personalInformation: value));
  });
}/// Create a copy of GetOpeningStepAnswersResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnterpriseInformationCopyWith<$Res> get enterpriseInformation {
  
  return $EnterpriseInformationCopyWith<$Res>(_self.enterpriseInformation, (value) {
    return _then(_self.copyWith(enterpriseInformation: value));
  });
}
}


/// Adds pattern-matching-related methods to [GetOpeningStepAnswersResponse].
extension GetOpeningStepAnswersResponsePatterns on GetOpeningStepAnswersResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetOpeningStepAnswersResponseSuccess value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetOpeningStepAnswersResponseSuccess() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetOpeningStepAnswersResponseSuccess value)  success,}){
final _that = this;
switch (_that) {
case GetOpeningStepAnswersResponseSuccess():
return success(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetOpeningStepAnswersResponseSuccess value)?  success,}){
final _that = this;
switch (_that) {
case GetOpeningStepAnswersResponseSuccess() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( PersonalInformation personalInformation,  EnterpriseInformation enterpriseInformation)?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetOpeningStepAnswersResponseSuccess() when success != null:
return success(_that.personalInformation,_that.enterpriseInformation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( PersonalInformation personalInformation,  EnterpriseInformation enterpriseInformation)  success,}) {final _that = this;
switch (_that) {
case GetOpeningStepAnswersResponseSuccess():
return success(_that.personalInformation,_that.enterpriseInformation);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( PersonalInformation personalInformation,  EnterpriseInformation enterpriseInformation)?  success,}) {final _that = this;
switch (_that) {
case GetOpeningStepAnswersResponseSuccess() when success != null:
return success(_that.personalInformation,_that.enterpriseInformation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class GetOpeningStepAnswersResponseSuccess implements GetOpeningStepAnswersResponse {
  const GetOpeningStepAnswersResponseSuccess({required this.personalInformation, required this.enterpriseInformation});
  factory GetOpeningStepAnswersResponseSuccess.fromJson(Map<String, dynamic> json) => _$GetOpeningStepAnswersResponseSuccessFromJson(json);

@override final  PersonalInformation personalInformation;
@override final  EnterpriseInformation enterpriseInformation;

/// Create a copy of GetOpeningStepAnswersResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetOpeningStepAnswersResponseSuccessCopyWith<GetOpeningStepAnswersResponseSuccess> get copyWith => _$GetOpeningStepAnswersResponseSuccessCopyWithImpl<GetOpeningStepAnswersResponseSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetOpeningStepAnswersResponseSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetOpeningStepAnswersResponseSuccess&&(identical(other.personalInformation, personalInformation) || other.personalInformation == personalInformation)&&(identical(other.enterpriseInformation, enterpriseInformation) || other.enterpriseInformation == enterpriseInformation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,personalInformation,enterpriseInformation);

@override
String toString() {
  return 'GetOpeningStepAnswersResponse.success(personalInformation: $personalInformation, enterpriseInformation: $enterpriseInformation)';
}


}

/// @nodoc
abstract mixin class $GetOpeningStepAnswersResponseSuccessCopyWith<$Res> implements $GetOpeningStepAnswersResponseCopyWith<$Res> {
  factory $GetOpeningStepAnswersResponseSuccessCopyWith(GetOpeningStepAnswersResponseSuccess value, $Res Function(GetOpeningStepAnswersResponseSuccess) _then) = _$GetOpeningStepAnswersResponseSuccessCopyWithImpl;
@override @useResult
$Res call({
 PersonalInformation personalInformation, EnterpriseInformation enterpriseInformation
});


@override $PersonalInformationCopyWith<$Res> get personalInformation;@override $EnterpriseInformationCopyWith<$Res> get enterpriseInformation;

}
/// @nodoc
class _$GetOpeningStepAnswersResponseSuccessCopyWithImpl<$Res>
    implements $GetOpeningStepAnswersResponseSuccessCopyWith<$Res> {
  _$GetOpeningStepAnswersResponseSuccessCopyWithImpl(this._self, this._then);

  final GetOpeningStepAnswersResponseSuccess _self;
  final $Res Function(GetOpeningStepAnswersResponseSuccess) _then;

/// Create a copy of GetOpeningStepAnswersResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? personalInformation = null,Object? enterpriseInformation = null,}) {
  return _then(GetOpeningStepAnswersResponseSuccess(
personalInformation: null == personalInformation ? _self.personalInformation : personalInformation // ignore: cast_nullable_to_non_nullable
as PersonalInformation,enterpriseInformation: null == enterpriseInformation ? _self.enterpriseInformation : enterpriseInformation // ignore: cast_nullable_to_non_nullable
as EnterpriseInformation,
  ));
}

/// Create a copy of GetOpeningStepAnswersResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalInformationCopyWith<$Res> get personalInformation {
  
  return $PersonalInformationCopyWith<$Res>(_self.personalInformation, (value) {
    return _then(_self.copyWith(personalInformation: value));
  });
}/// Create a copy of GetOpeningStepAnswersResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnterpriseInformationCopyWith<$Res> get enterpriseInformation {
  
  return $EnterpriseInformationCopyWith<$Res>(_self.enterpriseInformation, (value) {
    return _then(_self.copyWith(enterpriseInformation: value));
  });
}
}

PersonalInformation _$PersonalInformationFromJson(
  Map<String, dynamic> json
) {
    return PersonalInformationSuccess.fromJson(
      json
    );
}

/// @nodoc
mixin _$PersonalInformation {

 String? get rg; String? get cpf; String? get birthDate; String? get maritalStatus; String? get motherName; String? get placeOfBirth; bool get isPublicServant; bool get hasMei; bool get isPartner;
/// Create a copy of PersonalInformation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalInformationCopyWith<PersonalInformation> get copyWith => _$PersonalInformationCopyWithImpl<PersonalInformation>(this as PersonalInformation, _$identity);

  /// Serializes this PersonalInformation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalInformation&&(identical(other.rg, rg) || other.rg == rg)&&(identical(other.cpf, cpf) || other.cpf == cpf)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.maritalStatus, maritalStatus) || other.maritalStatus == maritalStatus)&&(identical(other.motherName, motherName) || other.motherName == motherName)&&(identical(other.placeOfBirth, placeOfBirth) || other.placeOfBirth == placeOfBirth)&&(identical(other.isPublicServant, isPublicServant) || other.isPublicServant == isPublicServant)&&(identical(other.hasMei, hasMei) || other.hasMei == hasMei)&&(identical(other.isPartner, isPartner) || other.isPartner == isPartner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rg,cpf,birthDate,maritalStatus,motherName,placeOfBirth,isPublicServant,hasMei,isPartner);

@override
String toString() {
  return 'PersonalInformation(rg: $rg, cpf: $cpf, birthDate: $birthDate, maritalStatus: $maritalStatus, motherName: $motherName, placeOfBirth: $placeOfBirth, isPublicServant: $isPublicServant, hasMei: $hasMei, isPartner: $isPartner)';
}


}

/// @nodoc
abstract mixin class $PersonalInformationCopyWith<$Res>  {
  factory $PersonalInformationCopyWith(PersonalInformation value, $Res Function(PersonalInformation) _then) = _$PersonalInformationCopyWithImpl;
@useResult
$Res call({
 String? rg, String? cpf, String? birthDate, String? maritalStatus, String? motherName, String? placeOfBirth, bool isPublicServant, bool hasMei, bool isPartner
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
@pragma('vm:prefer-inline') @override $Res call({Object? rg = freezed,Object? cpf = freezed,Object? birthDate = freezed,Object? maritalStatus = freezed,Object? motherName = freezed,Object? placeOfBirth = freezed,Object? isPublicServant = null,Object? hasMei = null,Object? isPartner = null,}) {
  return _then(_self.copyWith(
rg: freezed == rg ? _self.rg : rg // ignore: cast_nullable_to_non_nullable
as String?,cpf: freezed == cpf ? _self.cpf : cpf // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,maritalStatus: freezed == maritalStatus ? _self.maritalStatus : maritalStatus // ignore: cast_nullable_to_non_nullable
as String?,motherName: freezed == motherName ? _self.motherName : motherName // ignore: cast_nullable_to_non_nullable
as String?,placeOfBirth: freezed == placeOfBirth ? _self.placeOfBirth : placeOfBirth // ignore: cast_nullable_to_non_nullable
as String?,isPublicServant: null == isPublicServant ? _self.isPublicServant : isPublicServant // ignore: cast_nullable_to_non_nullable
as bool,hasMei: null == hasMei ? _self.hasMei : hasMei // ignore: cast_nullable_to_non_nullable
as bool,isPartner: null == isPartner ? _self.isPartner : isPartner // ignore: cast_nullable_to_non_nullable
as bool,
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( PersonalInformationSuccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case PersonalInformationSuccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( PersonalInformationSuccess value)  $default,){
final _that = this;
switch (_that) {
case PersonalInformationSuccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( PersonalInformationSuccess value)?  $default,){
final _that = this;
switch (_that) {
case PersonalInformationSuccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? rg,  String? cpf,  String? birthDate,  String? maritalStatus,  String? motherName,  String? placeOfBirth,  bool isPublicServant,  bool hasMei,  bool isPartner)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case PersonalInformationSuccess() when $default != null:
return $default(_that.rg,_that.cpf,_that.birthDate,_that.maritalStatus,_that.motherName,_that.placeOfBirth,_that.isPublicServant,_that.hasMei,_that.isPartner);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? rg,  String? cpf,  String? birthDate,  String? maritalStatus,  String? motherName,  String? placeOfBirth,  bool isPublicServant,  bool hasMei,  bool isPartner)  $default,) {final _that = this;
switch (_that) {
case PersonalInformationSuccess():
return $default(_that.rg,_that.cpf,_that.birthDate,_that.maritalStatus,_that.motherName,_that.placeOfBirth,_that.isPublicServant,_that.hasMei,_that.isPartner);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? rg,  String? cpf,  String? birthDate,  String? maritalStatus,  String? motherName,  String? placeOfBirth,  bool isPublicServant,  bool hasMei,  bool isPartner)?  $default,) {final _that = this;
switch (_that) {
case PersonalInformationSuccess() when $default != null:
return $default(_that.rg,_that.cpf,_that.birthDate,_that.maritalStatus,_that.motherName,_that.placeOfBirth,_that.isPublicServant,_that.hasMei,_that.isPartner);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PersonalInformationSuccess implements PersonalInformation {
  const PersonalInformationSuccess({required this.rg, required this.cpf, required this.birthDate, required this.maritalStatus, required this.motherName, required this.placeOfBirth, required this.isPublicServant, required this.hasMei, required this.isPartner});
  factory PersonalInformationSuccess.fromJson(Map<String, dynamic> json) => _$PersonalInformationSuccessFromJson(json);

@override final  String? rg;
@override final  String? cpf;
@override final  String? birthDate;
@override final  String? maritalStatus;
@override final  String? motherName;
@override final  String? placeOfBirth;
@override final  bool isPublicServant;
@override final  bool hasMei;
@override final  bool isPartner;

/// Create a copy of PersonalInformation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalInformationSuccessCopyWith<PersonalInformationSuccess> get copyWith => _$PersonalInformationSuccessCopyWithImpl<PersonalInformationSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalInformationSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalInformationSuccess&&(identical(other.rg, rg) || other.rg == rg)&&(identical(other.cpf, cpf) || other.cpf == cpf)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.maritalStatus, maritalStatus) || other.maritalStatus == maritalStatus)&&(identical(other.motherName, motherName) || other.motherName == motherName)&&(identical(other.placeOfBirth, placeOfBirth) || other.placeOfBirth == placeOfBirth)&&(identical(other.isPublicServant, isPublicServant) || other.isPublicServant == isPublicServant)&&(identical(other.hasMei, hasMei) || other.hasMei == hasMei)&&(identical(other.isPartner, isPartner) || other.isPartner == isPartner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rg,cpf,birthDate,maritalStatus,motherName,placeOfBirth,isPublicServant,hasMei,isPartner);

@override
String toString() {
  return 'PersonalInformation(rg: $rg, cpf: $cpf, birthDate: $birthDate, maritalStatus: $maritalStatus, motherName: $motherName, placeOfBirth: $placeOfBirth, isPublicServant: $isPublicServant, hasMei: $hasMei, isPartner: $isPartner)';
}


}

/// @nodoc
abstract mixin class $PersonalInformationSuccessCopyWith<$Res> implements $PersonalInformationCopyWith<$Res> {
  factory $PersonalInformationSuccessCopyWith(PersonalInformationSuccess value, $Res Function(PersonalInformationSuccess) _then) = _$PersonalInformationSuccessCopyWithImpl;
@override @useResult
$Res call({
 String? rg, String? cpf, String? birthDate, String? maritalStatus, String? motherName, String? placeOfBirth, bool isPublicServant, bool hasMei, bool isPartner
});




}
/// @nodoc
class _$PersonalInformationSuccessCopyWithImpl<$Res>
    implements $PersonalInformationSuccessCopyWith<$Res> {
  _$PersonalInformationSuccessCopyWithImpl(this._self, this._then);

  final PersonalInformationSuccess _self;
  final $Res Function(PersonalInformationSuccess) _then;

/// Create a copy of PersonalInformation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rg = freezed,Object? cpf = freezed,Object? birthDate = freezed,Object? maritalStatus = freezed,Object? motherName = freezed,Object? placeOfBirth = freezed,Object? isPublicServant = null,Object? hasMei = null,Object? isPartner = null,}) {
  return _then(PersonalInformationSuccess(
rg: freezed == rg ? _self.rg : rg // ignore: cast_nullable_to_non_nullable
as String?,cpf: freezed == cpf ? _self.cpf : cpf // ignore: cast_nullable_to_non_nullable
as String?,birthDate: freezed == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String?,maritalStatus: freezed == maritalStatus ? _self.maritalStatus : maritalStatus // ignore: cast_nullable_to_non_nullable
as String?,motherName: freezed == motherName ? _self.motherName : motherName // ignore: cast_nullable_to_non_nullable
as String?,placeOfBirth: freezed == placeOfBirth ? _self.placeOfBirth : placeOfBirth // ignore: cast_nullable_to_non_nullable
as String?,isPublicServant: null == isPublicServant ? _self.isPublicServant : isPublicServant // ignore: cast_nullable_to_non_nullable
as bool,hasMei: null == hasMei ? _self.hasMei : hasMei // ignore: cast_nullable_to_non_nullable
as bool,isPartner: null == isPartner ? _self.isPartner : isPartner // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

PersonalInformationAddress _$PersonalInformationAddressFromJson(
  Map<String, dynamic> json
) {
    return PersonalInformationAddressSuccess.fromJson(
      json
    );
}

/// @nodoc
mixin _$PersonalInformationAddress {

 String? get state; String? get city;
/// Create a copy of PersonalInformationAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalInformationAddressCopyWith<PersonalInformationAddress> get copyWith => _$PersonalInformationAddressCopyWithImpl<PersonalInformationAddress>(this as PersonalInformationAddress, _$identity);

  /// Serializes this PersonalInformationAddress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalInformationAddress&&(identical(other.state, state) || other.state == state)&&(identical(other.city, city) || other.city == city));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,state,city);

@override
String toString() {
  return 'PersonalInformationAddress(state: $state, city: $city)';
}


}

/// @nodoc
abstract mixin class $PersonalInformationAddressCopyWith<$Res>  {
  factory $PersonalInformationAddressCopyWith(PersonalInformationAddress value, $Res Function(PersonalInformationAddress) _then) = _$PersonalInformationAddressCopyWithImpl;
@useResult
$Res call({
 String? state, String? city
});




}
/// @nodoc
class _$PersonalInformationAddressCopyWithImpl<$Res>
    implements $PersonalInformationAddressCopyWith<$Res> {
  _$PersonalInformationAddressCopyWithImpl(this._self, this._then);

  final PersonalInformationAddress _self;
  final $Res Function(PersonalInformationAddress) _then;

/// Create a copy of PersonalInformationAddress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = freezed,Object? city = freezed,}) {
  return _then(_self.copyWith(
state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonalInformationAddress].
extension PersonalInformationAddressPatterns on PersonalInformationAddress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( PersonalInformationAddressSuccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case PersonalInformationAddressSuccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( PersonalInformationAddressSuccess value)  $default,){
final _that = this;
switch (_that) {
case PersonalInformationAddressSuccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( PersonalInformationAddressSuccess value)?  $default,){
final _that = this;
switch (_that) {
case PersonalInformationAddressSuccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? state,  String? city)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case PersonalInformationAddressSuccess() when $default != null:
return $default(_that.state,_that.city);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? state,  String? city)  $default,) {final _that = this;
switch (_that) {
case PersonalInformationAddressSuccess():
return $default(_that.state,_that.city);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? state,  String? city)?  $default,) {final _that = this;
switch (_that) {
case PersonalInformationAddressSuccess() when $default != null:
return $default(_that.state,_that.city);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PersonalInformationAddressSuccess implements PersonalInformationAddress {
  const PersonalInformationAddressSuccess({required this.state, required this.city});
  factory PersonalInformationAddressSuccess.fromJson(Map<String, dynamic> json) => _$PersonalInformationAddressSuccessFromJson(json);

@override final  String? state;
@override final  String? city;

/// Create a copy of PersonalInformationAddress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalInformationAddressSuccessCopyWith<PersonalInformationAddressSuccess> get copyWith => _$PersonalInformationAddressSuccessCopyWithImpl<PersonalInformationAddressSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalInformationAddressSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalInformationAddressSuccess&&(identical(other.state, state) || other.state == state)&&(identical(other.city, city) || other.city == city));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,state,city);

@override
String toString() {
  return 'PersonalInformationAddress(state: $state, city: $city)';
}


}

/// @nodoc
abstract mixin class $PersonalInformationAddressSuccessCopyWith<$Res> implements $PersonalInformationAddressCopyWith<$Res> {
  factory $PersonalInformationAddressSuccessCopyWith(PersonalInformationAddressSuccess value, $Res Function(PersonalInformationAddressSuccess) _then) = _$PersonalInformationAddressSuccessCopyWithImpl;
@override @useResult
$Res call({
 String? state, String? city
});




}
/// @nodoc
class _$PersonalInformationAddressSuccessCopyWithImpl<$Res>
    implements $PersonalInformationAddressSuccessCopyWith<$Res> {
  _$PersonalInformationAddressSuccessCopyWithImpl(this._self, this._then);

  final PersonalInformationAddressSuccess _self;
  final $Res Function(PersonalInformationAddressSuccess) _then;

/// Create a copy of PersonalInformationAddress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = freezed,Object? city = freezed,}) {
  return _then(PersonalInformationAddressSuccess(
state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

EnterpriseInformation _$EnterpriseInformationFromJson(
  Map<String, dynamic> json
) {
    return EnterpriseInformationSuccess.fromJson(
      json
    );
}

/// @nodoc
mixin _$EnterpriseInformation {

 EnterpriseAddress? get address; bool get isVirtualOfficeOptant; String? get iptuFile; String? get rentalContractFile;
/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnterpriseInformationCopyWith<EnterpriseInformation> get copyWith => _$EnterpriseInformationCopyWithImpl<EnterpriseInformation>(this as EnterpriseInformation, _$identity);

  /// Serializes this EnterpriseInformation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnterpriseInformation&&(identical(other.address, address) || other.address == address)&&(identical(other.isVirtualOfficeOptant, isVirtualOfficeOptant) || other.isVirtualOfficeOptant == isVirtualOfficeOptant)&&(identical(other.iptuFile, iptuFile) || other.iptuFile == iptuFile)&&(identical(other.rentalContractFile, rentalContractFile) || other.rentalContractFile == rentalContractFile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,isVirtualOfficeOptant,iptuFile,rentalContractFile);

@override
String toString() {
  return 'EnterpriseInformation(address: $address, isVirtualOfficeOptant: $isVirtualOfficeOptant, iptuFile: $iptuFile, rentalContractFile: $rentalContractFile)';
}


}

/// @nodoc
abstract mixin class $EnterpriseInformationCopyWith<$Res>  {
  factory $EnterpriseInformationCopyWith(EnterpriseInformation value, $Res Function(EnterpriseInformation) _then) = _$EnterpriseInformationCopyWithImpl;
@useResult
$Res call({
 EnterpriseAddress? address, bool isVirtualOfficeOptant, String? iptuFile, String? rentalContractFile
});


$EnterpriseAddressCopyWith<$Res>? get address;

}
/// @nodoc
class _$EnterpriseInformationCopyWithImpl<$Res>
    implements $EnterpriseInformationCopyWith<$Res> {
  _$EnterpriseInformationCopyWithImpl(this._self, this._then);

  final EnterpriseInformation _self;
  final $Res Function(EnterpriseInformation) _then;

/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? address = freezed,Object? isVirtualOfficeOptant = null,Object? iptuFile = freezed,Object? rentalContractFile = freezed,}) {
  return _then(_self.copyWith(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as EnterpriseAddress?,isVirtualOfficeOptant: null == isVirtualOfficeOptant ? _self.isVirtualOfficeOptant : isVirtualOfficeOptant // ignore: cast_nullable_to_non_nullable
as bool,iptuFile: freezed == iptuFile ? _self.iptuFile : iptuFile // ignore: cast_nullable_to_non_nullable
as String?,rentalContractFile: freezed == rentalContractFile ? _self.rentalContractFile : rentalContractFile // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnterpriseAddressCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $EnterpriseAddressCopyWith<$Res>(_self.address!, (value) {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( EnterpriseInformationSuccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case EnterpriseInformationSuccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( EnterpriseInformationSuccess value)  $default,){
final _that = this;
switch (_that) {
case EnterpriseInformationSuccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( EnterpriseInformationSuccess value)?  $default,){
final _that = this;
switch (_that) {
case EnterpriseInformationSuccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EnterpriseAddress? address,  bool isVirtualOfficeOptant,  String? iptuFile,  String? rentalContractFile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case EnterpriseInformationSuccess() when $default != null:
return $default(_that.address,_that.isVirtualOfficeOptant,_that.iptuFile,_that.rentalContractFile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EnterpriseAddress? address,  bool isVirtualOfficeOptant,  String? iptuFile,  String? rentalContractFile)  $default,) {final _that = this;
switch (_that) {
case EnterpriseInformationSuccess():
return $default(_that.address,_that.isVirtualOfficeOptant,_that.iptuFile,_that.rentalContractFile);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EnterpriseAddress? address,  bool isVirtualOfficeOptant,  String? iptuFile,  String? rentalContractFile)?  $default,) {final _that = this;
switch (_that) {
case EnterpriseInformationSuccess() when $default != null:
return $default(_that.address,_that.isVirtualOfficeOptant,_that.iptuFile,_that.rentalContractFile);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class EnterpriseInformationSuccess implements EnterpriseInformation {
  const EnterpriseInformationSuccess({required this.address, required this.isVirtualOfficeOptant, required this.iptuFile, required this.rentalContractFile});
  factory EnterpriseInformationSuccess.fromJson(Map<String, dynamic> json) => _$EnterpriseInformationSuccessFromJson(json);

@override final  EnterpriseAddress? address;
@override final  bool isVirtualOfficeOptant;
@override final  String? iptuFile;
@override final  String? rentalContractFile;

/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnterpriseInformationSuccessCopyWith<EnterpriseInformationSuccess> get copyWith => _$EnterpriseInformationSuccessCopyWithImpl<EnterpriseInformationSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnterpriseInformationSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnterpriseInformationSuccess&&(identical(other.address, address) || other.address == address)&&(identical(other.isVirtualOfficeOptant, isVirtualOfficeOptant) || other.isVirtualOfficeOptant == isVirtualOfficeOptant)&&(identical(other.iptuFile, iptuFile) || other.iptuFile == iptuFile)&&(identical(other.rentalContractFile, rentalContractFile) || other.rentalContractFile == rentalContractFile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,address,isVirtualOfficeOptant,iptuFile,rentalContractFile);

@override
String toString() {
  return 'EnterpriseInformation(address: $address, isVirtualOfficeOptant: $isVirtualOfficeOptant, iptuFile: $iptuFile, rentalContractFile: $rentalContractFile)';
}


}

/// @nodoc
abstract mixin class $EnterpriseInformationSuccessCopyWith<$Res> implements $EnterpriseInformationCopyWith<$Res> {
  factory $EnterpriseInformationSuccessCopyWith(EnterpriseInformationSuccess value, $Res Function(EnterpriseInformationSuccess) _then) = _$EnterpriseInformationSuccessCopyWithImpl;
@override @useResult
$Res call({
 EnterpriseAddress? address, bool isVirtualOfficeOptant, String? iptuFile, String? rentalContractFile
});


@override $EnterpriseAddressCopyWith<$Res>? get address;

}
/// @nodoc
class _$EnterpriseInformationSuccessCopyWithImpl<$Res>
    implements $EnterpriseInformationSuccessCopyWith<$Res> {
  _$EnterpriseInformationSuccessCopyWithImpl(this._self, this._then);

  final EnterpriseInformationSuccess _self;
  final $Res Function(EnterpriseInformationSuccess) _then;

/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? address = freezed,Object? isVirtualOfficeOptant = null,Object? iptuFile = freezed,Object? rentalContractFile = freezed,}) {
  return _then(EnterpriseInformationSuccess(
address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as EnterpriseAddress?,isVirtualOfficeOptant: null == isVirtualOfficeOptant ? _self.isVirtualOfficeOptant : isVirtualOfficeOptant // ignore: cast_nullable_to_non_nullable
as bool,iptuFile: freezed == iptuFile ? _self.iptuFile : iptuFile // ignore: cast_nullable_to_non_nullable
as String?,rentalContractFile: freezed == rentalContractFile ? _self.rentalContractFile : rentalContractFile // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of EnterpriseInformation
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnterpriseAddressCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $EnterpriseAddressCopyWith<$Res>(_self.address!, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}


/// @nodoc
mixin _$EnterpriseAddress {

 EnterprisePropertyType? get addressType; String? get street; String? get number; String? get neighborhood; String? get city; String? get state; String? get zipCode; String? get complement;
/// Create a copy of EnterpriseAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnterpriseAddressCopyWith<EnterpriseAddress> get copyWith => _$EnterpriseAddressCopyWithImpl<EnterpriseAddress>(this as EnterpriseAddress, _$identity);

  /// Serializes this EnterpriseAddress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnterpriseAddress&&(identical(other.addressType, addressType) || other.addressType == addressType)&&(identical(other.street, street) || other.street == street)&&(identical(other.number, number) || other.number == number)&&(identical(other.neighborhood, neighborhood) || other.neighborhood == neighborhood)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.zipCode, zipCode) || other.zipCode == zipCode)&&(identical(other.complement, complement) || other.complement == complement));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,addressType,street,number,neighborhood,city,state,zipCode,complement);

@override
String toString() {
  return 'EnterpriseAddress(addressType: $addressType, street: $street, number: $number, neighborhood: $neighborhood, city: $city, state: $state, zipCode: $zipCode, complement: $complement)';
}


}

/// @nodoc
abstract mixin class $EnterpriseAddressCopyWith<$Res>  {
  factory $EnterpriseAddressCopyWith(EnterpriseAddress value, $Res Function(EnterpriseAddress) _then) = _$EnterpriseAddressCopyWithImpl;
@useResult
$Res call({
 EnterprisePropertyType? addressType, String? street, String? number, String? neighborhood, String? city, String? state, String? zipCode, String? complement
});




}
/// @nodoc
class _$EnterpriseAddressCopyWithImpl<$Res>
    implements $EnterpriseAddressCopyWith<$Res> {
  _$EnterpriseAddressCopyWithImpl(this._self, this._then);

  final EnterpriseAddress _self;
  final $Res Function(EnterpriseAddress) _then;

/// Create a copy of EnterpriseAddress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? addressType = freezed,Object? street = freezed,Object? number = freezed,Object? neighborhood = freezed,Object? city = freezed,Object? state = freezed,Object? zipCode = freezed,Object? complement = freezed,}) {
  return _then(_self.copyWith(
addressType: freezed == addressType ? _self.addressType : addressType // ignore: cast_nullable_to_non_nullable
as EnterprisePropertyType?,street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,neighborhood: freezed == neighborhood ? _self.neighborhood : neighborhood // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,zipCode: freezed == zipCode ? _self.zipCode : zipCode // ignore: cast_nullable_to_non_nullable
as String?,complement: freezed == complement ? _self.complement : complement // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EnterpriseAddress].
extension EnterpriseAddressPatterns on EnterpriseAddress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EnterpriseAddress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EnterpriseAddress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EnterpriseAddress value)  $default,){
final _that = this;
switch (_that) {
case _EnterpriseAddress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EnterpriseAddress value)?  $default,){
final _that = this;
switch (_that) {
case _EnterpriseAddress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EnterprisePropertyType? addressType,  String? street,  String? number,  String? neighborhood,  String? city,  String? state,  String? zipCode,  String? complement)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnterpriseAddress() when $default != null:
return $default(_that.addressType,_that.street,_that.number,_that.neighborhood,_that.city,_that.state,_that.zipCode,_that.complement);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EnterprisePropertyType? addressType,  String? street,  String? number,  String? neighborhood,  String? city,  String? state,  String? zipCode,  String? complement)  $default,) {final _that = this;
switch (_that) {
case _EnterpriseAddress():
return $default(_that.addressType,_that.street,_that.number,_that.neighborhood,_that.city,_that.state,_that.zipCode,_that.complement);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EnterprisePropertyType? addressType,  String? street,  String? number,  String? neighborhood,  String? city,  String? state,  String? zipCode,  String? complement)?  $default,) {final _that = this;
switch (_that) {
case _EnterpriseAddress() when $default != null:
return $default(_that.addressType,_that.street,_that.number,_that.neighborhood,_that.city,_that.state,_that.zipCode,_that.complement);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnterpriseAddress implements EnterpriseAddress {
   _EnterpriseAddress({required this.addressType, required this.street, required this.number, required this.neighborhood, required this.city, required this.state, required this.zipCode, required this.complement});
  factory _EnterpriseAddress.fromJson(Map<String, dynamic> json) => _$EnterpriseAddressFromJson(json);

@override final  EnterprisePropertyType? addressType;
@override final  String? street;
@override final  String? number;
@override final  String? neighborhood;
@override final  String? city;
@override final  String? state;
@override final  String? zipCode;
@override final  String? complement;

/// Create a copy of EnterpriseAddress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnterpriseAddressCopyWith<_EnterpriseAddress> get copyWith => __$EnterpriseAddressCopyWithImpl<_EnterpriseAddress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EnterpriseAddressToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnterpriseAddress&&(identical(other.addressType, addressType) || other.addressType == addressType)&&(identical(other.street, street) || other.street == street)&&(identical(other.number, number) || other.number == number)&&(identical(other.neighborhood, neighborhood) || other.neighborhood == neighborhood)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.zipCode, zipCode) || other.zipCode == zipCode)&&(identical(other.complement, complement) || other.complement == complement));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,addressType,street,number,neighborhood,city,state,zipCode,complement);

@override
String toString() {
  return 'EnterpriseAddress(addressType: $addressType, street: $street, number: $number, neighborhood: $neighborhood, city: $city, state: $state, zipCode: $zipCode, complement: $complement)';
}


}

/// @nodoc
abstract mixin class _$EnterpriseAddressCopyWith<$Res> implements $EnterpriseAddressCopyWith<$Res> {
  factory _$EnterpriseAddressCopyWith(_EnterpriseAddress value, $Res Function(_EnterpriseAddress) _then) = __$EnterpriseAddressCopyWithImpl;
@override @useResult
$Res call({
 EnterprisePropertyType? addressType, String? street, String? number, String? neighborhood, String? city, String? state, String? zipCode, String? complement
});




}
/// @nodoc
class __$EnterpriseAddressCopyWithImpl<$Res>
    implements _$EnterpriseAddressCopyWith<$Res> {
  __$EnterpriseAddressCopyWithImpl(this._self, this._then);

  final _EnterpriseAddress _self;
  final $Res Function(_EnterpriseAddress) _then;

/// Create a copy of EnterpriseAddress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? addressType = freezed,Object? street = freezed,Object? number = freezed,Object? neighborhood = freezed,Object? city = freezed,Object? state = freezed,Object? zipCode = freezed,Object? complement = freezed,}) {
  return _then(_EnterpriseAddress(
addressType: freezed == addressType ? _self.addressType : addressType // ignore: cast_nullable_to_non_nullable
as EnterprisePropertyType?,street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
as String?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String?,neighborhood: freezed == neighborhood ? _self.neighborhood : neighborhood // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,zipCode: freezed == zipCode ? _self.zipCode : zipCode // ignore: cast_nullable_to_non_nullable
as String?,complement: freezed == complement ? _self.complement : complement // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
