// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_opening_cities_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetOpeningCitiesResponse {

 List<OpeningCity> get cities;
/// Create a copy of GetOpeningCitiesResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetOpeningCitiesResponseCopyWith<GetOpeningCitiesResponse> get copyWith => _$GetOpeningCitiesResponseCopyWithImpl<GetOpeningCitiesResponse>(this as GetOpeningCitiesResponse, _$identity);

  /// Serializes this GetOpeningCitiesResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetOpeningCitiesResponse&&const DeepCollectionEquality().equals(other.cities, cities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(cities));

@override
String toString() {
  return 'GetOpeningCitiesResponse(cities: $cities)';
}


}

/// @nodoc
abstract mixin class $GetOpeningCitiesResponseCopyWith<$Res>  {
  factory $GetOpeningCitiesResponseCopyWith(GetOpeningCitiesResponse value, $Res Function(GetOpeningCitiesResponse) _then) = _$GetOpeningCitiesResponseCopyWithImpl;
@useResult
$Res call({
 List<OpeningCity> cities
});




}
/// @nodoc
class _$GetOpeningCitiesResponseCopyWithImpl<$Res>
    implements $GetOpeningCitiesResponseCopyWith<$Res> {
  _$GetOpeningCitiesResponseCopyWithImpl(this._self, this._then);

  final GetOpeningCitiesResponse _self;
  final $Res Function(GetOpeningCitiesResponse) _then;

/// Create a copy of GetOpeningCitiesResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cities = null,}) {
  return _then(_self.copyWith(
cities: null == cities ? _self.cities : cities // ignore: cast_nullable_to_non_nullable
as List<OpeningCity>,
  ));
}

}


/// Adds pattern-matching-related methods to [GetOpeningCitiesResponse].
extension GetOpeningCitiesResponsePatterns on GetOpeningCitiesResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _GetOpeningCitiesResponse value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetOpeningCitiesResponse() when success != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _GetOpeningCitiesResponse value)  success,}){
final _that = this;
switch (_that) {
case _GetOpeningCitiesResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _GetOpeningCitiesResponse value)?  success,}){
final _that = this;
switch (_that) {
case _GetOpeningCitiesResponse() when success != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<OpeningCity> cities)?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetOpeningCitiesResponse() when success != null:
return success(_that.cities);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<OpeningCity> cities)  success,}) {final _that = this;
switch (_that) {
case _GetOpeningCitiesResponse():
return success(_that.cities);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<OpeningCity> cities)?  success,}) {final _that = this;
switch (_that) {
case _GetOpeningCitiesResponse() when success != null:
return success(_that.cities);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GetOpeningCitiesResponse implements GetOpeningCitiesResponse {
  const _GetOpeningCitiesResponse({required final  List<OpeningCity> cities}): _cities = cities;
  factory _GetOpeningCitiesResponse.fromJson(Map<String, dynamic> json) => _$GetOpeningCitiesResponseFromJson(json);

 final  List<OpeningCity> _cities;
@override List<OpeningCity> get cities {
  if (_cities is EqualUnmodifiableListView) return _cities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cities);
}


/// Create a copy of GetOpeningCitiesResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetOpeningCitiesResponseCopyWith<_GetOpeningCitiesResponse> get copyWith => __$GetOpeningCitiesResponseCopyWithImpl<_GetOpeningCitiesResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetOpeningCitiesResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetOpeningCitiesResponse&&const DeepCollectionEquality().equals(other._cities, _cities));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_cities));

@override
String toString() {
  return 'GetOpeningCitiesResponse.success(cities: $cities)';
}


}

/// @nodoc
abstract mixin class _$GetOpeningCitiesResponseCopyWith<$Res> implements $GetOpeningCitiesResponseCopyWith<$Res> {
  factory _$GetOpeningCitiesResponseCopyWith(_GetOpeningCitiesResponse value, $Res Function(_GetOpeningCitiesResponse) _then) = __$GetOpeningCitiesResponseCopyWithImpl;
@override @useResult
$Res call({
 List<OpeningCity> cities
});




}
/// @nodoc
class __$GetOpeningCitiesResponseCopyWithImpl<$Res>
    implements _$GetOpeningCitiesResponseCopyWith<$Res> {
  __$GetOpeningCitiesResponseCopyWithImpl(this._self, this._then);

  final _GetOpeningCitiesResponse _self;
  final $Res Function(_GetOpeningCitiesResponse) _then;

/// Create a copy of GetOpeningCitiesResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cities = null,}) {
  return _then(_GetOpeningCitiesResponse(
cities: null == cities ? _self._cities : cities // ignore: cast_nullable_to_non_nullable
as List<OpeningCity>,
  ));
}


}


