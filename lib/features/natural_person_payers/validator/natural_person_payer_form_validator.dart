import 'package:lucid_validation/lucid_validation.dart';

import '../domain/natural_person_payer_form_entity.dart';

class NaturalPersonPayerFormValidator
    extends LucidValidator<NaturalPersonPayerFormEntity> {
  NaturalPersonPayerFormValidator() {
    ruleFor((entity) => entity.name, key: 'name').notEmpty(
      message: 'Nome é obrigatório',
    );

    ruleFor((entity) => entity.taxId.value, key: 'taxId')
        .notEmpty(
          message: 'CPF é obrigatório',
        )
        .validCPF();

    ruleFor((entity) => entity.address.city, key: 'city').notEmpty(
      message: 'Cidade é obrigatória',
    );

    ruleFor((entity) => entity.address.state, key: 'state').notEmpty(
      message: 'Estado é obrigatório',
    );

    ruleFor((entity) => entity.address.street, key: 'street').notEmpty(
      message: 'Endereço é obrigatório',
    );

    ruleFor((entity) => entity.address.zipCode, key: 'zipCode')
        .notEmpty(message: 'CEP é obrigatório')
        .minLength(8, message: 'CEP deve ter 8 dígitos');

    ruleFor((entity) => entity.address.number, key: 'number').min(
      1,
      message: 'Número é obrigatório',
    );

    ruleFor((entity) => entity.address.neighborhood, key: 'neighborhood')
        .notEmpty(message: 'Bairro é obrigatório');
  }
}
