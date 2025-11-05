// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'personal_resume_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
PersonalResumeModel _$PersonalResumeModelFromJson(
  Map<String, dynamic> json
) {
    return PersonalResumeModelSuccess.fromJson(
      json
    );
}

/// @nodoc
mixin _$PersonalResumeModel {

 String get name; PersonalResumeModelDocuments get personalResumeModelDocuments; PersonalResumeModelComplementaryData get personalResumeModelComplementaryData; PersonalInformationProfessionalStatus get personalInformationProfessionalStatus;
/// Create a copy of PersonalResumeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalResumeModelCopyWith<PersonalResumeModel> get copyWith => _$PersonalResumeModelCopyWithImpl<PersonalResumeModel>(this as PersonalResumeModel, _$identity);

  /// Serializes this PersonalResumeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalResumeModel&&(identical(other.name, name) || other.name == name)&&(identical(other.personalResumeModelDocuments, personalResumeModelDocuments) || other.personalResumeModelDocuments == personalResumeModelDocuments)&&(identical(other.personalResumeModelComplementaryData, personalResumeModelComplementaryData) || other.personalResumeModelComplementaryData == personalResumeModelComplementaryData)&&(identical(other.personalInformationProfessionalStatus, personalInformationProfessionalStatus) || other.personalInformationProfessionalStatus == personalInformationProfessionalStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,personalResumeModelDocuments,personalResumeModelComplementaryData,personalInformationProfessionalStatus);

@override
String toString() {
  return 'PersonalResumeModel(name: $name, personalResumeModelDocuments: $personalResumeModelDocuments, personalResumeModelComplementaryData: $personalResumeModelComplementaryData, personalInformationProfessionalStatus: $personalInformationProfessionalStatus)';
}


}

/// @nodoc
abstract mixin class $PersonalResumeModelCopyWith<$Res>  {
  factory $PersonalResumeModelCopyWith(PersonalResumeModel value, $Res Function(PersonalResumeModel) _then) = _$PersonalResumeModelCopyWithImpl;
@useResult
$Res call({
 String name, PersonalResumeModelDocuments personalResumeModelDocuments, PersonalResumeModelComplementaryData personalResumeModelComplementaryData, PersonalInformationProfessionalStatus personalInformationProfessionalStatus
});


$PersonalResumeModelDocumentsCopyWith<$Res> get personalResumeModelDocuments;$PersonalResumeModelComplementaryDataCopyWith<$Res> get personalResumeModelComplementaryData;$PersonalInformationProfessionalStatusCopyWith<$Res> get personalInformationProfessionalStatus;

}
/// @nodoc
class _$PersonalResumeModelCopyWithImpl<$Res>
    implements $PersonalResumeModelCopyWith<$Res> {
  _$PersonalResumeModelCopyWithImpl(this._self, this._then);

  final PersonalResumeModel _self;
  final $Res Function(PersonalResumeModel) _then;

/// Create a copy of PersonalResumeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? personalResumeModelDocuments = null,Object? personalResumeModelComplementaryData = null,Object? personalInformationProfessionalStatus = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,personalResumeModelDocuments: null == personalResumeModelDocuments ? _self.personalResumeModelDocuments : personalResumeModelDocuments // ignore: cast_nullable_to_non_nullable
as PersonalResumeModelDocuments,personalResumeModelComplementaryData: null == personalResumeModelComplementaryData ? _self.personalResumeModelComplementaryData : personalResumeModelComplementaryData // ignore: cast_nullable_to_non_nullable
as PersonalResumeModelComplementaryData,personalInformationProfessionalStatus: null == personalInformationProfessionalStatus ? _self.personalInformationProfessionalStatus : personalInformationProfessionalStatus // ignore: cast_nullable_to_non_nullable
as PersonalInformationProfessionalStatus,
  ));
}
/// Create a copy of PersonalResumeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalResumeModelDocumentsCopyWith<$Res> get personalResumeModelDocuments {
  
  return $PersonalResumeModelDocumentsCopyWith<$Res>(_self.personalResumeModelDocuments, (value) {
    return _then(_self.copyWith(personalResumeModelDocuments: value));
  });
}/// Create a copy of PersonalResumeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalResumeModelComplementaryDataCopyWith<$Res> get personalResumeModelComplementaryData {
  
  return $PersonalResumeModelComplementaryDataCopyWith<$Res>(_self.personalResumeModelComplementaryData, (value) {
    return _then(_self.copyWith(personalResumeModelComplementaryData: value));
  });
}/// Create a copy of PersonalResumeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalInformationProfessionalStatusCopyWith<$Res> get personalInformationProfessionalStatus {
  
  return $PersonalInformationProfessionalStatusCopyWith<$Res>(_self.personalInformationProfessionalStatus, (value) {
    return _then(_self.copyWith(personalInformationProfessionalStatus: value));
  });
}
}


