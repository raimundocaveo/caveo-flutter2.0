// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_opening_steps_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
GetOpeningStepsResponse _$GetOpeningStepsResponseFromJson(
  Map<String, dynamic> json
) {
    return GetOpeningStepsResponseSuccess.fromJson(
      json
    );
}

/// @nodoc
mixin _$GetOpeningStepsResponse {

 OpeningStep? get step; OpeningQuestion get currentQuestion;
/// Create a copy of GetOpeningStepsResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetOpeningStepsResponseCopyWith<GetOpeningStepsResponse> get copyWith => _$GetOpeningStepsResponseCopyWithImpl<GetOpeningStepsResponse>(this as GetOpeningStepsResponse, _$identity);

  /// Serializes this GetOpeningStepsResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetOpeningStepsResponse&&(identical(other.step, step) || other.step == step)&&(identical(other.currentQuestion, currentQuestion) || other.currentQuestion == currentQuestion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,step,currentQuestion);

@override
String toString() {
  return 'GetOpeningStepsResponse(step: $step, currentQuestion: $currentQuestion)';
}


}

/// @nodoc
abstract mixin class $GetOpeningStepsResponseCopyWith<$Res>  {
  factory $GetOpeningStepsResponseCopyWith(GetOpeningStepsResponse value, $Res Function(GetOpeningStepsResponse) _then) = _$GetOpeningStepsResponseCopyWithImpl;
@useResult
$Res call({
 OpeningStep? step, OpeningQuestion currentQuestion
});




}
/// @nodoc
class _$GetOpeningStepsResponseCopyWithImpl<$Res>
    implements $GetOpeningStepsResponseCopyWith<$Res> {
  _$GetOpeningStepsResponseCopyWithImpl(this._self, this._then);

  final GetOpeningStepsResponse _self;
  final $Res Function(GetOpeningStepsResponse) _then;

/// Create a copy of GetOpeningStepsResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = freezed,Object? currentQuestion = null,}) {
  return _then(_self.copyWith(
step: freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as OpeningStep?,currentQuestion: null == currentQuestion ? _self.currentQuestion : currentQuestion // ignore: cast_nullable_to_non_nullable
as OpeningQuestion,
  ));
}

}


/// Adds pattern-matching-related methods to [GetOpeningStepsResponse].
extension GetOpeningStepsResponsePatterns on GetOpeningStepsResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GetOpeningStepsResponseSuccess value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GetOpeningStepsResponseSuccess() when success != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GetOpeningStepsResponseSuccess value)  success,}){
final _that = this;
switch (_that) {
case GetOpeningStepsResponseSuccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GetOpeningStepsResponseSuccess value)?  success,}){
final _that = this;
switch (_that) {
case GetOpeningStepsResponseSuccess() when success != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( OpeningStep? step,  OpeningQuestion currentQuestion)?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GetOpeningStepsResponseSuccess() when success != null:
return success(_that.step,_that.currentQuestion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( OpeningStep? step,  OpeningQuestion currentQuestion)  success,}) {final _that = this;
switch (_that) {
case GetOpeningStepsResponseSuccess():
return success(_that.step,_that.currentQuestion);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( OpeningStep? step,  OpeningQuestion currentQuestion)?  success,}) {final _that = this;
switch (_that) {
case GetOpeningStepsResponseSuccess() when success != null:
return success(_that.step,_that.currentQuestion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class GetOpeningStepsResponseSuccess implements GetOpeningStepsResponse {
  const GetOpeningStepsResponseSuccess({required this.step, required this.currentQuestion});
  factory GetOpeningStepsResponseSuccess.fromJson(Map<String, dynamic> json) => _$GetOpeningStepsResponseSuccessFromJson(json);

@override final  OpeningStep? step;
@override final  OpeningQuestion currentQuestion;

/// Create a copy of GetOpeningStepsResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetOpeningStepsResponseSuccessCopyWith<GetOpeningStepsResponseSuccess> get copyWith => _$GetOpeningStepsResponseSuccessCopyWithImpl<GetOpeningStepsResponseSuccess>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GetOpeningStepsResponseSuccessToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetOpeningStepsResponseSuccess&&(identical(other.step, step) || other.step == step)&&(identical(other.currentQuestion, currentQuestion) || other.currentQuestion == currentQuestion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,step,currentQuestion);

@override
String toString() {
  return 'GetOpeningStepsResponse.success(step: $step, currentQuestion: $currentQuestion)';
}


}

/// @nodoc
abstract mixin class $GetOpeningStepsResponseSuccessCopyWith<$Res> implements $GetOpeningStepsResponseCopyWith<$Res> {
  factory $GetOpeningStepsResponseSuccessCopyWith(GetOpeningStepsResponseSuccess value, $Res Function(GetOpeningStepsResponseSuccess) _then) = _$GetOpeningStepsResponseSuccessCopyWithImpl;
@override @useResult
$Res call({
 OpeningStep? step, OpeningQuestion currentQuestion
});




}
/// @nodoc
class _$GetOpeningStepsResponseSuccessCopyWithImpl<$Res>
    implements $GetOpeningStepsResponseSuccessCopyWith<$Res> {
  _$GetOpeningStepsResponseSuccessCopyWithImpl(this._self, this._then);

  final GetOpeningStepsResponseSuccess _self;
  final $Res Function(GetOpeningStepsResponseSuccess) _then;

/// Create a copy of GetOpeningStepsResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = freezed,Object? currentQuestion = null,}) {
  return _then(GetOpeningStepsResponseSuccess(
step: freezed == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as OpeningStep?,currentQuestion: null == currentQuestion ? _self.currentQuestion : currentQuestion // ignore: cast_nullable_to_non_nullable
as OpeningQuestion,
  ));
}


}

// dart format on
