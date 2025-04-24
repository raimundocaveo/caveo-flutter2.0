import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_opening_step_answers_response.freezed.dart';
part 'get_opening_step_answers_response.g.dart';

@freezed
sealed class GetOpeningStepAnswersResponse
    with _$GetOpeningStepAnswersResponse {
  const factory GetOpeningStepAnswersResponse.success({
    required PersonalInformation personalInformation,
    required EnterpriseInformation enterpriseInformation,
  }) = GetOpeningStepAnswersResponseSuccess;

  factory GetOpeningStepAnswersResponse.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$GetOpeningStepAnswersResponseFromJson(json);
}

@freezed
sealed class PersonalInformation with _$PersonalInformation {
  const factory PersonalInformation({
    required String name,
  }) = PersonalInformationSuccess;

  factory PersonalInformation.fromJson(Map<String, dynamic> json) =>
      _$PersonalInformationFromJson(json);
}

@freezed
sealed class EnterpriseInformation with _$EnterpriseInformation {
  const factory EnterpriseInformation({
    required String openingAddressState,
  }) = EnterpriseInformationSuccess;

  factory EnterpriseInformation.fromJson(Map<String, dynamic> json) =>
      _$EnterpriseInformationFromJson(json);
}
