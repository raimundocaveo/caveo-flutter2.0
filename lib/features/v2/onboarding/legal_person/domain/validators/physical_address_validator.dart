import 'package:lucid_validation/lucid_validation.dart';

import '../models/legal_person.dart';

class PhysicalAddressValidator extends LucidValidator<EnterpriseAddress> {
  PhysicalAddressValidator() {
    ruleFor((address) => address.zipCode, key: 'zipCode')
        .notEmpty(message: 'Campo obrigatório')
        .minLength(1, message: 'Campo obrigatório')
        .minLength(8, message: 'O CEP deve conter 8 dígitos');

    ruleFor((address) => address.street, key: 'street')
        .notEmpty(message: 'Campo obrigatório')
        .minLength(1, message: 'Campo obrigatório')
        .minLength(3, message: 'O endereço deve conter no mínimo 3 caracteres');

    ruleFor((address) => address.number, key: 'number')
        .notEmpty(message: 'Campo obrigatório')
        .minLength(1, message: 'O número deve conter no mínimo 1 digito');

    ruleFor((address) => address.neighborhood, key: 'neighborhood')
        .notEmpty(message: 'Campo obrigatório')
        .minLength(1, message: 'Campo obrigatório')
        .minLength(3, message: 'O bairro deve conter no mínimo 3 caracteres');

    ruleFor((address) => address.city, key: 'city')
        .notEmpty(message: 'Campo obrigatório')
        .minLength(1, message: 'Campo obrigatório')
        .minLength(3, message: 'A cidade deve conter no mínimo 3 caracteres');

    ruleFor((address) => address.state, key: 'state')
        .notEmpty(message: 'Campo obrigatório')
        .minLength(1, message: 'Campo obrigatório')
        .minLength(2, message: 'O estado deve conter no mínimo 2 caracteres');
  }
}
