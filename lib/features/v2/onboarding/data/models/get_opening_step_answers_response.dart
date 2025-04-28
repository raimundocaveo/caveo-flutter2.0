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
    required PersonalInformationDocuments personalInformationDocuments,
    required PersonalInformationComplementaryData
        personalInformationComplementaryData,
    required PersonalInformationProfessionalStatus
        personalInformationProfessionalStatus,
  }) = PersonalInformationSuccess;

  factory PersonalInformation.fromJson(Map<String, dynamic> json) =>
      _$PersonalInformationFromJson(json);
}

@freezed
sealed class PersonalInformationDocuments with _$PersonalInformationDocuments {
  const factory PersonalInformationDocuments({
    required String? rg,
    required String? cpf,
  }) = PersonalInformationDocumentsSuccess;

  factory PersonalInformationDocuments.fromJson(Map<String, dynamic> json) =>
      _$PersonalInformationDocumentsFromJson(json);
}

@freezed
sealed class PersonalInformationComplementaryData
    with _$PersonalInformationComplementaryData {
  const factory PersonalInformationComplementaryData({
    required String? birthOfDate,
    required String? maritalStatus,
    required String? montherName,
    required PersonalInformationAddress? address,
  }) = PersonalInformationComplementaryDataSuccess;

  factory PersonalInformationComplementaryData.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$PersonalInformationComplementaryDataFromJson(json);
}

@freezed
sealed class PersonalInformationAddress with _$PersonalInformationAddress {
  const factory PersonalInformationAddress({
    required String? city,
    required String? state,
  }) = PersonalInformationAddressSuccess;

  factory PersonalInformationAddress.fromJson(Map<String, dynamic> json) =>
      _$PersonalInformationAddressFromJson(json);
}

@freezed
sealed class PersonalInformationProfessionalStatus
    with _$PersonalInformationProfessionalStatus {
  const factory PersonalInformationProfessionalStatus({
    required bool isPublicServant,
    required bool hasMEI,
    required bool isPartner,
  }) = PersonalInformationProfessionalStatusSuccess;

  factory PersonalInformationProfessionalStatus.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$PersonalInformationProfessionalStatusFromJson(json);
}

@freezed
sealed class EnterpriseInformation with _$EnterpriseInformation {
  const factory EnterpriseInformation({
    required EnterpriseAddress enterpriseAddress,
  }) = EnterpriseInformationSuccess;

  factory EnterpriseInformation.fromJson(Map<String, dynamic> json) =>
      _$EnterpriseInformationFromJson(json);
}

@freezed
class EnterpriseAddress with _$EnterpriseAddress {
  factory EnterpriseAddress({
    required String street,
    required String number,
    required String neighborhood,
    required String city,
    required String state,
    required String zipCode,
  }) = _EnterpriseAddress;

  factory EnterpriseAddress.fromJson(Map<String, dynamic> json) =>
      _$EnterpriseAddressFromJson(json);
}
