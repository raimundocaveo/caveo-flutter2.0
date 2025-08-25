// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'onboarding_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$OnboardingModel {
  OpeningStep? get currentStep => throw _privateConstructorUsedError;
  OpeningQuestion get currentAnswer => throw _privateConstructorUsedError;
  Term? get bankingTerm => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $OnboardingModelCopyWith<OnboardingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OnboardingModelCopyWith<$Res> {
  factory $OnboardingModelCopyWith(
          OnboardingModel value, $Res Function(OnboardingModel) then) =
      _$OnboardingModelCopyWithImpl<$Res, OnboardingModel>;
  @useResult
  $Res call(
      {OpeningStep? currentStep,
      OpeningQuestion currentAnswer,
      Term? bankingTerm});

  $TermCopyWith<$Res>? get bankingTerm;
}

/// @nodoc
class _$OnboardingModelCopyWithImpl<$Res, $Val extends OnboardingModel>
    implements $OnboardingModelCopyWith<$Res> {
  _$OnboardingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentStep = freezed,
    Object? currentAnswer = null,
    Object? bankingTerm = freezed,
  }) {
    return _then(_value.copyWith(
      currentStep: freezed == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as OpeningStep?,
      currentAnswer: null == currentAnswer
          ? _value.currentAnswer
          : currentAnswer // ignore: cast_nullable_to_non_nullable
              as OpeningQuestion,
      bankingTerm: freezed == bankingTerm
          ? _value.bankingTerm
          : bankingTerm // ignore: cast_nullable_to_non_nullable
              as Term?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $TermCopyWith<$Res>? get bankingTerm {
    if (_value.bankingTerm == null) {
      return null;
    }

    return $TermCopyWith<$Res>(_value.bankingTerm!, (value) {
      return _then(_value.copyWith(bankingTerm: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OnboardingModelImplCopyWith<$Res>
    implements $OnboardingModelCopyWith<$Res> {
  factory _$$OnboardingModelImplCopyWith(_$OnboardingModelImpl value,
          $Res Function(_$OnboardingModelImpl) then) =
      __$$OnboardingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {OpeningStep? currentStep,
      OpeningQuestion currentAnswer,
      Term? bankingTerm});

  @override
  $TermCopyWith<$Res>? get bankingTerm;
}

/// @nodoc
class __$$OnboardingModelImplCopyWithImpl<$Res>
    extends _$OnboardingModelCopyWithImpl<$Res, _$OnboardingModelImpl>
    implements _$$OnboardingModelImplCopyWith<$Res> {
  __$$OnboardingModelImplCopyWithImpl(
      _$OnboardingModelImpl _value, $Res Function(_$OnboardingModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentStep = freezed,
    Object? currentAnswer = null,
    Object? bankingTerm = freezed,
  }) {
    return _then(_$OnboardingModelImpl(
      currentStep: freezed == currentStep
          ? _value.currentStep
          : currentStep // ignore: cast_nullable_to_non_nullable
              as OpeningStep?,
      currentAnswer: null == currentAnswer
          ? _value.currentAnswer
          : currentAnswer // ignore: cast_nullable_to_non_nullable
              as OpeningQuestion,
      bankingTerm: freezed == bankingTerm
          ? _value.bankingTerm
          : bankingTerm // ignore: cast_nullable_to_non_nullable
              as Term?,
    ));
  }
}

/// @nodoc

class _$OnboardingModelImpl implements _OnboardingModel {
  const _$OnboardingModelImpl(
      {required this.currentStep,
      required this.currentAnswer,
      required this.bankingTerm});

  @override
  final OpeningStep? currentStep;
  @override
  final OpeningQuestion currentAnswer;
  @override
  final Term? bankingTerm;

  @override
  String toString() {
    return 'OnboardingModel(currentStep: $currentStep, currentAnswer: $currentAnswer, bankingTerm: $bankingTerm)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OnboardingModelImpl &&
            (identical(other.currentStep, currentStep) ||
                other.currentStep == currentStep) &&
            (identical(other.currentAnswer, currentAnswer) ||
                other.currentAnswer == currentAnswer) &&
            (identical(other.bankingTerm, bankingTerm) ||
                other.bankingTerm == bankingTerm));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, currentStep, currentAnswer, bankingTerm);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OnboardingModelImplCopyWith<_$OnboardingModelImpl> get copyWith =>
      __$$OnboardingModelImplCopyWithImpl<_$OnboardingModelImpl>(
          this, _$identity);
}

abstract class _OnboardingModel implements OnboardingModel {
  const factory _OnboardingModel(
      {required final OpeningStep? currentStep,
      required final OpeningQuestion currentAnswer,
      required final Term? bankingTerm}) = _$OnboardingModelImpl;

  @override
  OpeningStep? get currentStep;
  @override
  OpeningQuestion get currentAnswer;
  @override
  Term? get bankingTerm;
  @override
  @JsonKey(ignore: true)
  _$$OnboardingModelImplCopyWith<_$OnboardingModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