/// @nodoc
mixin _$OpeningCity {

 int get id; String get name; bool get isSupported; OpeningState get state; PropertyType? get addressType;
/// Create a copy of OpeningCity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpeningCityCopyWith<OpeningCity> get copyWith => _$OpeningCityCopyWithImpl<OpeningCity>(this as OpeningCity, _$identity);

  /// Serializes this OpeningCity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpeningCity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.isSupported, isSupported) || other.isSupported == isSupported)&&(identical(other.state, state) || other.state == state)&&(identical(other.addressType, addressType) || other.addressType == addressType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,isSupported,state,addressType);

@override
String toString() {
  return 'OpeningCity(id: $id, name: $name, isSupported: $isSupported, state: $state, addressType: $addressType)';
}


}

/// @nodoc
abstract mixin class $OpeningCityCopyWith<$Res>  {
  factory $OpeningCityCopyWith(OpeningCity value, $Res Function(OpeningCity) _then) = _$OpeningCityCopyWithImpl;
@useResult
$Res call({
 int id, String name, bool isSupported, OpeningState state, PropertyType? addressType
});


$OpeningStateCopyWith<$Res> get state;

}
/// @nodoc
class _$OpeningCityCopyWithImpl<$Res>
    implements $OpeningCityCopyWith<$Res> {
  _$OpeningCityCopyWithImpl(this._self, this._then);

  final OpeningCity _self;
  final $Res Function(OpeningCity) _then;

/// Create a copy of OpeningCity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? isSupported = null,Object? state = null,Object? addressType = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isSupported: null == isSupported ? _self.isSupported : isSupported // ignore: cast_nullable_to_non_nullable
as bool,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as OpeningState,addressType: freezed == addressType ? _self.addressType : addressType // ignore: cast_nullable_to_non_nullable
as PropertyType?,
  ));
}
/// Create a copy of OpeningCity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpeningStateCopyWith<$Res> get state {
  
  return $OpeningStateCopyWith<$Res>(_self.state, (value) {
    return _then(_self.copyWith(state: value));
  });
}
}


/// Adds pattern-matching-related methods to [OpeningCity].
extension OpeningCityPatterns on OpeningCity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpeningCity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpeningCity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpeningCity value)  $default,){
final _that = this;
switch (_that) {
case _OpeningCity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpeningCity value)?  $default,){
final _that = this;
switch (_that) {
case _OpeningCity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  bool isSupported,  OpeningState state,  PropertyType? addressType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpeningCity() when $default != null:
return $default(_that.id,_that.name,_that.isSupported,_that.state,_that.addressType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  bool isSupported,  OpeningState state,  PropertyType? addressType)  $default,) {final _that = this;
switch (_that) {
case _OpeningCity():
return $default(_that.id,_that.name,_that.isSupported,_that.state,_that.addressType);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  bool isSupported,  OpeningState state,  PropertyType? addressType)?  $default,) {final _that = this;
switch (_that) {
case _OpeningCity() when $default != null:
return $default(_that.id,_that.name,_that.isSupported,_that.state,_that.addressType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpeningCity implements OpeningCity {
  const _OpeningCity({required this.id, required this.name, required this.isSupported, required this.state, required this.addressType});
  factory _OpeningCity.fromJson(Map<String, dynamic> json) => _$OpeningCityFromJson(json);

@override final  int id;
@override final  String name;
@override final  bool isSupported;
@override final  OpeningState state;
@override final  PropertyType? addressType;

/// Create a copy of OpeningCity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpeningCityCopyWith<_OpeningCity> get copyWith => __$OpeningCityCopyWithImpl<_OpeningCity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpeningCityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpeningCity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.isSupported, isSupported) || other.isSupported == isSupported)&&(identical(other.state, state) || other.state == state)&&(identical(other.addressType, addressType) || other.addressType == addressType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,isSupported,state,addressType);

@override
String toString() {
  return 'OpeningCity(id: $id, name: $name, isSupported: $isSupported, state: $state, addressType: $addressType)';
}


}

/// @nodoc
abstract mixin class _$OpeningCityCopyWith<$Res> implements $OpeningCityCopyWith<$Res> {
  factory _$OpeningCityCopyWith(_OpeningCity value, $Res Function(_OpeningCity) _then) = __$OpeningCityCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, bool isSupported, OpeningState state, PropertyType? addressType
});


@override $OpeningStateCopyWith<$Res> get state;

}
/// @nodoc
class __$OpeningCityCopyWithImpl<$Res>
    implements _$OpeningCityCopyWith<$Res> {
  __$OpeningCityCopyWithImpl(this._self, this._then);

  final _OpeningCity _self;
  final $Res Function(_OpeningCity) _then;

/// Create a copy of OpeningCity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? isSupported = null,Object? state = null,Object? addressType = freezed,}) {
  return _then(_OpeningCity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isSupported: null == isSupported ? _self.isSupported : isSupported // ignore: cast_nullable_to_non_nullable
as bool,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as OpeningState,addressType: freezed == addressType ? _self.addressType : addressType // ignore: cast_nullable_to_non_nullable
as PropertyType?,
  ));
}

/// Create a copy of OpeningCity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpeningStateCopyWith<$Res> get state {
  
  return $OpeningStateCopyWith<$Res>(_self.state, (value) {
    return _then(_self.copyWith(state: value));
  });
}
}


