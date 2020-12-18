import 'package:caveo/shared/utils/cnpj.dart';
import 'package:caveo/shared/utils/cpf.dart';
import 'package:caveo/shared/utils/email_validator.dart';

class Validator {
  static bool isCNPJ(String value) {
    return CNPJ.isValid(value);
  }

  static bool isCPF(String value) {
    return CPF.isValid(value);
  }

  static bool isEmail(String email) {
    return EmailValidator.validate(email);
  }
}
