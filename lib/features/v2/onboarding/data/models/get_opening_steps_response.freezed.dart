// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_opening_steps_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GetOpeningStepsResponse _$GetOpeningStepsResponseFromJson(
    Map<String, dynamic> json) {
  return GetOpeningStepsResponseSuccess.fromJson(json);
}

/// @nodoc
mixin _$GetOpeningStepsResponse {
  OpeningStep? get step => throw _privateConstructorUsedError;
  OpeningQuestion get currentQuestion => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            OpeningStep? step, OpeningQuestion currentQuestion)
        success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OpeningStep? step, OpeningQuestion currentQuestion)?
        success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OpeningStep? step, OpeningQuestion currentQuestion)?
        success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetOpeningStepsResponseSuccess value) success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetOpeningStepsResponseSuccess value)? success,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetOpeningStepsResponseSuccess value)? success,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GetOpeningStepsResponseCopyWith<GetOpeningStepsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GetOpeningStepsResponseCopyWith<$Res> {
  factory $GetOpeningStepsResponseCopyWith(GetOpeningStepsResponse value,
          $Res Function(GetOpeningStepsResponse) then) =
      _$GetOpeningStepsResponseCopyWithImpl<$Res, GetOpeningStepsResponse>;
  @useResult
  $Res call({OpeningStep? step, OpeningQuestion currentQuestion});
}

/// @nodoc
class _$GetOpeningStepsResponseCopyWithImpl<$Res,
        $Val extends GetOpeningStepsResponse>
    implements $GetOpeningStepsResponseCopyWith<$Res> {
  _$GetOpeningStepsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? step = freezed,
    Object? currentQuestion = null,
  }) {
    return _then(_value.copyWith(
      step: freezed == step
          ? _value.step
          : step // ignore: cast_nullable_to_non_nullable
              as OpeningStep?,
      currentQuestion: null == currentQuestion
          ? _value.currentQuestion
          : currentQuestion // ignore: cast_nullable_to_non_nullable
              as OpeningQuestion,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetOpeningStepsResponseSuccessImplCopyWith<$Res>
    implements $GetOpeningStepsResponseCopyWith<$Res> {
  factory _$$GetOpeningStepsResponseSuccessImplCopyWith(
          _$GetOpeningStepsResponseSuccessImpl value,
          $Res Function(_$GetOpeningStepsResponseSuccessImpl) then) =
      __$$GetOpeningStepsResponseSuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({OpeningStep? step, OpeningQuestion currentQuestion});
}

/// @nodoc
class __$$GetOpeningStepsResponseSuccessImplCopyWithImpl<$Res>
    extends _$GetOpeningStepsResponseCopyWithImpl<$Res,
        _$GetOpeningStepsResponseSuccessImpl>
    implements _$$GetOpeningStepsResponseSuccessImplCopyWith<$Res> {
  __$$GetOpeningStepsResponseSuccessImplCopyWithImpl(
      _$GetOpeningStepsResponseSuccessImpl _value,
      $Res Function(_$GetOpeningStepsResponseSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? step = freezed,
    Object? currentQuestion = null,
  }) {
    return _then(_$GetOpeningStepsResponseSuccessImpl(
      step: freezed == step
          ? _value.step
          : step // ignore: cast_nullable_to_non_nullable
              as OpeningStep?,
      currentQuestion: null == currentQuestion
          ? _value.currentQuestion
          : currentQuestion // ignore: cast_nullable_to_non_nullable
              as OpeningQuestion,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GetOpeningStepsResponseSuccessImpl
    implements GetOpeningStepsResponseSuccess {
  const _$GetOpeningStepsResponseSuccessImpl(
      {required this.step, required this.currentQuestion});

  factory _$GetOpeningStepsResponseSuccessImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$GetOpeningStepsResponseSuccessImplFromJson(json);

  @override
  final OpeningStep? step;
  @override
  final OpeningQuestion currentQuestion;

  @override
  String toString() {
    return 'GetOpeningStepsResponse.success(step: $step, currentQuestion: $currentQuestion)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetOpeningStepsResponseSuccessImpl &&
            (identical(other.step, step) || other.step == step) &&
            (identical(other.currentQuestion, currentQuestion) ||
                other.currentQuestion == currentQuestion));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, step, currentQuestion);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GetOpeningStepsResponseSuccessImplCopyWith<
          _$GetOpeningStepsResponseSuccessImpl>
      get copyWith => __$$GetOpeningStepsResponseSuccessImplCopyWithImpl<
          _$GetOpeningStepsResponseSuccessImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
            OpeningStep? step, OpeningQuestion currentQuestion)
        success,
  }) {
    return success(step, currentQuestion);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(OpeningStep? step, OpeningQuestion currentQuestion)?
        success,
  }) {
    return success?.call(step, currentQuestion);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(OpeningStep? step, OpeningQuestion currentQuestion)?
        success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(step, currentQuestion);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetOpeningStepsResponseSuccess value) success,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetOpeningStepsResponseSuccess value)? success,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetOpeningStepsResponseSuccess value)? success,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }

  @override
  Map<String, dynamic> toJson() {
    return _$$GetOpeningStepsResponseSuccessImplToJson(
      this,
    );
  }
}

abstract class GetOpeningStepsResponseSuccess
    implements GetOpeningStepsResponse {
  const factory GetOpeningStepsResponseSuccess(
          {required final OpeningStep? step,
          required final OpeningQuestion currentQuestion}) =
      _$GetOpeningStepsResponseSuccessImpl;

  factory GetOpeningStepsResponseSuccess.fromJson(Map<String, dynamic> json) =
      _$GetOpeningStepsResponseSuccessImpl.fromJson;

  @override
  OpeningStep? get step;
  @override
  OpeningQuestion get currentQuestion;
  @override
  @JsonKey(ignore: true)
  _$$GetOpeningStepsResponseSuccessImplCopyWith<
          _$GetOpeningStepsResponseSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}
