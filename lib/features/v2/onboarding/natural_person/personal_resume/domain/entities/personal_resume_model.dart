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

enum MaritalStatus {
  single,
  married,
  divorced,
  separated,
  widowed,
}

extension MaritalStatusText on MaritalStatus {
  String get text {
    switch (this) {
      case MaritalStatus.single:
        return 'Solteira ou solteiro';
      case MaritalStatus.married:
        return 'Casada ou casado';
      case MaritalStatus.divorced:
        return 'Divorciada ou divorciado';
      case MaritalStatus.separated:
        return 'Separada ou separado judicialmente';
      case MaritalStatus.widowed:
        return 'Viúva ou viúvo';
    }
  }
}

enum MarriedStatusType {
  partialCommunityOfProperty,
  universalCommunityOfProperty,
  totalSeparationOfProperty,
}

extension MarriedStatusTypeText on MarriedStatusType {
  String get text {
    switch (this) {
      case MarriedStatusType.partialCommunityOfProperty:
        return 'Com comunhão parcial de bens';
      case MarriedStatusType.universalCommunityOfProperty:
        return 'Com comunhão universal de bens';
      case MarriedStatusType.totalSeparationOfProperty:
        return 'Com separação total de bens';
    }
  }
}

@freezed
sealed class PersonalResumeModelComplementaryData
    with _$PersonalResumeModelComplementaryData {
  const factory PersonalResumeModelComplementaryData({
    required String? birthOfDate,
    required MaritalStatus? maritalStatus,
    required String? montherName,
    MarriedStatusType? marriedStatus,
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
