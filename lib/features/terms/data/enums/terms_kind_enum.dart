import 'package:freezed_annotation/freezed_annotation.dart';

enum TermsKindEnum {
  @JsonValue('TERMS_OF_USE')
  termsOfUse,
  @JsonValue('PRIVACY_POLICY')
  privacyPolicy,
  @JsonValue('COOKIES_POLICY')
  cookiesPolicy,
  @JsonValue('SERVICE_POLICY')
  servicePolicy,
  @JsonValue('VIRTUAL_CONTRACT')
  virtualContract,
  @JsonValue('BANKING_TERMS')
  bankingTerms,
}

extension TermsKindEnumExtension on TermsKindEnum {
  String get serialized {
    switch (this) {
      case TermsKindEnum.termsOfUse:
        return 'TERMS_OF_USE';
      case TermsKindEnum.privacyPolicy:
        return 'PRIVACY_POLICY';
      case TermsKindEnum.cookiesPolicy:
        return 'COOKIES_POLICY';
      case TermsKindEnum.servicePolicy:
        return 'SERVICE_POLICY';
      case TermsKindEnum.virtualContract:
        return 'VIRTUAL_CONTRACT';
      case TermsKindEnum.bankingTerms:
        return 'BANKING_TERMS';
    }
  }
}
