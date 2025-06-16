import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../legal_person/domain/models/legal_person.dart';
import 'onboarding_enums.dart';

part 'save_answers_request.freezed.dart';
part 'save_answers_request.g.dart';

@freezed
class SaveAnswersRequest with _$SaveAnswersRequest {
  const factory SaveAnswersRequest({
    @JsonKey(name: 'personal-information')
    PersonalInformation? personalInformation,
    @JsonKey(name: 'enterprise-information')
    EnterpriseInformation? enterpriseInformation,
    @JsonKey(name: 'face-recognition') FaceRecon? faceRecognition,
    required OpeningStep currentStep,
  }) = _SaveAnswersRequest;

  factory SaveAnswersRequest.fromJson(Map<String, dynamic> json) =>
      _$SaveAnswersRequestFromJson(json);
}

@freezed
sealed class FaceRecon with _$FaceRecon {
  const factory FaceRecon({required String key, required String sessionId}) =
      _FaceRecon;

  factory FaceRecon.fromJson(Map<String, dynamic> json) =>
      _$FaceReconFromJson(json);
}

@freezed
class PersonalInformation with _$PersonalInformation {
  const factory PersonalInformation({
    required String rg,
    required String cpf,
    required String birthDate,
    required String maritalStatus,
    required String motherName,
    required String placeOfBirth,
    required bool isPublicServant,
    required bool hasMei,
    required bool isPartner,
    required String? matrimonialRegime,
  }) = _PersonalInformation;

  factory PersonalInformation.fromJson(Map<String, dynamic> json) =>
      _$PersonalInformationFromJson(json);
}

@freezed
sealed class PlaceOfBirth with _$PlaceOfBirth {
  const factory PlaceOfBirth({
    required String state,
    required String city,
    required int cityId,
  }) = _PlaceOfBirth;

  factory PlaceOfBirth.fromJson(Map<String, dynamic> json) =>
      _$PlaceOfBirthFromJson(json);
}

@freezed
class EnterpriseInformation with _$EnterpriseInformation {
  const factory EnterpriseInformation({
    String? iptuFile,
    String? rentalContractFile,
    required Address address,
    required bool isVirtualOfficeOptant,
    required bool hasOtherPartners,
    required String tradingName,
  }) = _EnterpriseInformation;

  factory EnterpriseInformation.fromJson(Map<String, dynamic> json) =>
      _$EnterpriseInformationFromJson(json);
}

@freezed
class Address with _$Address {
  const factory Address({
    required String? city,
    required String? state,
    required String? street,
    required String? number,
    required String? neighborhood,
    required String? complement,
    required String? zipCode,
    required EnterprisePropertyType? addressType,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);
}
