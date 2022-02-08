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

  static bool isPhoneNumber(String phone) {
    RegExp phoneRegex = new RegExp(
        r"^\(?(?:[14689][1-9]|2[12478]|3[1234578]|5[1345]|7[134579])\)? ?(?:[2-8]|9[1-9])[0-9]{3}\-?[0-9]{4}$");
    return phoneRegex.hasMatch(phone);
  }
}