/// Adds pattern-matching-related methods to [PersonalResumeModel].
extension PersonalResumeModelPatterns on PersonalResumeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( PersonalResumeModelSuccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case PersonalResumeModelSuccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( PersonalResumeModelSuccess value)  $default,){
final _that = this;
switch (_that) {
case PersonalResumeModelSuccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( PersonalResumeModelSuccess value)?  $default,){
final _that = this;
switch (_that) {
case PersonalResumeModelSuccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  PersonalResumeModelDocuments personalResumeModelDocuments,  PersonalResumeModelComplementaryData personalResumeModelComplementaryData,  PersonalInformationProfessionalStatus personalInformationProfessionalStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case PersonalResumeModelSuccess() when $default != null:
return $default(_that.name,_that.personalResumeModelDocuments,_that.personalResumeModelComplementaryData,_that.personalInformationProfessionalStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  PersonalResumeModelDocuments personalResumeModelDocuments,  PersonalResumeModelComplementaryData personalResumeModelComplementaryData,  PersonalInformationProfessionalStatus personalInformationProfessionalStatus)  $default,) {final _that = this;
switch (_that) {
case PersonalResumeModelSuccess():
return $default(_that.name,_that.personalResumeModelDocuments,_that.personalResumeModelComplementaryData,_that.personalInformationProfessionalStatus);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  PersonalResumeModelDocuments personalResumeModelDocuments,  PersonalResumeModelComplementaryData personalResumeModelComplementaryData,  PersonalInformationProfessionalStatus personalInformationProfessionalStatus)?  $default,) {final _that = this;
switch (_that) {
case PersonalResumeModelSuccess() when $default != null:
return $default(_that.name,_that.personalResumeModelDocuments,_that.personalResumeModelComplementaryData,_that.personalInformationProfessionalStatus);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PersonalResumeModelSuccess implements PersonalResumeModel {
  const PersonalResumeModelSuccess({required this.name, required this.personalResumeModelDocuments, required this.personalResumeModelComplementaryData, required this.personalInformationProfessionalStatus});
  factory PersonalResumeModelSuccess.fromJson(Map<String, dynamic> json) => _$PersonalResumeModelSuccessFromJson(json);

@override final  String name;
@override final  PersonalResumeModelDocuments personalResumeModelDocuments;
@override final  PersonalResumeModelComplementaryData personalResumeModelComplementaryData;
@override final  PersonalInformationProfessionalStatus personalInformationProfessionalStatus;

/// Create a copy of PersonalResumeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalResumeModelSuccessCopyWith<PersonalResumeModelSuccess> get copyWith => _$PersonalResumeModelSuccessCopyWithImpl<PersonalResumeModelSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalResumeModelSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalResumeModelSuccess&&(identical(other.name, name) || other.name == name)&&(identical(other.personalResumeModelDocuments, personalResumeModelDocuments) || other.personalResumeModelDocuments == personalResumeModelDocuments)&&(identical(other.personalResumeModelComplementaryData, personalResumeModelComplementaryData) || other.personalResumeModelComplementaryData == personalResumeModelComplementaryData)&&(identical(other.personalInformationProfessionalStatus, personalInformationProfessionalStatus) || other.personalInformationProfessionalStatus == personalInformationProfessionalStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,personalResumeModelDocuments,personalResumeModelComplementaryData,personalInformationProfessionalStatus);

@override
String toString() {
  return 'PersonalResumeModel(name: $name, personalResumeModelDocuments: $personalResumeModelDocuments, personalResumeModelComplementaryData: $personalResumeModelComplementaryData, personalInformationProfessionalStatus: $personalInformationProfessionalStatus)';
}


}

/// @nodoc
abstract mixin class $PersonalResumeModelSuccessCopyWith<$Res> implements $PersonalResumeModelCopyWith<$Res> {
  factory $PersonalResumeModelSuccessCopyWith(PersonalResumeModelSuccess value, $Res Function(PersonalResumeModelSuccess) _then) = _$PersonalResumeModelSuccessCopyWithImpl;
@override @useResult
$Res call({
 String name, PersonalResumeModelDocuments personalResumeModelDocuments, PersonalResumeModelComplementaryData personalResumeModelComplementaryData, PersonalInformationProfessionalStatus personalInformationProfessionalStatus
});


@override $PersonalResumeModelDocumentsCopyWith<$Res> get personalResumeModelDocuments;@override $PersonalResumeModelComplementaryDataCopyWith<$Res> get personalResumeModelComplementaryData;@override $PersonalInformationProfessionalStatusCopyWith<$Res> get personalInformationProfessionalStatus;

}
/// @nodoc
class _$PersonalResumeModelSuccessCopyWithImpl<$Res>
    implements $PersonalResumeModelSuccessCopyWith<$Res> {
  _$PersonalResumeModelSuccessCopyWithImpl(this._self, this._then);

  final PersonalResumeModelSuccess _self;
  final $Res Function(PersonalResumeModelSuccess) _then;

/// Create a copy of PersonalResumeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? personalResumeModelDocuments = null,Object? personalResumeModelComplementaryData = null,Object? personalInformationProfessionalStatus = null,}) {
  return _then(PersonalResumeModelSuccess(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,personalResumeModelDocuments: null == personalResumeModelDocuments ? _self.personalResumeModelDocuments : personalResumeModelDocuments // ignore: cast_nullable_to_non_nullable
as PersonalResumeModelDocuments,personalResumeModelComplementaryData: null == personalResumeModelComplementaryData ? _self.personalResumeModelComplementaryData : personalResumeModelComplementaryData // ignore: cast_nullable_to_non_nullable
as PersonalResumeModelComplementaryData,personalInformationProfessionalStatus: null == personalInformationProfessionalStatus ? _self.personalInformationProfessionalStatus : personalInformationProfessionalStatus // ignore: cast_nullable_to_non_nullable
as PersonalInformationProfessionalStatus,
  ));
}

/// Create a copy of PersonalResumeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalResumeModelDocumentsCopyWith<$Res> get personalResumeModelDocuments {
  
  return $PersonalResumeModelDocumentsCopyWith<$Res>(_self.personalResumeModelDocuments, (value) {
    return _then(_self.copyWith(personalResumeModelDocuments: value));
  });
}/// Create a copy of PersonalResumeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalResumeModelComplementaryDataCopyWith<$Res> get personalResumeModelComplementaryData {
  
  return $PersonalResumeModelComplementaryDataCopyWith<$Res>(_self.personalResumeModelComplementaryData, (value) {
    return _then(_self.copyWith(personalResumeModelComplementaryData: value));
  });
}/// Create a copy of PersonalResumeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalInformationProfessionalStatusCopyWith<$Res> get personalInformationProfessionalStatus {
  
  return $PersonalInformationProfessionalStatusCopyWith<$Res>(_self.personalInformationProfessionalStatus, (value) {
    return _then(_self.copyWith(personalInformationProfessionalStatus: value));
  });
}
}

