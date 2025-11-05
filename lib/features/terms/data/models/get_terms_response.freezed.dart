// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_terms_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
GetTermsResponse _$GetTermsResponseFromJson(
  Map<String, dynamic> json
) {
    return GetTermsResponseSuccess.fromJson(
      json
    );
}

/// @nodoc
mixin _$GetTermsResponse {

 List<Term> get terms;
/// Create a copy of GetTermsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetTermsResponseCopyWith<GetTermsResponse> get copyWith => _$GetTermsResponseCopyWithImpl<GetTermsResponse>(this as GetTermsResponse, _$identity);

  /// Serializes this GetTermsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetTermsResponse&&const DeepCollectionEquality().equals(other.terms, terms));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(terms));

@override
String toString() {
  return 'GetTermsResponse(terms: $terms)';
}


}

/// @nodoc
abstract mixin class $GetTermsResponseCopyWith<$Res>  {
  factory $GetTermsResponseCopyWith(GetTermsResponse value, $Res Function(GetTermsResponse) _then) = _$GetTermsResponseCopyWithImpl;
@useResult
$Res call({
 List<Term> terms
});




}
/// @nodoc
class _$GetTermsResponseCopyWithImpl<$Res>
    implements $GetTermsResponseCopyWith<$Res> {
  _$GetTermsResponseCopyWithImpl(this._self, this._then);

  final GetTermsResponse _self;
  final $Res Function(GetTermsResponse) _then;

/// Create a copy of GetTermsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? terms = null,}) {
  return _then(_self.copyWith(
terms: null == terms ? _self.terms : terms // ignore: cast_nullable_to_non_nullable
as List<Term>,
  ));
}

}


/// Adds pattern-matching-related methods to [GetTermsResponse].
extension GetTermsResponsePatterns on GetTermsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetTermsResponseSuccess value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetTermsResponseSuccess() when success != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetTermsResponseSuccess value)  success,}){
final _that = this;
switch (_that) {
case GetTermsResponseSuccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetTermsResponseSuccess value)?  success,}){
final _that = this;
switch (_that) {
case GetTermsResponseSuccess() when success != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<Term> terms)?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetTermsResponseSuccess() when success != null:
return success(_that.terms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<Term> terms)  success,}) {final _that = this;
switch (_that) {
case GetTermsResponseSuccess():
return success(_that.terms);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<Term> terms)?  success,}) {final _that = this;
switch (_that) {
case GetTermsResponseSuccess() when success != null:
return success(_that.terms);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class GetTermsResponseSuccess implements GetTermsResponse {
  const GetTermsResponseSuccess({required final  List<Term> terms}): _terms = terms;
  factory GetTermsResponseSuccess.fromJson(Map<String, dynamic> json) => _$GetTermsResponseSuccessFromJson(json);

 final  List<Term> _terms;
@override List<Term> get terms {
  if (_terms is EqualUnmodifiableListView) return _terms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_terms);
}


/// Create a copy of GetTermsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetTermsResponseSuccessCopyWith<GetTermsResponseSuccess> get copyWith => _$GetTermsResponseSuccessCopyWithImpl<GetTermsResponseSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetTermsResponseSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetTermsResponseSuccess&&const DeepCollectionEquality().equals(other._terms, _terms));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_terms));

@override
String toString() {
  return 'GetTermsResponse.success(terms: $terms)';
}


}

/// @nodoc
abstract mixin class $GetTermsResponseSuccessCopyWith<$Res> implements $GetTermsResponseCopyWith<$Res> {
  factory $GetTermsResponseSuccessCopyWith(GetTermsResponseSuccess value, $Res Function(GetTermsResponseSuccess) _then) = _$GetTermsResponseSuccessCopyWithImpl;
@override @useResult
$Res call({
 List<Term> terms
});




}
/// @nodoc
class _$GetTermsResponseSuccessCopyWithImpl<$Res>
    implements $GetTermsResponseSuccessCopyWith<$Res> {
  _$GetTermsResponseSuccessCopyWithImpl(this._self, this._then);

  final GetTermsResponseSuccess _self;
  final $Res Function(GetTermsResponseSuccess) _then;

/// Create a copy of GetTermsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? terms = null,}) {
  return _then(GetTermsResponseSuccess(
terms: null == terms ? _self._terms : terms // ignore: cast_nullable_to_non_nullable
as List<Term>,
  ));
}


}


/// @nodoc
mixin _$Term {

 int get id; String get rawText; String get version; String get kind; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of Term
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TermCopyWith<Term> get copyWith => _$TermCopyWithImpl<Term>(this as Term, _$identity);

  /// Serializes this Term to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Term&&(identical(other.id, id) || other.id == id)&&(identical(other.rawText, rawText) || other.rawText == rawText)&&(identical(other.version, version) || other.version == version)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,rawText,version,kind,createdAt,updatedAt);

@override
String toString() {
  return 'Term(id: $id, rawText: $rawText, version: $version, kind: $kind, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $TermCopyWith<$Res>  {
  factory $TermCopyWith(Term value, $Res Function(Term) _then) = _$TermCopyWithImpl;
@useResult
$Res call({
 int id, String rawText, String version, String kind, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$TermCopyWithImpl<$Res>
    implements $TermCopyWith<$Res> {
  _$TermCopyWithImpl(this._self, this._then);

  final Term _self;
  final $Res Function(Term) _then;

/// Create a copy of Term
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rawText = null,Object? version = null,Object? kind = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,rawText: null == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Term].
extension TermPatterns on Term {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Term value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Term() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Term value)  $default,){
final _that = this;
switch (_that) {
case _Term():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Term value)?  $default,){
final _that = this;
switch (_that) {
case _Term() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String rawText,  String version,  String kind,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Term() when $default != null:
return $default(_that.id,_that.rawText,_that.version,_that.kind,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String rawText,  String version,  String kind,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Term():
return $default(_that.id,_that.rawText,_that.version,_that.kind,_that.createdAt,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String rawText,  String version,  String kind,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Term() when $default != null:
return $default(_that.id,_that.rawText,_that.version,_that.kind,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Term implements Term {
  const _Term({required this.id, required this.rawText, required this.version, required this.kind, required this.createdAt, required this.updatedAt});
  factory _Term.fromJson(Map<String, dynamic> json) => _$TermFromJson(json);

@override final  int id;
@override final  String rawText;
@override final  String version;
@override final  String kind;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of Term
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TermCopyWith<_Term> get copyWith => __$TermCopyWithImpl<_Term>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TermToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Term&&(identical(other.id, id) || other.id == id)&&(identical(other.rawText, rawText) || other.rawText == rawText)&&(identical(other.version, version) || other.version == version)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,rawText,version,kind,createdAt,updatedAt);

@override
String toString() {
  return 'Term(id: $id, rawText: $rawText, version: $version, kind: $kind, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$TermCopyWith<$Res> implements $TermCopyWith<$Res> {
  factory _$TermCopyWith(_Term value, $Res Function(_Term) _then) = __$TermCopyWithImpl;
@override @useResult
$Res call({
 int id, String rawText, String version, String kind, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$TermCopyWithImpl<$Res>
    implements _$TermCopyWith<$Res> {
  __$TermCopyWithImpl(this._self, this._then);

  final _Term _self;
  final $Res Function(_Term) _then;

/// Create a copy of Term
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rawText = null,Object? version = null,Object? kind = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_Term(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,rawText: null == rawText ? _self.rawText : rawText // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
