import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../terms/data/models/get_terms_response.dart';
import 'onboarding_enums.dart';

part 'onboarding_model.freezed.dart';

@freezed
sealed class OnboardingModel with _$OnboardingModel {
  const factory OnboardingModel({
    required OpeningStep? currentStep,
    required OpeningQuestion currentAnswer,
    required Term? bankingTerm,
  }) = _OnboardingModel;
}
