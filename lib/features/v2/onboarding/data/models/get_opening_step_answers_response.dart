import 'package:freezed_annotation/freezed_annotation.dart';

import '../../legal_person/domain/models/legal_person.dart';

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
    required String? rg,
    required String? cpf,
    required String? birthDate,
    required String? maritalStatus,
    required String? motherName,
    required String? placeOfBirth,
    required bool isPublicServant,
    required bool hasMei,
    required bool isPartner,
  }) = PersonalInformationSuccess;

  factory PersonalInformation.fromJson(Map<String, dynamic> json) =>
      _$PersonalInformationFromJson(json);
}

@freezed
sealed class PersonalInformationAddress with _$PersonalInformationAddress {
  const factory PersonalInformationAddress({
    required String? state,
    required String? city,
  }) = PersonalInformationAddressSuccess;

  factory PersonalInformationAddress.fromJson(Map<String, dynamic> json) =>
      _$PersonalInformationAddressFromJson(json);
}

@freezed
sealed class EnterpriseInformation with _$EnterpriseInformation {
  const factory EnterpriseInformation({
    required EnterpriseAddress? address,
    required bool isVirtualOfficeOptant,
    required String? iptuFile,
    required String? rentalContractFile,
  }) = EnterpriseInformationSuccess;

  factory EnterpriseInformation.fromJson(Map<String, dynamic> json) =>
      _$EnterpriseInformationFromJson(json);
}

@freezed
sealed class EnterpriseAddress with _$EnterpriseAddress {
  factory EnterpriseAddress({
    required EnterprisePropertyType? addressType,
    required String? street,
    required String? number,
    required String? neighborhood,
    required String? city,
    required String? state,
    required String? zipCode,
    required String? complement,
  }) = _EnterpriseAddress;

  factory EnterpriseAddress.fromJson(Map<String, dynamic> json) =>
      _$EnterpriseAddressFromJson(json);
}
