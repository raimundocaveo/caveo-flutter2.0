import 'package:freezed_annotation/freezed_annotation.dart';

part 'review_company_model.freezed.dart';

enum EnterpriseAddressType {
  virtualCaveo,
  physical,
}

@freezed
class ReviewCompanyModel with _$ReviewCompanyModel {
  const factory ReviewCompanyModel({
    required String openingAddressState,
    required String enterpriseLegalName,
    required EnterpriseAddressType enterpriseAddressType,
    required bool hasOtherPartners,
    required bool hasConfirmedTerms,
  }) = _ReviewCompanyModel;
}
