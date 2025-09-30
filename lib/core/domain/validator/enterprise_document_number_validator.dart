import 'package:lucid_validation/lucid_validation.dart';

class EnterpriseDocumentNumberValidator extends LucidValidator<String> {
  EnterpriseDocumentNumberValidator() {
    ruleFor((field) => field, key: 'cnpj').validCNPJ(
      message: 'CNPJ inválido',
    );
  }
}
