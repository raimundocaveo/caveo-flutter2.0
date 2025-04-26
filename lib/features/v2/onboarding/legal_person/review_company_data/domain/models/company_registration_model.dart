import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../data/models/get_opening_cities_response.dart';

part 'company_registration_model.freezed.dart';

enum EnterpriseAddressType {
  virtualCaveo,
  physical,
}

@freezed
class CompanyRegistrationModel with _$CompanyRegistrationModel {
  const factory CompanyRegistrationModel({
    required String openingAddressState,
    required String enterpriseLegalName,
    required EnterpriseAddressType enterpriseAddressType,
    required bool hasOtherPartners,
    required bool hasConfirmedTerms,
    required List<OpeningCity> openingCities,
  }) = _CompanyRegistrationModel;
}
