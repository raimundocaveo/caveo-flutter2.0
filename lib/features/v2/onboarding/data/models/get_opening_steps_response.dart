import 'package:freezed_annotation/freezed_annotation.dart';

import 'onboarding_enums.dart';

part 'get_opening_steps_response.freezed.dart';
part 'get_opening_steps_response.g.dart';

@freezed
sealed class GetOpeningStepsResponse with _$GetOpeningStepsResponse {
  const factory GetOpeningStepsResponse.success({
    required OpeningStep? step,
    required OpeningQuestion currentQuestion,
  }) = GetOpeningStepsResponseSuccess;

  factory GetOpeningStepsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetOpeningStepsResponseFromJson(json);
}
