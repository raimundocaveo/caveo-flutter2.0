// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OnboardingModel {

 OpeningStep? get currentStep; OpeningQuestion get currentAnswer; Term? get bankingTerm;
/// Create a copy of OnboardingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OnboardingModelCopyWith<OnboardingModel> get copyWith => _$OnboardingModelCopyWithImpl<OnboardingModel>(this as OnboardingModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OnboardingModel&&(identical(other.currentStep, currentStep) || other.currentStep == currentStep)&&(identical(other.currentAnswer, currentAnswer) || other.currentAnswer == currentAnswer)&&(identical(other.bankingTerm, bankingTerm) || other.bankingTerm == bankingTerm));
}


@override
int get hashCode => Object.hash(runtimeType,currentStep,currentAnswer,bankingTerm);

@override
String toString() {
  return 'OnboardingModel(currentStep: $currentStep, currentAnswer: $currentAnswer, bankingTerm: $bankingTerm)';
}


}

/// @nodoc
abstract mixin class $OnboardingModelCopyWith<$Res>  {
  factory $OnboardingModelCopyWith(OnboardingModel value, $Res Function(OnboardingModel) _then) = _$OnboardingModelCopyWithImpl;
@useResult
$Res call({
 OpeningStep? currentStep, OpeningQuestion currentAnswer, Term? bankingTerm
});


$TermCopyWith<$Res>? get bankingTerm;

}
/// @nodoc
class _$OnboardingModelCopyWithImpl<$Res>
    implements $OnboardingModelCopyWith<$Res> {
  _$OnboardingModelCopyWithImpl(this._self, this._then);

  final OnboardingModel _self;
  final $Res Function(OnboardingModel) _then;

/// Create a copy of OnboardingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentStep = freezed,Object? currentAnswer = null,Object? bankingTerm = freezed,}) {
  return _then(_self.copyWith(
currentStep: freezed == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as OpeningStep?,currentAnswer: null == currentAnswer ? _self.currentAnswer : currentAnswer // ignore: cast_nullable_to_non_nullable
as OpeningQuestion,bankingTerm: freezed == bankingTerm ? _self.bankingTerm : bankingTerm // ignore: cast_nullable_to_non_nullable
as Term?,
  ));
}
/// Create a copy of OnboardingModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TermCopyWith<$Res>? get bankingTerm {
    if (_self.bankingTerm == null) {
    return null;
  }

  return $TermCopyWith<$Res>(_self.bankingTerm!, (value) {
    return _then(_self.copyWith(bankingTerm: value));
  });
}
}


/// Adds pattern-matching-related methods to [OnboardingModel].
extension OnboardingModelPatterns on OnboardingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OnboardingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnboardingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OnboardingModel value)  $default,){
final _that = this;
switch (_that) {
case _OnboardingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OnboardingModel value)?  $default,){
final _that = this;
switch (_that) {
case _OnboardingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OpeningStep? currentStep,  OpeningQuestion currentAnswer,  Term? bankingTerm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnboardingModel() when $default != null:
return $default(_that.currentStep,_that.currentAnswer,_that.bankingTerm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OpeningStep? currentStep,  OpeningQuestion currentAnswer,  Term? bankingTerm)  $default,) {final _that = this;
switch (_that) {
case _OnboardingModel():
return $default(_that.currentStep,_that.currentAnswer,_that.bankingTerm);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OpeningStep? currentStep,  OpeningQuestion currentAnswer,  Term? bankingTerm)?  $default,) {final _that = this;
switch (_that) {
case _OnboardingModel() when $default != null:
return $default(_that.currentStep,_that.currentAnswer,_that.bankingTerm);case _:
  return null;

}
}

}

/// @nodoc


class _OnboardingModel implements OnboardingModel {
  const _OnboardingModel({required this.currentStep, required this.currentAnswer, required this.bankingTerm});
  

@override final  OpeningStep? currentStep;
@override final  OpeningQuestion currentAnswer;
@override final  Term? bankingTerm;

/// Create a copy of OnboardingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnboardingModelCopyWith<_OnboardingModel> get copyWith => __$OnboardingModelCopyWithImpl<_OnboardingModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnboardingModel&&(identical(other.currentStep, currentStep) || other.currentStep == currentStep)&&(identical(other.currentAnswer, currentAnswer) || other.currentAnswer == currentAnswer)&&(identical(other.bankingTerm, bankingTerm) || other.bankingTerm == bankingTerm));
}


@override
int get hashCode => Object.hash(runtimeType,currentStep,currentAnswer,bankingTerm);

@override
String toString() {
  return 'OnboardingModel(currentStep: $currentStep, currentAnswer: $currentAnswer, bankingTerm: $bankingTerm)';
}


}

/// @nodoc
abstract mixin class _$OnboardingModelCopyWith<$Res> implements $OnboardingModelCopyWith<$Res> {
  factory _$OnboardingModelCopyWith(_OnboardingModel value, $Res Function(_OnboardingModel) _then) = __$OnboardingModelCopyWithImpl;
@override @useResult
$Res call({
 OpeningStep? currentStep, OpeningQuestion currentAnswer, Term? bankingTerm
});


@override $TermCopyWith<$Res>? get bankingTerm;

}
/// @nodoc
class __$OnboardingModelCopyWithImpl<$Res>
    implements _$OnboardingModelCopyWith<$Res> {
  __$OnboardingModelCopyWithImpl(this._self, this._then);

  final _OnboardingModel _self;
  final $Res Function(_OnboardingModel) _then;

/// Create a copy of OnboardingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentStep = freezed,Object? currentAnswer = null,Object? bankingTerm = freezed,}) {
  return _then(_OnboardingModel(
currentStep: freezed == currentStep ? _self.currentStep : currentStep // ignore: cast_nullable_to_non_nullable
as OpeningStep?,currentAnswer: null == currentAnswer ? _self.currentAnswer : currentAnswer // ignore: cast_nullable_to_non_nullable
as OpeningQuestion,bankingTerm: freezed == bankingTerm ? _self.bankingTerm : bankingTerm // ignore: cast_nullable_to_non_nullable
as Term?,
  ));
}

/// Create a copy of OnboardingModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TermCopyWith<$Res>? get bankingTerm {
    if (_self.bankingTerm == null) {
    return null;
  }

  return $TermCopyWith<$Res>(_self.bankingTerm!, (value) {
    return _then(_self.copyWith(bankingTerm: value));
  });
}
}

// dart format on
