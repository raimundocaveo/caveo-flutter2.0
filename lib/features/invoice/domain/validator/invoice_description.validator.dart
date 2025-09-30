import 'package:lucid_validation/lucid_validation.dart';

class InvoiceDescriptionValidator extends LucidValidator<String> {
  InvoiceDescriptionValidator() {
    ruleFor((description) => description, key: 'description')
        .notEmpty(message: 'Descrição não pode ser vazia')
        .must((value) => value.trim().isNotEmpty,
            'Descrição não pode conter apenas espaços', 'description_spaces')
        .minLength(1, message: 'Descrição deve ter pelo menos 1 caractere')
        .cascade(CascadeMode.stopOnFirstFailure);
  }
}
