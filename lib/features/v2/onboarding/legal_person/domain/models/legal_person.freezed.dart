// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'legal_person.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LegalPerson {

 EnterpriseAddress get enterpriseOpeningAddress; set enterpriseOpeningAddress(EnterpriseAddress value); EnterpriseAddressType get enterpriseAddressType; set enterpriseAddressType(EnterpriseAddressType value); EnterprisePropertyType get enterprisePropertyType; set enterprisePropertyType(EnterprisePropertyType value); String get enterpriseTradingName; set enterpriseTradingName(String value); String get enterpriseLegalName; set enterpriseLegalName(String value); bool get hasOtherPartners; set hasOtherPartners(bool value); bool get hasAcceptedVirtualAddressCaveo; set hasAcceptedVirtualAddressCaveo(bool value); String get iptuFile; set iptuFile(String value); String get rentalContractFile; set rentalContractFile(String value);
/// Create a copy of LegalPerson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LegalPersonCopyWith<LegalPerson> get copyWith => _$LegalPersonCopyWithImpl<LegalPerson>(this as LegalPerson, _$identity);

  /// Serializes this LegalPerson to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'LegalPerson(enterpriseOpeningAddress: $enterpriseOpeningAddress, enterpriseAddressType: $enterpriseAddressType, enterprisePropertyType: $enterprisePropertyType, enterpriseTradingName: $enterpriseTradingName, enterpriseLegalName: $enterpriseLegalName, hasOtherPartners: $hasOtherPartners, hasAcceptedVirtualAddressCaveo: $hasAcceptedVirtualAddressCaveo, iptuFile: $iptuFile, rentalContractFile: $rentalContractFile)';
}


}

