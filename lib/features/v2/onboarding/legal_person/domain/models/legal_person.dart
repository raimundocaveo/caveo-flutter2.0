import 'package:freezed_annotation/freezed_annotation.dart';

part 'legal_person.freezed.dart';
part 'legal_person.g.dart';

enum EnterpriseAddressType {
  virtualCaveo,
  physical,
}

@unfreezed
class LegalPerson with _$LegalPerson {
  factory LegalPerson({
    required EnterpriseAddress enterpriseOpeningAddress,
    required EnterpriseAddressType enterpriseAddressType,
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
class EnterpriseAddress with _$EnterpriseAddress {
  factory EnterpriseAddress({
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
