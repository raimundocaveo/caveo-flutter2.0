import 'package:freezed_annotation/freezed_annotation.dart';

import 'onboarding_enums.dart';

part 'onboarding_model.freezed.dart';

@freezed
class OnboardingModel with _$OnboardingModel {
  const factory OnboardingModel({
    required OpeningStep? currentStep,
    required OpeningQuestion currentAnswer,
  }) = _OnboardingModel;
}
