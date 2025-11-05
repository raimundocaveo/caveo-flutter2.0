// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_resume_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PersonalResumeModelSuccess _$PersonalResumeModelSuccessFromJson(
  Map<String, dynamic> json,
) => PersonalResumeModelSuccess(
  name: json['name'] as String,
  personalResumeModelDocuments: PersonalResumeModelDocuments.fromJson(
    json['personalResumeModelDocuments'] as Map<String, dynamic>,
  ),
  personalResumeModelComplementaryData:
      PersonalResumeModelComplementaryData.fromJson(
        json['personalResumeModelComplementaryData'] as Map<String, dynamic>,
      ),
  personalInformationProfessionalStatus:
      PersonalInformationProfessionalStatus.fromJson(
        json['personalInformationProfessionalStatus'] as Map<String, dynamic>,
      ),
);

Map<String, dynamic> _$PersonalResumeModelSuccessToJson(
  PersonalResumeModelSuccess instance,
) => <String, dynamic>{
  'name': instance.name,
  'personalResumeModelDocuments': instance.personalResumeModelDocuments,
  'personalResumeModelComplementaryData':
      instance.personalResumeModelComplementaryData,
  'personalInformationProfessionalStatus':
      instance.personalInformationProfessionalStatus,
};

PersonalResumeModelDocumentsSuccess
_$PersonalResumeModelDocumentsSuccessFromJson(Map<String, dynamic> json) =>
    PersonalResumeModelDocumentsSuccess(
      rg: json['rg'] as String?,
      cpf: json['cpf'] as String?,
    );

Map<String, dynamic> _$PersonalResumeModelDocumentsSuccessToJson(
  PersonalResumeModelDocumentsSuccess instance,
) => <String, dynamic>{'rg': instance.rg, 'cpf': instance.cpf};

PersonalResumeModelComplementaryDataSuccess
_$PersonalResumeModelComplementaryDataSuccessFromJson(
  Map<String, dynamic> json,
) => PersonalResumeModelComplementaryDataSuccess(
  birthOfDate: json['birthOfDate'] as String?,
  maritalStatus: $enumDecodeNullable(
    _$MaritalStatusEnumMap,
    json['maritalStatus'],
  ),
  montherName: json['montherName'] as String?,
  marriedStatus: $enumDecodeNullable(
    _$MarriedStatusTypeEnumMap,
    json['marriedStatus'],
  ),
  address: json['address'] == null
      ? null
      : PersonalResumeModelAddress.fromJson(
          json['address'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$PersonalResumeModelComplementaryDataSuccessToJson(
  PersonalResumeModelComplementaryDataSuccess instance,
) => <String, dynamic>{
  'birthOfDate': instance.birthOfDate,
  'maritalStatus': _$MaritalStatusEnumMap[instance.maritalStatus],
  'montherName': instance.montherName,
  'marriedStatus': _$MarriedStatusTypeEnumMap[instance.marriedStatus],
  'address': instance.address,
};

const _$MaritalStatusEnumMap = {
  MaritalStatus.single: 'single',
  MaritalStatus.married: 'married',
  MaritalStatus.divorced: 'divorced',
  MaritalStatus.separated: 'separated',
  MaritalStatus.widowed: 'widowed',
};

const _$MarriedStatusTypeEnumMap = {
  MarriedStatusType.partialCommunityOfProperty: 'partialCommunityOfProperty',
  MarriedStatusType.universalCommunityOfProperty:
      'universalCommunityOfProperty',
  MarriedStatusType.totalSeparationOfProperty: 'totalSeparationOfProperty',
};

PersonalResumeModelAddressSuccess _$PersonalResumeModelAddressSuccessFromJson(
  Map<String, dynamic> json,
) => PersonalResumeModelAddressSuccess(
  city: json['city'] as String?,
  state: json['state'] as String?,
);

Map<String, dynamic> _$PersonalResumeModelAddressSuccessToJson(
  PersonalResumeModelAddressSuccess instance,
) => <String, dynamic>{'city': instance.city, 'state': instance.state};

PersonalInformationProfessionalStatusSuccess
_$PersonalInformationProfessionalStatusSuccessFromJson(
  Map<String, dynamic> json,
) => PersonalInformationProfessionalStatusSuccess(
  isPublicServant: json['isPublicServant'] as bool,
  hasMEI: json['hasMEI'] as bool,
  isPartner: json['isPartner'] as bool,
);

Map<String, dynamic> _$PersonalInformationProfessionalStatusSuccessToJson(
  PersonalInformationProfessionalStatusSuccess instance,
) => <String, dynamic>{
  'isPublicServant': instance.isPublicServant,
  'hasMEI': instance.hasMEI,
  'isPartner': instance.isPartner,
};
