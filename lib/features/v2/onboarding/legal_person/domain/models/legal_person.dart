import 'package:freezed_annotation/freezed_annotation.dart';

part 'legal_person.freezed.dart';
part 'legal_person.g.dart';

enum EnterpriseAddressType {
  virtualCaveo,
  physical,
}

@JsonEnum()
enum EnterprisePropertyType {
  @JsonValue('COMMERCIAL')
  commercial,

  @JsonValue('VIRTUAL_OFFICE')
  virtualOffice,

  @JsonValue('RESIDENTIAL')
  residential,
}

@unfreezed
sealed class LegalPerson with _$LegalPerson {
  factory LegalPerson({
    required EnterpriseAddress enterpriseOpeningAddress,
    required EnterpriseAddressType enterpriseAddressType,
    required EnterprisePropertyType enterprisePropertyType,
    required String enterpriseTradingName,
    required String enterpriseLegalName,
    required bool hasOtherPartners,
    required bool hasAcceptedVirtualAddressCaveo,
    required String iptuFile,
    required String rentalContractFile,
  }) = _LegalPerson;

  factory LegalPerson.fromJson(Map<String, dynamic> json) =>
      _$LegalPersonFromJson(json);
}

@unfreezed
sealed class EnterpriseAddress with _$EnterpriseAddress {
  factory EnterpriseAddress({
    required EnterprisePropertyType addressType,
    required bool isResidentialAvailable,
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
