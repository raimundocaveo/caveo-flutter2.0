import 'package:freezed_annotation/freezed_annotation.dart';

part 'personal_resume_model.freezed.dart';
part 'personal_resume_model.g.dart';

@freezed
sealed class PersonalResumeModel with _$PersonalResumeModel {
  const factory PersonalResumeModel({
    required String name,
    required PersonalResumeModelDocuments personalResumeModelDocuments,
    required PersonalResumeModelComplementaryData
        personalResumeModelComplementaryData,
    required PersonalInformationProfessionalStatus
        personalInformationProfessionalStatus,
  }) = PersonalResumeModelSuccess;

  factory PersonalResumeModel.fromJson(Map<String, dynamic> json) =>
      _$PersonalResumeModelFromJson(json);
}

@freezed
sealed class PersonalResumeModelDocuments with _$PersonalResumeModelDocuments {
  const factory PersonalResumeModelDocuments({
    required String? rg,
    required String? cpf,
  }) = PersonalResumeModelDocumentsSuccess;

  factory PersonalResumeModelDocuments.fromJson(Map<String, dynamic> json) =>
      _$PersonalResumeModelDocumentsFromJson(json);
}

@freezed
sealed class PersonalResumeModelComplementaryData
    with _$PersonalResumeModelComplementaryData {
  const factory PersonalResumeModelComplementaryData({
    required String? birthOfDate,
    required String? maritalStatus,
    required String? montherName,
    required PersonalResumeModelAddress? address,
  }) = PersonalResumeModelComplementaryDataSuccess;

  factory PersonalResumeModelComplementaryData.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$PersonalResumeModelComplementaryDataFromJson(json);
}

@freezed
sealed class PersonalResumeModelAddress with _$PersonalResumeModelAddress {
  const factory PersonalResumeModelAddress({
    required String? city,
    required String? state,
  }) = PersonalResumeModelAddressSuccess;

  factory PersonalResumeModelAddress.fromJson(Map<String, dynamic> json) =>
      _$PersonalResumeModelAddressFromJson(json);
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
