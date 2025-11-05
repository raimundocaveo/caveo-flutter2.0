// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'required_version_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RequiredVersionResponse {

 String get versionNumber; bool get isRequired;
/// Create a copy of RequiredVersionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequiredVersionResponseCopyWith<RequiredVersionResponse> get copyWith => _$RequiredVersionResponseCopyWithImpl<RequiredVersionResponse>(this as RequiredVersionResponse, _$identity);

  /// Serializes this RequiredVersionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequiredVersionResponse&&(identical(other.versionNumber, versionNumber) || other.versionNumber == versionNumber)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,versionNumber,isRequired);

@override
String toString() {
  return 'RequiredVersionResponse(versionNumber: $versionNumber, isRequired: $isRequired)';
}


}

/// @nodoc
abstract mixin class $RequiredVersionResponseCopyWith<$Res>  {
  factory $RequiredVersionResponseCopyWith(RequiredVersionResponse value, $Res Function(RequiredVersionResponse) _then) = _$RequiredVersionResponseCopyWithImpl;
@useResult
$Res call({
 String versionNumber, bool isRequired
});




}
/// @nodoc
class _$RequiredVersionResponseCopyWithImpl<$Res>
    implements $RequiredVersionResponseCopyWith<$Res> {
  _$RequiredVersionResponseCopyWithImpl(this._self, this._then);

  final RequiredVersionResponse _self;
  final $Res Function(RequiredVersionResponse) _then;

/// Create a copy of RequiredVersionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? versionNumber = null,Object? isRequired = null,}) {
  return _then(_self.copyWith(
versionNumber: null == versionNumber ? _self.versionNumber : versionNumber // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RequiredVersionResponse].
extension RequiredVersionResponsePatterns on RequiredVersionResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RequiredVersionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RequiredVersionResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RequiredVersionResponse value)  $default,){
final _that = this;
switch (_that) {
case _RequiredVersionResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RequiredVersionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _RequiredVersionResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String versionNumber,  bool isRequired)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RequiredVersionResponse() when $default != null:
return $default(_that.versionNumber,_that.isRequired);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String versionNumber,  bool isRequired)  $default,) {final _that = this;
switch (_that) {
case _RequiredVersionResponse():
return $default(_that.versionNumber,_that.isRequired);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String versionNumber,  bool isRequired)?  $default,) {final _that = this;
switch (_that) {
case _RequiredVersionResponse() when $default != null:
return $default(_that.versionNumber,_that.isRequired);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RequiredVersionResponse implements RequiredVersionResponse {
  const _RequiredVersionResponse({required this.versionNumber, required this.isRequired});
  factory _RequiredVersionResponse.fromJson(Map<String, dynamic> json) => _$RequiredVersionResponseFromJson(json);

@override final  String versionNumber;
@override final  bool isRequired;

/// Create a copy of RequiredVersionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequiredVersionResponseCopyWith<_RequiredVersionResponse> get copyWith => __$RequiredVersionResponseCopyWithImpl<_RequiredVersionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RequiredVersionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequiredVersionResponse&&(identical(other.versionNumber, versionNumber) || other.versionNumber == versionNumber)&&(identical(other.isRequired, isRequired) || other.isRequired == isRequired));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,versionNumber,isRequired);

@override
String toString() {
  return 'RequiredVersionResponse(versionNumber: $versionNumber, isRequired: $isRequired)';
}


}

/// @nodoc
abstract mixin class _$RequiredVersionResponseCopyWith<$Res> implements $RequiredVersionResponseCopyWith<$Res> {
  factory _$RequiredVersionResponseCopyWith(_RequiredVersionResponse value, $Res Function(_RequiredVersionResponse) _then) = __$RequiredVersionResponseCopyWithImpl;
@override @useResult
$Res call({
 String versionNumber, bool isRequired
});




}
/// @nodoc
class __$RequiredVersionResponseCopyWithImpl<$Res>
    implements _$RequiredVersionResponseCopyWith<$Res> {
  __$RequiredVersionResponseCopyWithImpl(this._self, this._then);

  final _RequiredVersionResponse _self;
  final $Res Function(_RequiredVersionResponse) _then;

/// Create a copy of RequiredVersionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? versionNumber = null,Object? isRequired = null,}) {
  return _then(_RequiredVersionResponse(
versionNumber: null == versionNumber ? _self.versionNumber : versionNumber // ignore: cast_nullable_to_non_nullable
as String,isRequired: null == isRequired ? _self.isRequired : isRequired // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
