extension StringValidations on String {
  bool get isEmail {
    const emailRegEx = '[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}';

    return contains(RegExp(emailRegEx));
  }

  bool get isNumeric {
    return double.tryParse(this) != null;
  }

  bool get isPhoneNumber {
    final phoneRegex =
        RegExp(r'^\(?(?:[14689][1-9]|2[12478]|3[1234578]|5[1345]|7[134579])\)? ?(?:[2-8]|9[1-9])[0-9]{3}\-?[0-9]{4}$');
    return phoneRegex.hasMatch(this);
  }

  String get removeSpecialCharacters {
    return replaceAll(RegExp(r'[^\d]+'), '');
  }

  bool get isValidCpf {
    final cpf = replaceAll(RegExp(r'[^\d]'), '');
    if (cpf.length != 11) {
      return false;
    }
    if (RegExp(r'^(\d)\1*$').hasMatch(cpf)) {
      return false;
    }
    final digits = cpf.split('').map(int.parse).toList();
    final verifyDigit1 = _calculateVerifierDigit(digits.sublist(0, 9));
    final verifyDigit2 = _calculateVerifierDigit(digits.sublist(0, 9) + [verifyDigit1]);
    return verifyDigit1 == digits[9] && verifyDigit2 == digits[10];
  }

  int _calculateVerifierDigit(List<int> digits) {
    final length = digits.length + 1;
    final sum = digits.asMap().entries.fold(0, (prev, digit) => prev + digit.value * (length - digit.key));
    final remainder = sum % 11;
    return remainder < 2 ? 0 : 11 - remainder;
  }
}
