import 'package:lucid_validation/lucid_validation.dart';

class PersonalTaxIdValidator extends LucidValidator<String> {
  PersonalTaxIdValidator() {
    ruleFor((field) => field, key: 'personal_tax_id').validCPF(
      message: 'CPF inválido',
    );
  }
}