PersonalResumeModelDocuments _$PersonalResumeModelDocumentsFromJson(
  Map<String, dynamic> json
) {
    return PersonalResumeModelDocumentsSuccess.fromJson(
      json
    );
}

/// @nodoc
mixin _$PersonalResumeModelDocuments {

 String? get rg; String? get cpf;
/// Create a copy of PersonalResumeModelDocuments
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalResumeModelDocumentsCopyWith<PersonalResumeModelDocuments> get copyWith => _$PersonalResumeModelDocumentsCopyWithImpl<PersonalResumeModelDocuments>(this as PersonalResumeModelDocuments, _$identity);

  /// Serializes this PersonalResumeModelDocuments to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalResumeModelDocuments&&(identical(other.rg, rg) || other.rg == rg)&&(identical(other.cpf, cpf) || other.cpf == cpf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rg,cpf);

@override
String toString() {
  return 'PersonalResumeModelDocuments(rg: $rg, cpf: $cpf)';
}


}

/// @nodoc
abstract mixin class $PersonalResumeModelDocumentsCopyWith<$Res>  {
  factory $PersonalResumeModelDocumentsCopyWith(PersonalResumeModelDocuments value, $Res Function(PersonalResumeModelDocuments) _then) = _$PersonalResumeModelDocumentsCopyWithImpl;
@useResult
$Res call({
 String? rg, String? cpf
});




}
/// @nodoc
class _$PersonalResumeModelDocumentsCopyWithImpl<$Res>
    implements $PersonalResumeModelDocumentsCopyWith<$Res> {
  _$PersonalResumeModelDocumentsCopyWithImpl(this._self, this._then);

  final PersonalResumeModelDocuments _self;
  final $Res Function(PersonalResumeModelDocuments) _then;

/// Create a copy of PersonalResumeModelDocuments
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rg = freezed,Object? cpf = freezed,}) {
  return _then(_self.copyWith(
rg: freezed == rg ? _self.rg : rg // ignore: cast_nullable_to_non_nullable
as String?,cpf: freezed == cpf ? _self.cpf : cpf // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonalResumeModelDocuments].
extension PersonalResumeModelDocumentsPatterns on PersonalResumeModelDocuments {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( PersonalResumeModelDocumentsSuccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case PersonalResumeModelDocumentsSuccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( PersonalResumeModelDocumentsSuccess value)  $default,){
final _that = this;
switch (_that) {
case PersonalResumeModelDocumentsSuccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( PersonalResumeModelDocumentsSuccess value)?  $default,){
final _that = this;
switch (_that) {
case PersonalResumeModelDocumentsSuccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? rg,  String? cpf)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case PersonalResumeModelDocumentsSuccess() when $default != null:
return $default(_that.rg,_that.cpf);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? rg,  String? cpf)  $default,) {final _that = this;
switch (_that) {
case PersonalResumeModelDocumentsSuccess():
return $default(_that.rg,_that.cpf);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? rg,  String? cpf)?  $default,) {final _that = this;
switch (_that) {
case PersonalResumeModelDocumentsSuccess() when $default != null:
return $default(_that.rg,_that.cpf);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PersonalResumeModelDocumentsSuccess implements PersonalResumeModelDocuments {
  const PersonalResumeModelDocumentsSuccess({required this.rg, required this.cpf});
  factory PersonalResumeModelDocumentsSuccess.fromJson(Map<String, dynamic> json) => _$PersonalResumeModelDocumentsSuccessFromJson(json);

@override final  String? rg;
@override final  String? cpf;

/// Create a copy of PersonalResumeModelDocuments
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalResumeModelDocumentsSuccessCopyWith<PersonalResumeModelDocumentsSuccess> get copyWith => _$PersonalResumeModelDocumentsSuccessCopyWithImpl<PersonalResumeModelDocumentsSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalResumeModelDocumentsSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalResumeModelDocumentsSuccess&&(identical(other.rg, rg) || other.rg == rg)&&(identical(other.cpf, cpf) || other.cpf == cpf));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rg,cpf);

@override
String toString() {
  return 'PersonalResumeModelDocuments(rg: $rg, cpf: $cpf)';
}


}

/// @nodoc
abstract mixin class $PersonalResumeModelDocumentsSuccessCopyWith<$Res> implements $PersonalResumeModelDocumentsCopyWith<$Res> {
  factory $PersonalResumeModelDocumentsSuccessCopyWith(PersonalResumeModelDocumentsSuccess value, $Res Function(PersonalResumeModelDocumentsSuccess) _then) = _$PersonalResumeModelDocumentsSuccessCopyWithImpl;
@override @useResult
$Res call({
 String? rg, String? cpf
});




}
/// @nodoc
class _$PersonalResumeModelDocumentsSuccessCopyWithImpl<$Res>
    implements $PersonalResumeModelDocumentsSuccessCopyWith<$Res> {
  _$PersonalResumeModelDocumentsSuccessCopyWithImpl(this._self, this._then);

  final PersonalResumeModelDocumentsSuccess _self;
  final $Res Function(PersonalResumeModelDocumentsSuccess) _then;

/// Create a copy of PersonalResumeModelDocuments
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rg = freezed,Object? cpf = freezed,}) {
  return _then(PersonalResumeModelDocumentsSuccess(
rg: freezed == rg ? _self.rg : rg // ignore: cast_nullable_to_non_nullable
as String?,cpf: freezed == cpf ? _self.cpf : cpf // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

PersonalResumeModelComplementaryData _$PersonalResumeModelComplementaryDataFromJson(
  Map<String, dynamic> json
) {
    return PersonalResumeModelComplementaryDataSuccess.fromJson(
      json
    );
}

/// @nodoc
mixin _$PersonalResumeModelComplementaryData {

 String? get birthOfDate; MaritalStatus? get maritalStatus; String? get montherName; MarriedStatusType? get marriedStatus; PersonalResumeModelAddress? get address;
/// Create a copy of PersonalResumeModelComplementaryData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalResumeModelComplementaryDataCopyWith<PersonalResumeModelComplementaryData> get copyWith => _$PersonalResumeModelComplementaryDataCopyWithImpl<PersonalResumeModelComplementaryData>(this as PersonalResumeModelComplementaryData, _$identity);

  /// Serializes this PersonalResumeModelComplementaryData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalResumeModelComplementaryData&&(identical(other.birthOfDate, birthOfDate) || other.birthOfDate == birthOfDate)&&(identical(other.maritalStatus, maritalStatus) || other.maritalStatus == maritalStatus)&&(identical(other.montherName, montherName) || other.montherName == montherName)&&(identical(other.marriedStatus, marriedStatus) || other.marriedStatus == marriedStatus)&&(identical(other.address, address) || other.address == address));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,birthOfDate,maritalStatus,montherName,marriedStatus,address);

@override
String toString() {
  return 'PersonalResumeModelComplementaryData(birthOfDate: $birthOfDate, maritalStatus: $maritalStatus, montherName: $montherName, marriedStatus: $marriedStatus, address: $address)';
}


}

/// @nodoc
abstract mixin class $PersonalResumeModelComplementaryDataCopyWith<$Res>  {
  factory $PersonalResumeModelComplementaryDataCopyWith(PersonalResumeModelComplementaryData value, $Res Function(PersonalResumeModelComplementaryData) _then) = _$PersonalResumeModelComplementaryDataCopyWithImpl;
@useResult
$Res call({
 String? birthOfDate, MaritalStatus? maritalStatus, String? montherName, MarriedStatusType? marriedStatus, PersonalResumeModelAddress? address
});


$PersonalResumeModelAddressCopyWith<$Res>? get address;

}
/// @nodoc
class _$PersonalResumeModelComplementaryDataCopyWithImpl<$Res>
    implements $PersonalResumeModelComplementaryDataCopyWith<$Res> {
  _$PersonalResumeModelComplementaryDataCopyWithImpl(this._self, this._then);

  final PersonalResumeModelComplementaryData _self;
  final $Res Function(PersonalResumeModelComplementaryData) _then;

/// Create a copy of PersonalResumeModelComplementaryData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? birthOfDate = freezed,Object? maritalStatus = freezed,Object? montherName = freezed,Object? marriedStatus = freezed,Object? address = freezed,}) {
  return _then(_self.copyWith(
birthOfDate: freezed == birthOfDate ? _self.birthOfDate : birthOfDate // ignore: cast_nullable_to_non_nullable
as String?,maritalStatus: freezed == maritalStatus ? _self.maritalStatus : maritalStatus // ignore: cast_nullable_to_non_nullable
as MaritalStatus?,montherName: freezed == montherName ? _self.montherName : montherName // ignore: cast_nullable_to_non_nullable
as String?,marriedStatus: freezed == marriedStatus ? _self.marriedStatus : marriedStatus // ignore: cast_nullable_to_non_nullable
as MarriedStatusType?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as PersonalResumeModelAddress?,
  ));
}
/// Create a copy of PersonalResumeModelComplementaryData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalResumeModelAddressCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $PersonalResumeModelAddressCopyWith<$Res>(_self.address!, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}


/// Adds pattern-matching-related methods to [PersonalResumeModelComplementaryData].
extension PersonalResumeModelComplementaryDataPatterns on PersonalResumeModelComplementaryData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( PersonalResumeModelComplementaryDataSuccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case PersonalResumeModelComplementaryDataSuccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( PersonalResumeModelComplementaryDataSuccess value)  $default,){
final _that = this;
switch (_that) {
case PersonalResumeModelComplementaryDataSuccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( PersonalResumeModelComplementaryDataSuccess value)?  $default,){
final _that = this;
switch (_that) {
case PersonalResumeModelComplementaryDataSuccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? birthOfDate,  MaritalStatus? maritalStatus,  String? montherName,  MarriedStatusType? marriedStatus,  PersonalResumeModelAddress? address)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case PersonalResumeModelComplementaryDataSuccess() when $default != null:
return $default(_that.birthOfDate,_that.maritalStatus,_that.montherName,_that.marriedStatus,_that.address);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? birthOfDate,  MaritalStatus? maritalStatus,  String? montherName,  MarriedStatusType? marriedStatus,  PersonalResumeModelAddress? address)  $default,) {final _that = this;
switch (_that) {
case PersonalResumeModelComplementaryDataSuccess():
return $default(_that.birthOfDate,_that.maritalStatus,_that.montherName,_that.marriedStatus,_that.address);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? birthOfDate,  MaritalStatus? maritalStatus,  String? montherName,  MarriedStatusType? marriedStatus,  PersonalResumeModelAddress? address)?  $default,) {final _that = this;
switch (_that) {
case PersonalResumeModelComplementaryDataSuccess() when $default != null:
return $default(_that.birthOfDate,_that.maritalStatus,_that.montherName,_that.marriedStatus,_that.address);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PersonalResumeModelComplementaryDataSuccess implements PersonalResumeModelComplementaryData {
  const PersonalResumeModelComplementaryDataSuccess({required this.birthOfDate, required this.maritalStatus, required this.montherName, this.marriedStatus, required this.address});
  factory PersonalResumeModelComplementaryDataSuccess.fromJson(Map<String, dynamic> json) => _$PersonalResumeModelComplementaryDataSuccessFromJson(json);

@override final  String? birthOfDate;
@override final  MaritalStatus? maritalStatus;
@override final  String? montherName;
@override final  MarriedStatusType? marriedStatus;
@override final  PersonalResumeModelAddress? address;

/// Create a copy of PersonalResumeModelComplementaryData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalResumeModelComplementaryDataSuccessCopyWith<PersonalResumeModelComplementaryDataSuccess> get copyWith => _$PersonalResumeModelComplementaryDataSuccessCopyWithImpl<PersonalResumeModelComplementaryDataSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalResumeModelComplementaryDataSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalResumeModelComplementaryDataSuccess&&(identical(other.birthOfDate, birthOfDate) || other.birthOfDate == birthOfDate)&&(identical(other.maritalStatus, maritalStatus) || other.maritalStatus == maritalStatus)&&(identical(other.montherName, montherName) || other.montherName == montherName)&&(identical(other.marriedStatus, marriedStatus) || other.marriedStatus == marriedStatus)&&(identical(other.address, address) || other.address == address));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,birthOfDate,maritalStatus,montherName,marriedStatus,address);

@override
String toString() {
  return 'PersonalResumeModelComplementaryData(birthOfDate: $birthOfDate, maritalStatus: $maritalStatus, montherName: $montherName, marriedStatus: $marriedStatus, address: $address)';
}


}

/// @nodoc
abstract mixin class $PersonalResumeModelComplementaryDataSuccessCopyWith<$Res> implements $PersonalResumeModelComplementaryDataCopyWith<$Res> {
  factory $PersonalResumeModelComplementaryDataSuccessCopyWith(PersonalResumeModelComplementaryDataSuccess value, $Res Function(PersonalResumeModelComplementaryDataSuccess) _then) = _$PersonalResumeModelComplementaryDataSuccessCopyWithImpl;
@override @useResult
$Res call({
 String? birthOfDate, MaritalStatus? maritalStatus, String? montherName, MarriedStatusType? marriedStatus, PersonalResumeModelAddress? address
});


@override $PersonalResumeModelAddressCopyWith<$Res>? get address;

}
/// @nodoc
class _$PersonalResumeModelComplementaryDataSuccessCopyWithImpl<$Res>
    implements $PersonalResumeModelComplementaryDataSuccessCopyWith<$Res> {
  _$PersonalResumeModelComplementaryDataSuccessCopyWithImpl(this._self, this._then);

  final PersonalResumeModelComplementaryDataSuccess _self;
  final $Res Function(PersonalResumeModelComplementaryDataSuccess) _then;

/// Create a copy of PersonalResumeModelComplementaryData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? birthOfDate = freezed,Object? maritalStatus = freezed,Object? montherName = freezed,Object? marriedStatus = freezed,Object? address = freezed,}) {
  return _then(PersonalResumeModelComplementaryDataSuccess(
birthOfDate: freezed == birthOfDate ? _self.birthOfDate : birthOfDate // ignore: cast_nullable_to_non_nullable
as String?,maritalStatus: freezed == maritalStatus ? _self.maritalStatus : maritalStatus // ignore: cast_nullable_to_non_nullable
as MaritalStatus?,montherName: freezed == montherName ? _self.montherName : montherName // ignore: cast_nullable_to_non_nullable
as String?,marriedStatus: freezed == marriedStatus ? _self.marriedStatus : marriedStatus // ignore: cast_nullable_to_non_nullable
as MarriedStatusType?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as PersonalResumeModelAddress?,
  ));
}

/// Create a copy of PersonalResumeModelComplementaryData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PersonalResumeModelAddressCopyWith<$Res>? get address {
    if (_self.address == null) {
    return null;
  }

  return $PersonalResumeModelAddressCopyWith<$Res>(_self.address!, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}

PersonalResumeModelAddress _$PersonalResumeModelAddressFromJson(
  Map<String, dynamic> json
) {
    return PersonalResumeModelAddressSuccess.fromJson(
      json
    );
}

/// @nodoc
mixin _$PersonalResumeModelAddress {

 String? get city; String? get state;
/// Create a copy of PersonalResumeModelAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalResumeModelAddressCopyWith<PersonalResumeModelAddress> get copyWith => _$PersonalResumeModelAddressCopyWithImpl<PersonalResumeModelAddress>(this as PersonalResumeModelAddress, _$identity);

  /// Serializes this PersonalResumeModelAddress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalResumeModelAddress&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,state);

@override
String toString() {
  return 'PersonalResumeModelAddress(city: $city, state: $state)';
}


}

/// @nodoc
abstract mixin class $PersonalResumeModelAddressCopyWith<$Res>  {
  factory $PersonalResumeModelAddressCopyWith(PersonalResumeModelAddress value, $Res Function(PersonalResumeModelAddress) _then) = _$PersonalResumeModelAddressCopyWithImpl;
@useResult
$Res call({
 String? city, String? state
});




}
/// @nodoc
class _$PersonalResumeModelAddressCopyWithImpl<$Res>
    implements $PersonalResumeModelAddressCopyWith<$Res> {
  _$PersonalResumeModelAddressCopyWithImpl(this._self, this._then);

  final PersonalResumeModelAddress _self;
  final $Res Function(PersonalResumeModelAddress) _then;

/// Create a copy of PersonalResumeModelAddress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? city = freezed,Object? state = freezed,}) {
  return _then(_self.copyWith(
city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonalResumeModelAddress].
extension PersonalResumeModelAddressPatterns on PersonalResumeModelAddress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( PersonalResumeModelAddressSuccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case PersonalResumeModelAddressSuccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( PersonalResumeModelAddressSuccess value)  $default,){
final _that = this;
switch (_that) {
case PersonalResumeModelAddressSuccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( PersonalResumeModelAddressSuccess value)?  $default,){
final _that = this;
switch (_that) {
case PersonalResumeModelAddressSuccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? city,  String? state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case PersonalResumeModelAddressSuccess() when $default != null:
return $default(_that.city,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? city,  String? state)  $default,) {final _that = this;
switch (_that) {
case PersonalResumeModelAddressSuccess():
return $default(_that.city,_that.state);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? city,  String? state)?  $default,) {final _that = this;
switch (_that) {
case PersonalResumeModelAddressSuccess() when $default != null:
return $default(_that.city,_that.state);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PersonalResumeModelAddressSuccess implements PersonalResumeModelAddress {
  const PersonalResumeModelAddressSuccess({required this.city, required this.state});
  factory PersonalResumeModelAddressSuccess.fromJson(Map<String, dynamic> json) => _$PersonalResumeModelAddressSuccessFromJson(json);

@override final  String? city;
@override final  String? state;

/// Create a copy of PersonalResumeModelAddress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalResumeModelAddressSuccessCopyWith<PersonalResumeModelAddressSuccess> get copyWith => _$PersonalResumeModelAddressSuccessCopyWithImpl<PersonalResumeModelAddressSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalResumeModelAddressSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalResumeModelAddressSuccess&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,state);

@override
String toString() {
  return 'PersonalResumeModelAddress(city: $city, state: $state)';
}


}

/// @nodoc
abstract mixin class $PersonalResumeModelAddressSuccessCopyWith<$Res> implements $PersonalResumeModelAddressCopyWith<$Res> {
  factory $PersonalResumeModelAddressSuccessCopyWith(PersonalResumeModelAddressSuccess value, $Res Function(PersonalResumeModelAddressSuccess) _then) = _$PersonalResumeModelAddressSuccessCopyWithImpl;
@override @useResult
$Res call({
 String? city, String? state
});




}
/// @nodoc
class _$PersonalResumeModelAddressSuccessCopyWithImpl<$Res>
    implements $PersonalResumeModelAddressSuccessCopyWith<$Res> {
  _$PersonalResumeModelAddressSuccessCopyWithImpl(this._self, this._then);

  final PersonalResumeModelAddressSuccess _self;
  final $Res Function(PersonalResumeModelAddressSuccess) _then;

/// Create a copy of PersonalResumeModelAddress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? city = freezed,Object? state = freezed,}) {
  return _then(PersonalResumeModelAddressSuccess(
city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

PersonalInformationProfessionalStatus _$PersonalInformationProfessionalStatusFromJson(
  Map<String, dynamic> json
) {
    return PersonalInformationProfessionalStatusSuccess.fromJson(
      json
    );
}

/// @nodoc
mixin _$PersonalInformationProfessionalStatus {

 bool get isPublicServant; bool get hasMEI; bool get isPartner;
/// Create a copy of PersonalInformationProfessionalStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalInformationProfessionalStatusCopyWith<PersonalInformationProfessionalStatus> get copyWith => _$PersonalInformationProfessionalStatusCopyWithImpl<PersonalInformationProfessionalStatus>(this as PersonalInformationProfessionalStatus, _$identity);

  /// Serializes this PersonalInformationProfessionalStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalInformationProfessionalStatus&&(identical(other.isPublicServant, isPublicServant) || other.isPublicServant == isPublicServant)&&(identical(other.hasMEI, hasMEI) || other.hasMEI == hasMEI)&&(identical(other.isPartner, isPartner) || other.isPartner == isPartner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isPublicServant,hasMEI,isPartner);

@override
String toString() {
  return 'PersonalInformationProfessionalStatus(isPublicServant: $isPublicServant, hasMEI: $hasMEI, isPartner: $isPartner)';
}


}

/// @nodoc
abstract mixin class $PersonalInformationProfessionalStatusCopyWith<$Res>  {
  factory $PersonalInformationProfessionalStatusCopyWith(PersonalInformationProfessionalStatus value, $Res Function(PersonalInformationProfessionalStatus) _then) = _$PersonalInformationProfessionalStatusCopyWithImpl;
@useResult
$Res call({
 bool isPublicServant, bool hasMEI, bool isPartner
});




}
/// @nodoc
class _$PersonalInformationProfessionalStatusCopyWithImpl<$Res>
    implements $PersonalInformationProfessionalStatusCopyWith<$Res> {
  _$PersonalInformationProfessionalStatusCopyWithImpl(this._self, this._then);

  final PersonalInformationProfessionalStatus _self;
  final $Res Function(PersonalInformationProfessionalStatus) _then;

/// Create a copy of PersonalInformationProfessionalStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isPublicServant = null,Object? hasMEI = null,Object? isPartner = null,}) {
  return _then(_self.copyWith(
isPublicServant: null == isPublicServant ? _self.isPublicServant : isPublicServant // ignore: cast_nullable_to_non_nullable
as bool,hasMEI: null == hasMEI ? _self.hasMEI : hasMEI // ignore: cast_nullable_to_non_nullable
as bool,isPartner: null == isPartner ? _self.isPartner : isPartner // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PersonalInformationProfessionalStatus].
extension PersonalInformationProfessionalStatusPatterns on PersonalInformationProfessionalStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( PersonalInformationProfessionalStatusSuccess value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case PersonalInformationProfessionalStatusSuccess() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( PersonalInformationProfessionalStatusSuccess value)  $default,){
final _that = this;
switch (_that) {
case PersonalInformationProfessionalStatusSuccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( PersonalInformationProfessionalStatusSuccess value)?  $default,){
final _that = this;
switch (_that) {
case PersonalInformationProfessionalStatusSuccess() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isPublicServant,  bool hasMEI,  bool isPartner)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case PersonalInformationProfessionalStatusSuccess() when $default != null:
return $default(_that.isPublicServant,_that.hasMEI,_that.isPartner);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isPublicServant,  bool hasMEI,  bool isPartner)  $default,) {final _that = this;
switch (_that) {
case PersonalInformationProfessionalStatusSuccess():
return $default(_that.isPublicServant,_that.hasMEI,_that.isPartner);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isPublicServant,  bool hasMEI,  bool isPartner)?  $default,) {final _that = this;
switch (_that) {
case PersonalInformationProfessionalStatusSuccess() when $default != null:
return $default(_that.isPublicServant,_that.hasMEI,_that.isPartner);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class PersonalInformationProfessionalStatusSuccess implements PersonalInformationProfessionalStatus {
  const PersonalInformationProfessionalStatusSuccess({required this.isPublicServant, required this.hasMEI, required this.isPartner});
  factory PersonalInformationProfessionalStatusSuccess.fromJson(Map<String, dynamic> json) => _$PersonalInformationProfessionalStatusSuccessFromJson(json);

@override final  bool isPublicServant;
@override final  bool hasMEI;
@override final  bool isPartner;

/// Create a copy of PersonalInformationProfessionalStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PersonalInformationProfessionalStatusSuccessCopyWith<PersonalInformationProfessionalStatusSuccess> get copyWith => _$PersonalInformationProfessionalStatusSuccessCopyWithImpl<PersonalInformationProfessionalStatusSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PersonalInformationProfessionalStatusSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PersonalInformationProfessionalStatusSuccess&&(identical(other.isPublicServant, isPublicServant) || other.isPublicServant == isPublicServant)&&(identical(other.hasMEI, hasMEI) || other.hasMEI == hasMEI)&&(identical(other.isPartner, isPartner) || other.isPartner == isPartner));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isPublicServant,hasMEI,isPartner);

@override
String toString() {
  return 'PersonalInformationProfessionalStatus(isPublicServant: $isPublicServant, hasMEI: $hasMEI, isPartner: $isPartner)';
}


}

/// @nodoc
abstract mixin class $PersonalInformationProfessionalStatusSuccessCopyWith<$Res> implements $PersonalInformationProfessionalStatusCopyWith<$Res> {
  factory $PersonalInformationProfessionalStatusSuccessCopyWith(PersonalInformationProfessionalStatusSuccess value, $Res Function(PersonalInformationProfessionalStatusSuccess) _then) = _$PersonalInformationProfessionalStatusSuccessCopyWithImpl;
@override @useResult
$Res call({
 bool isPublicServant, bool hasMEI, bool isPartner
});




}
/// @nodoc
class _$PersonalInformationProfessionalStatusSuccessCopyWithImpl<$Res>
    implements $PersonalInformationProfessionalStatusSuccessCopyWith<$Res> {
  _$PersonalInformationProfessionalStatusSuccessCopyWithImpl(this._self, this._then);

  final PersonalInformationProfessionalStatusSuccess _self;
  final $Res Function(PersonalInformationProfessionalStatusSuccess) _then;

/// Create a copy of PersonalInformationProfessionalStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isPublicServant = null,Object? hasMEI = null,Object? isPartner = null,}) {
  return _then(PersonalInformationProfessionalStatusSuccess(
isPublicServant: null == isPublicServant ? _self.isPublicServant : isPublicServant // ignore: cast_nullable_to_non_nullable
as bool,hasMEI: null == hasMEI ? _self.hasMEI : hasMEI // ignore: cast_nullable_to_non_nullable
as bool,isPartner: null == isPartner ? _self.isPartner : isPartner // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
