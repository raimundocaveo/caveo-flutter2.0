import 'package:lucid_validation/lucid_validation.dart';

import '../dtos/credentials.dart';

class CredentialsValidator extends LucidValidator<Credentials> {
  CredentialsValidator() {
    ruleFor((c) => c.email, key: 'email')
        .notEmpty(message: 'E-mail é obrigatório')
        .matchesPattern(
          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
          message: 'E-mail inválido',
        );

    ruleFor((c) => c.password, key: 'password')
        .notEmpty(message: 'Senha é obrigatória');
  }
}
