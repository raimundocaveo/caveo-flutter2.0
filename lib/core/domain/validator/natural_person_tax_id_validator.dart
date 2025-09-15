import 'package:lucid_validation/lucid_validation.dart';

class NaturalPersonTaxIdValidator extends LucidValidator<String> {
  NaturalPersonTaxIdValidator() {
    ruleFor((field) => field, key: 'personal_tax_id').validCPF(
      message: 'CPF inválido',
    );
  }
}