/// @nodoc
mixin _$CapitalCity {

 String get name;
/// Create a copy of CapitalCity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CapitalCityCopyWith<CapitalCity> get copyWith => _$CapitalCityCopyWithImpl<CapitalCity>(this as CapitalCity, _$identity);

  /// Serializes this CapitalCity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CapitalCity&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'CapitalCity(name: $name)';
}


}

/// @nodoc
abstract mixin class $CapitalCityCopyWith<$Res>  {
  factory $CapitalCityCopyWith(CapitalCity value, $Res Function(CapitalCity) _then) = _$CapitalCityCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$CapitalCityCopyWithImpl<$Res>
    implements $CapitalCityCopyWith<$Res> {
  _$CapitalCityCopyWithImpl(this._self, this._then);

  final CapitalCity _self;
  final $Res Function(CapitalCity) _then;

/// Create a copy of CapitalCity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CapitalCity].
extension CapitalCityPatterns on CapitalCity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CapitalCity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CapitalCity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CapitalCity value)  $default,){
final _that = this;
switch (_that) {
case _CapitalCity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CapitalCity value)?  $default,){
final _that = this;
switch (_that) {
case _CapitalCity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CapitalCity() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _CapitalCity():
return $default(_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _CapitalCity() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CapitalCity implements CapitalCity {
  const _CapitalCity({required this.name});
  factory _CapitalCity.fromJson(Map<String, dynamic> json) => _$CapitalCityFromJson(json);

@override final  String name;

/// Create a copy of CapitalCity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CapitalCityCopyWith<_CapitalCity> get copyWith => __$CapitalCityCopyWithImpl<_CapitalCity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CapitalCityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CapitalCity&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'CapitalCity(name: $name)';
}


}

/// @nodoc
abstract mixin class _$CapitalCityCopyWith<$Res> implements $CapitalCityCopyWith<$Res> {
  factory _$CapitalCityCopyWith(_CapitalCity value, $Res Function(_CapitalCity) _then) = __$CapitalCityCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$CapitalCityCopyWithImpl<$Res>
    implements _$CapitalCityCopyWith<$Res> {
  __$CapitalCityCopyWithImpl(this._self, this._then);

  final _CapitalCity _self;
  final $Res Function(_CapitalCity) _then;

/// Create a copy of CapitalCity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_CapitalCity(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PriorityCity {

 int get id; String get name;
/// Create a copy of PriorityCity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PriorityCityCopyWith<PriorityCity> get copyWith => _$PriorityCityCopyWithImpl<PriorityCity>(this as PriorityCity, _$identity);

  /// Serializes this PriorityCity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PriorityCity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'PriorityCity(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $PriorityCityCopyWith<$Res>  {
  factory $PriorityCityCopyWith(PriorityCity value, $Res Function(PriorityCity) _then) = _$PriorityCityCopyWithImpl;
@useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class _$PriorityCityCopyWithImpl<$Res>
    implements $PriorityCityCopyWith<$Res> {
  _$PriorityCityCopyWithImpl(this._self, this._then);

  final PriorityCity _self;
  final $Res Function(PriorityCity) _then;

/// Create a copy of PriorityCity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PriorityCity].
extension PriorityCityPatterns on PriorityCity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PriorityCity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PriorityCity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PriorityCity value)  $default,){
final _that = this;
switch (_that) {
case _PriorityCity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PriorityCity value)?  $default,){
final _that = this;
switch (_that) {
case _PriorityCity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PriorityCity() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name)  $default,) {final _that = this;
switch (_that) {
case _PriorityCity():
return $default(_that.id,_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _PriorityCity() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PriorityCity implements PriorityCity {
  const _PriorityCity({required this.id, required this.name});
  factory _PriorityCity.fromJson(Map<String, dynamic> json) => _$PriorityCityFromJson(json);

@override final  int id;
@override final  String name;

/// Create a copy of PriorityCity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriorityCityCopyWith<_PriorityCity> get copyWith => __$PriorityCityCopyWithImpl<_PriorityCity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PriorityCityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriorityCity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'PriorityCity(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$PriorityCityCopyWith<$Res> implements $PriorityCityCopyWith<$Res> {
  factory _$PriorityCityCopyWith(_PriorityCity value, $Res Function(_PriorityCity) _then) = __$PriorityCityCopyWithImpl;
@override @useResult
$Res call({
 int id, String name
});




}
/// @nodoc
class __$PriorityCityCopyWithImpl<$Res>
    implements _$PriorityCityCopyWith<$Res> {
  __$PriorityCityCopyWithImpl(this._self, this._then);

  final _PriorityCity _self;
  final $Res Function(_PriorityCity) _then;

/// Create a copy of PriorityCity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_PriorityCity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$OpeningState {

 int get id; String get name; String get uf; String get isoCode; bool get isSupported; CapitalCity get capitalCity; PriorityCity? get priorityCity;
/// Create a copy of OpeningState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpeningStateCopyWith<OpeningState> get copyWith => _$OpeningStateCopyWithImpl<OpeningState>(this as OpeningState, _$identity);

  /// Serializes this OpeningState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpeningState&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.uf, uf) || other.uf == uf)&&(identical(other.isoCode, isoCode) || other.isoCode == isoCode)&&(identical(other.isSupported, isSupported) || other.isSupported == isSupported)&&(identical(other.capitalCity, capitalCity) || other.capitalCity == capitalCity)&&(identical(other.priorityCity, priorityCity) || other.priorityCity == priorityCity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,uf,isoCode,isSupported,capitalCity,priorityCity);

@override
String toString() {
  return 'OpeningState(id: $id, name: $name, uf: $uf, isoCode: $isoCode, isSupported: $isSupported, capitalCity: $capitalCity, priorityCity: $priorityCity)';
}


}

/// @nodoc
abstract mixin class $OpeningStateCopyWith<$Res>  {
  factory $OpeningStateCopyWith(OpeningState value, $Res Function(OpeningState) _then) = _$OpeningStateCopyWithImpl;
@useResult
$Res call({
 int id, String name, String uf, String isoCode, bool isSupported, CapitalCity capitalCity, PriorityCity? priorityCity
});


$CapitalCityCopyWith<$Res> get capitalCity;$PriorityCityCopyWith<$Res>? get priorityCity;

}
/// @nodoc
class _$OpeningStateCopyWithImpl<$Res>
    implements $OpeningStateCopyWith<$Res> {
  _$OpeningStateCopyWithImpl(this._self, this._then);

  final OpeningState _self;
  final $Res Function(OpeningState) _then;

/// Create a copy of OpeningState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? uf = null,Object? isoCode = null,Object? isSupported = null,Object? capitalCity = null,Object? priorityCity = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,uf: null == uf ? _self.uf : uf // ignore: cast_nullable_to_non_nullable
as String,isoCode: null == isoCode ? _self.isoCode : isoCode // ignore: cast_nullable_to_non_nullable
as String,isSupported: null == isSupported ? _self.isSupported : isSupported // ignore: cast_nullable_to_non_nullable
as bool,capitalCity: null == capitalCity ? _self.capitalCity : capitalCity // ignore: cast_nullable_to_non_nullable
as CapitalCity,priorityCity: freezed == priorityCity ? _self.priorityCity : priorityCity // ignore: cast_nullable_to_non_nullable
as PriorityCity?,
  ));
}
/// Create a copy of OpeningState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CapitalCityCopyWith<$Res> get capitalCity {
  
  return $CapitalCityCopyWith<$Res>(_self.capitalCity, (value) {
    return _then(_self.copyWith(capitalCity: value));
  });
}/// Create a copy of OpeningState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriorityCityCopyWith<$Res>? get priorityCity {
    if (_self.priorityCity == null) {
    return null;
  }

  return $PriorityCityCopyWith<$Res>(_self.priorityCity!, (value) {
    return _then(_self.copyWith(priorityCity: value));
  });
}
}


/// Adds pattern-matching-related methods to [OpeningState].
extension OpeningStatePatterns on OpeningState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpeningState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpeningState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpeningState value)  $default,){
final _that = this;
switch (_that) {
case _OpeningState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpeningState value)?  $default,){
final _that = this;
switch (_that) {
case _OpeningState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String uf,  String isoCode,  bool isSupported,  CapitalCity capitalCity,  PriorityCity? priorityCity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpeningState() when $default != null:
return $default(_that.id,_that.name,_that.uf,_that.isoCode,_that.isSupported,_that.capitalCity,_that.priorityCity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String uf,  String isoCode,  bool isSupported,  CapitalCity capitalCity,  PriorityCity? priorityCity)  $default,) {final _that = this;
switch (_that) {
case _OpeningState():
return $default(_that.id,_that.name,_that.uf,_that.isoCode,_that.isSupported,_that.capitalCity,_that.priorityCity);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String uf,  String isoCode,  bool isSupported,  CapitalCity capitalCity,  PriorityCity? priorityCity)?  $default,) {final _that = this;
switch (_that) {
case _OpeningState() when $default != null:
return $default(_that.id,_that.name,_that.uf,_that.isoCode,_that.isSupported,_that.capitalCity,_that.priorityCity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OpeningState implements OpeningState {
  const _OpeningState({required this.id, required this.name, required this.uf, required this.isoCode, required this.isSupported, required this.capitalCity, this.priorityCity});
  factory _OpeningState.fromJson(Map<String, dynamic> json) => _$OpeningStateFromJson(json);

@override final  int id;
@override final  String name;
@override final  String uf;
@override final  String isoCode;
@override final  bool isSupported;
@override final  CapitalCity capitalCity;
@override final  PriorityCity? priorityCity;

/// Create a copy of OpeningState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpeningStateCopyWith<_OpeningState> get copyWith => __$OpeningStateCopyWithImpl<_OpeningState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OpeningStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpeningState&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.uf, uf) || other.uf == uf)&&(identical(other.isoCode, isoCode) || other.isoCode == isoCode)&&(identical(other.isSupported, isSupported) || other.isSupported == isSupported)&&(identical(other.capitalCity, capitalCity) || other.capitalCity == capitalCity)&&(identical(other.priorityCity, priorityCity) || other.priorityCity == priorityCity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,uf,isoCode,isSupported,capitalCity,priorityCity);

@override
String toString() {
  return 'OpeningState(id: $id, name: $name, uf: $uf, isoCode: $isoCode, isSupported: $isSupported, capitalCity: $capitalCity, priorityCity: $priorityCity)';
}


}

/// @nodoc
abstract mixin class _$OpeningStateCopyWith<$Res> implements $OpeningStateCopyWith<$Res> {
  factory _$OpeningStateCopyWith(_OpeningState value, $Res Function(_OpeningState) _then) = __$OpeningStateCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String uf, String isoCode, bool isSupported, CapitalCity capitalCity, PriorityCity? priorityCity
});


@override $CapitalCityCopyWith<$Res> get capitalCity;@override $PriorityCityCopyWith<$Res>? get priorityCity;

}
/// @nodoc
class __$OpeningStateCopyWithImpl<$Res>
    implements _$OpeningStateCopyWith<$Res> {
  __$OpeningStateCopyWithImpl(this._self, this._then);

  final _OpeningState _self;
  final $Res Function(_OpeningState) _then;

/// Create a copy of OpeningState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? uf = null,Object? isoCode = null,Object? isSupported = null,Object? capitalCity = null,Object? priorityCity = freezed,}) {
  return _then(_OpeningState(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,uf: null == uf ? _self.uf : uf // ignore: cast_nullable_to_non_nullable
as String,isoCode: null == isoCode ? _self.isoCode : isoCode // ignore: cast_nullable_to_non_nullable
as String,isSupported: null == isSupported ? _self.isSupported : isSupported // ignore: cast_nullable_to_non_nullable
as bool,capitalCity: null == capitalCity ? _self.capitalCity : capitalCity // ignore: cast_nullable_to_non_nullable
as CapitalCity,priorityCity: freezed == priorityCity ? _self.priorityCity : priorityCity // ignore: cast_nullable_to_non_nullable
as PriorityCity?,
  ));
}

/// Create a copy of OpeningState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CapitalCityCopyWith<$Res> get capitalCity {
  
  return $CapitalCityCopyWith<$Res>(_self.capitalCity, (value) {
    return _then(_self.copyWith(capitalCity: value));
  });
}/// Create a copy of OpeningState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PriorityCityCopyWith<$Res>? get priorityCity {
    if (_self.priorityCity == null) {
    return null;
  }

  return $PriorityCityCopyWith<$Res>(_self.priorityCity!, (value) {
    return _then(_self.copyWith(priorityCity: value));
  });
}
}

// dart format on
