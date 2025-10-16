import 'package:lucid_validation/lucid_validation.dart';

import '../dtos/change_password.dart';

class ChangePasswordValidator extends LucidValidator<ChangePassword> {
  ChangePasswordValidator() {
    ruleFor((entity) => entity.newPassword, key: 'newPassword')
        .notEmpty(message: 'Senha é obrigatória')
        .minLength(8, message: 'Ter no mínimo 8 caracteres')
        .mustHaveNumber(message: 'Ter ao menos um número')
        .mustHaveUppercase(message: 'Ter ao menos uma letra maiúscula')
        .mustHaveLowercase(message: 'Ter ao menos uma letra minúscula')
        .mustHaveSpecialCharacter(message: 'Ter ao menos um caracter especial');

    ruleFor((entity) => entity.confirmPassword, key: 'confirmPassword')
        .notEmpty(message: 'Senha é obrigatória')
        .equalTo((entity) => entity.newPassword,
            message: 'As senhas não são iguais');

    ruleFor((entity) => entity.otpCode, key: 'otpCode')
        .notEmpty(message: 'Senha temporária é obrigatória');
  }
}