/// @nodoc
abstract mixin class $LegalPersonCopyWith<$Res>  {
  factory $LegalPersonCopyWith(LegalPerson value, $Res Function(LegalPerson) _then) = _$LegalPersonCopyWithImpl;
@useResult
$Res call({
 EnterpriseAddress enterpriseOpeningAddress, EnterpriseAddressType enterpriseAddressType, EnterprisePropertyType enterprisePropertyType, String enterpriseTradingName, String enterpriseLegalName, bool hasOtherPartners, bool hasAcceptedVirtualAddressCaveo, String iptuFile, String rentalContractFile
});


$EnterpriseAddressCopyWith<$Res> get enterpriseOpeningAddress;

}
/// @nodoc
class _$LegalPersonCopyWithImpl<$Res>
    implements $LegalPersonCopyWith<$Res> {
  _$LegalPersonCopyWithImpl(this._self, this._then);

  final LegalPerson _self;
  final $Res Function(LegalPerson) _then;

/// Create a copy of LegalPerson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enterpriseOpeningAddress = null,Object? enterpriseAddressType = null,Object? enterprisePropertyType = null,Object? enterpriseTradingName = null,Object? enterpriseLegalName = null,Object? hasOtherPartners = null,Object? hasAcceptedVirtualAddressCaveo = null,Object? iptuFile = null,Object? rentalContractFile = null,}) {
  return _then(_self.copyWith(
enterpriseOpeningAddress: null == enterpriseOpeningAddress ? _self.enterpriseOpeningAddress : enterpriseOpeningAddress // ignore: cast_nullable_to_non_nullable
as EnterpriseAddress,enterpriseAddressType: null == enterpriseAddressType ? _self.enterpriseAddressType : enterpriseAddressType // ignore: cast_nullable_to_non_nullable
as EnterpriseAddressType,enterprisePropertyType: null == enterprisePropertyType ? _self.enterprisePropertyType : enterprisePropertyType // ignore: cast_nullable_to_non_nullable
as EnterprisePropertyType,enterpriseTradingName: null == enterpriseTradingName ? _self.enterpriseTradingName : enterpriseTradingName // ignore: cast_nullable_to_non_nullable
as String,enterpriseLegalName: null == enterpriseLegalName ? _self.enterpriseLegalName : enterpriseLegalName // ignore: cast_nullable_to_non_nullable
as String,hasOtherPartners: null == hasOtherPartners ? _self.hasOtherPartners : hasOtherPartners // ignore: cast_nullable_to_non_nullable
as bool,hasAcceptedVirtualAddressCaveo: null == hasAcceptedVirtualAddressCaveo ? _self.hasAcceptedVirtualAddressCaveo : hasAcceptedVirtualAddressCaveo // ignore: cast_nullable_to_non_nullable
as bool,iptuFile: null == iptuFile ? _self.iptuFile : iptuFile // ignore: cast_nullable_to_non_nullable
as String,rentalContractFile: null == rentalContractFile ? _self.rentalContractFile : rentalContractFile // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of LegalPerson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnterpriseAddressCopyWith<$Res> get enterpriseOpeningAddress {
  
  return $EnterpriseAddressCopyWith<$Res>(_self.enterpriseOpeningAddress, (value) {
    return _then(_self.copyWith(enterpriseOpeningAddress: value));
  });
}
}


/// Adds pattern-matching-related methods to [LegalPerson].
extension LegalPersonPatterns on LegalPerson {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LegalPerson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LegalPerson() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LegalPerson value)  $default,){
final _that = this;
switch (_that) {
case _LegalPerson():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LegalPerson value)?  $default,){
final _that = this;
switch (_that) {
case _LegalPerson() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EnterpriseAddress enterpriseOpeningAddress,  EnterpriseAddressType enterpriseAddressType,  EnterprisePropertyType enterprisePropertyType,  String enterpriseTradingName,  String enterpriseLegalName,  bool hasOtherPartners,  bool hasAcceptedVirtualAddressCaveo,  String iptuFile,  String rentalContractFile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LegalPerson() when $default != null:
return $default(_that.enterpriseOpeningAddress,_that.enterpriseAddressType,_that.enterprisePropertyType,_that.enterpriseTradingName,_that.enterpriseLegalName,_that.hasOtherPartners,_that.hasAcceptedVirtualAddressCaveo,_that.iptuFile,_that.rentalContractFile);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EnterpriseAddress enterpriseOpeningAddress,  EnterpriseAddressType enterpriseAddressType,  EnterprisePropertyType enterprisePropertyType,  String enterpriseTradingName,  String enterpriseLegalName,  bool hasOtherPartners,  bool hasAcceptedVirtualAddressCaveo,  String iptuFile,  String rentalContractFile)  $default,) {final _that = this;
switch (_that) {
case _LegalPerson():
return $default(_that.enterpriseOpeningAddress,_that.enterpriseAddressType,_that.enterprisePropertyType,_that.enterpriseTradingName,_that.enterpriseLegalName,_that.hasOtherPartners,_that.hasAcceptedVirtualAddressCaveo,_that.iptuFile,_that.rentalContractFile);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EnterpriseAddress enterpriseOpeningAddress,  EnterpriseAddressType enterpriseAddressType,  EnterprisePropertyType enterprisePropertyType,  String enterpriseTradingName,  String enterpriseLegalName,  bool hasOtherPartners,  bool hasAcceptedVirtualAddressCaveo,  String iptuFile,  String rentalContractFile)?  $default,) {final _that = this;
switch (_that) {
case _LegalPerson() when $default != null:
return $default(_that.enterpriseOpeningAddress,_that.enterpriseAddressType,_that.enterprisePropertyType,_that.enterpriseTradingName,_that.enterpriseLegalName,_that.hasOtherPartners,_that.hasAcceptedVirtualAddressCaveo,_that.iptuFile,_that.rentalContractFile);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LegalPerson implements LegalPerson {
   _LegalPerson({required this.enterpriseOpeningAddress, required this.enterpriseAddressType, required this.enterprisePropertyType, required this.enterpriseTradingName, required this.enterpriseLegalName, required this.hasOtherPartners, required this.hasAcceptedVirtualAddressCaveo, required this.iptuFile, required this.rentalContractFile});
  factory _LegalPerson.fromJson(Map<String, dynamic> json) => _$LegalPersonFromJson(json);

@override  EnterpriseAddress enterpriseOpeningAddress;
@override  EnterpriseAddressType enterpriseAddressType;
@override  EnterprisePropertyType enterprisePropertyType;
@override  String enterpriseTradingName;
@override  String enterpriseLegalName;
@override  bool hasOtherPartners;
@override  bool hasAcceptedVirtualAddressCaveo;
@override  String iptuFile;
@override  String rentalContractFile;

/// Create a copy of LegalPerson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LegalPersonCopyWith<_LegalPerson> get copyWith => __$LegalPersonCopyWithImpl<_LegalPerson>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LegalPersonToJson(this, );
}



@override
String toString() {
  return 'LegalPerson(enterpriseOpeningAddress: $enterpriseOpeningAddress, enterpriseAddressType: $enterpriseAddressType, enterprisePropertyType: $enterprisePropertyType, enterpriseTradingName: $enterpriseTradingName, enterpriseLegalName: $enterpriseLegalName, hasOtherPartners: $hasOtherPartners, hasAcceptedVirtualAddressCaveo: $hasAcceptedVirtualAddressCaveo, iptuFile: $iptuFile, rentalContractFile: $rentalContractFile)';
}


}

/// @nodoc
abstract mixin class _$LegalPersonCopyWith<$Res> implements $LegalPersonCopyWith<$Res> {
  factory _$LegalPersonCopyWith(_LegalPerson value, $Res Function(_LegalPerson) _then) = __$LegalPersonCopyWithImpl;
@override @useResult
$Res call({
 EnterpriseAddress enterpriseOpeningAddress, EnterpriseAddressType enterpriseAddressType, EnterprisePropertyType enterprisePropertyType, String enterpriseTradingName, String enterpriseLegalName, bool hasOtherPartners, bool hasAcceptedVirtualAddressCaveo, String iptuFile, String rentalContractFile
});


@override $EnterpriseAddressCopyWith<$Res> get enterpriseOpeningAddress;

}
/// @nodoc
class __$LegalPersonCopyWithImpl<$Res>
    implements _$LegalPersonCopyWith<$Res> {
  __$LegalPersonCopyWithImpl(this._self, this._then);

  final _LegalPerson _self;
  final $Res Function(_LegalPerson) _then;

/// Create a copy of LegalPerson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enterpriseOpeningAddress = null,Object? enterpriseAddressType = null,Object? enterprisePropertyType = null,Object? enterpriseTradingName = null,Object? enterpriseLegalName = null,Object? hasOtherPartners = null,Object? hasAcceptedVirtualAddressCaveo = null,Object? iptuFile = null,Object? rentalContractFile = null,}) {
  return _then(_LegalPerson(
enterpriseOpeningAddress: null == enterpriseOpeningAddress ? _self.enterpriseOpeningAddress : enterpriseOpeningAddress // ignore: cast_nullable_to_non_nullable
as EnterpriseAddress,enterpriseAddressType: null == enterpriseAddressType ? _self.enterpriseAddressType : enterpriseAddressType // ignore: cast_nullable_to_non_nullable
as EnterpriseAddressType,enterprisePropertyType: null == enterprisePropertyType ? _self.enterprisePropertyType : enterprisePropertyType // ignore: cast_nullable_to_non_nullable
as EnterprisePropertyType,enterpriseTradingName: null == enterpriseTradingName ? _self.enterpriseTradingName : enterpriseTradingName // ignore: cast_nullable_to_non_nullable
as String,enterpriseLegalName: null == enterpriseLegalName ? _self.enterpriseLegalName : enterpriseLegalName // ignore: cast_nullable_to_non_nullable
as String,hasOtherPartners: null == hasOtherPartners ? _self.hasOtherPartners : hasOtherPartners // ignore: cast_nullable_to_non_nullable
as bool,hasAcceptedVirtualAddressCaveo: null == hasAcceptedVirtualAddressCaveo ? _self.hasAcceptedVirtualAddressCaveo : hasAcceptedVirtualAddressCaveo // ignore: cast_nullable_to_non_nullable
as bool,iptuFile: null == iptuFile ? _self.iptuFile : iptuFile // ignore: cast_nullable_to_non_nullable
as String,rentalContractFile: null == rentalContractFile ? _self.rentalContractFile : rentalContractFile // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of LegalPerson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EnterpriseAddressCopyWith<$Res> get enterpriseOpeningAddress {
  
  return $EnterpriseAddressCopyWith<$Res>(_self.enterpriseOpeningAddress, (value) {
    return _then(_self.copyWith(enterpriseOpeningAddress: value));
  });
}
}


/// @nodoc
mixin _$EnterpriseAddress {

 EnterprisePropertyType get addressType; set addressType(EnterprisePropertyType value); bool get isResidentialAvailable; set isResidentialAvailable(bool value); String? get street; set street(String? value); String? get number; set number(String? value); String? get neighborhood; set neighborhood(String? value); String? get city; set city(String? value); String? get state; set state(String? value); String? get zipCode; set zipCode(String? value); String? get complement; set complement(String? value);
/// Create a copy of EnterpriseAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnterpriseAddressCopyWith<EnterpriseAddress> get copyWith => _$EnterpriseAddressCopyWithImpl<EnterpriseAddress>(this as EnterpriseAddress, _$identity);

  /// Serializes this EnterpriseAddress to a JSON map.
  Map<String, dynamic> toJson();




@override
String toString() {
  return 'EnterpriseAddress(addressType: $addressType, isResidentialAvailable: $isResidentialAvailable, street: $street, number: $number, neighborhood: $neighborhood, city: $city, state: $state, zipCode: $zipCode, complement: $complement)';
}


}

/// @nodoc
abstract mixin class $EnterpriseAddressCopyWith<$Res>  {
  factory $EnterpriseAddressCopyWith(EnterpriseAddress value, $Res Function(EnterpriseAddress) _then) = _$EnterpriseAddressCopyWithImpl;
@useResult
$Res call({
 EnterprisePropertyType addressType, bool isResidentialAvailable, String? street, String? number, String? neighborhood, String? city, String? state, String? zipCode, String? complement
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
@pragma('vm:prefer-inline') @override $Res call({Object? addressType = null,Object? isResidentialAvailable = null,Object? street = freezed,Object? number = freezed,Object? neighborhood = freezed,Object? city = freezed,Object? state = freezed,Object? zipCode = freezed,Object? complement = freezed,}) {
  return _then(_self.copyWith(
addressType: null == addressType ? _self.addressType : addressType // ignore: cast_nullable_to_non_nullable
as EnterprisePropertyType,isResidentialAvailable: null == isResidentialAvailable ? _self.isResidentialAvailable : isResidentialAvailable // ignore: cast_nullable_to_non_nullable
as bool,street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EnterprisePropertyType addressType,  bool isResidentialAvailable,  String? street,  String? number,  String? neighborhood,  String? city,  String? state,  String? zipCode,  String? complement)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EnterpriseAddress() when $default != null:
return $default(_that.addressType,_that.isResidentialAvailable,_that.street,_that.number,_that.neighborhood,_that.city,_that.state,_that.zipCode,_that.complement);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EnterprisePropertyType addressType,  bool isResidentialAvailable,  String? street,  String? number,  String? neighborhood,  String? city,  String? state,  String? zipCode,  String? complement)  $default,) {final _that = this;
switch (_that) {
case _EnterpriseAddress():
return $default(_that.addressType,_that.isResidentialAvailable,_that.street,_that.number,_that.neighborhood,_that.city,_that.state,_that.zipCode,_that.complement);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EnterprisePropertyType addressType,  bool isResidentialAvailable,  String? street,  String? number,  String? neighborhood,  String? city,  String? state,  String? zipCode,  String? complement)?  $default,) {final _that = this;
switch (_that) {
case _EnterpriseAddress() when $default != null:
return $default(_that.addressType,_that.isResidentialAvailable,_that.street,_that.number,_that.neighborhood,_that.city,_that.state,_that.zipCode,_that.complement);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EnterpriseAddress implements EnterpriseAddress {
   _EnterpriseAddress({required this.addressType, required this.isResidentialAvailable, required this.street, required this.number, required this.neighborhood, required this.city, required this.state, required this.zipCode, required this.complement});
  factory _EnterpriseAddress.fromJson(Map<String, dynamic> json) => _$EnterpriseAddressFromJson(json);

@override  EnterprisePropertyType addressType;
@override  bool isResidentialAvailable;
@override  String? street;
@override  String? number;
@override  String? neighborhood;
@override  String? city;
@override  String? state;
@override  String? zipCode;
@override  String? complement;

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
String toString() {
  return 'EnterpriseAddress(addressType: $addressType, isResidentialAvailable: $isResidentialAvailable, street: $street, number: $number, neighborhood: $neighborhood, city: $city, state: $state, zipCode: $zipCode, complement: $complement)';
}


}

/// @nodoc
abstract mixin class _$EnterpriseAddressCopyWith<$Res> implements $EnterpriseAddressCopyWith<$Res> {
  factory _$EnterpriseAddressCopyWith(_EnterpriseAddress value, $Res Function(_EnterpriseAddress) _then) = __$EnterpriseAddressCopyWithImpl;
@override @useResult
$Res call({
 EnterprisePropertyType addressType, bool isResidentialAvailable, String? street, String? number, String? neighborhood, String? city, String? state, String? zipCode, String? complement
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
@override @pragma('vm:prefer-inline') $Res call({Object? addressType = null,Object? isResidentialAvailable = null,Object? street = freezed,Object? number = freezed,Object? neighborhood = freezed,Object? city = freezed,Object? state = freezed,Object? zipCode = freezed,Object? complement = freezed,}) {
  return _then(_EnterpriseAddress(
addressType: null == addressType ? _self.addressType : addressType // ignore: cast_nullable_to_non_nullable
as EnterprisePropertyType,isResidentialAvailable: null == isResidentialAvailable ? _self.isResidentialAvailable : isResidentialAvailable // ignore: cast_nullable_to_non_nullable
as bool,street: freezed == street ? _self.street : street // ignore: cast_nullable_to_non_nullable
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
