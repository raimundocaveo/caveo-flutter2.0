import '../utils/localize.dart';

extension StringValidations on String {
  bool get isEmail {
    const emailRegEx = '[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}';

    return contains(RegExp(emailRegEx));
  }

  bool get isNumeric {
    return double.tryParse(this) != null;
  }

  String? zipCodeValidation() {
    final l10n = Localize.instance.l10n;

    if (isEmpty) {
      return l10n.stringValidationsInformCepInputError;
    } else if (length < 9) {
      return l10n.stringValidationsInformAValidCepInputError;
    }
  }

  bool get isPhoneNumber {
    final phoneRegex =
        RegExp(r'^\(?(?:[14689][1-9]|2[12478]|3[1234578]|5[1345]|7[134579])\)? ?(?:[2-8]|9[1-9])[0-9]{3}\-?[0-9]{4}$');
    return phoneRegex.hasMatch(this);
  }

  String get removeSpecialCharacters {
    return replaceAll(RegExp(r'[^A-Za-z0-9]'), '');
  }

  bool get isValidCpf {
    final cleanedCpf = replaceAll(RegExp(r'[^\d]'), '');
    if (cleanedCpf.length != 11) {
      return false;
    }
    if (RegExp(r'^(\d)\1*$').hasMatch(cleanedCpf)) {
      return false;
    }
    final separetedDigits = cleanedCpf.split('').map(int.parse).toList();
    final firstValidatorDigit = _calculateVerifierDigit(separetedDigits.sublist(0, 9));
    final secondValidatorDigit = _calculateVerifierDigit(separetedDigits.sublist(0, 9) + [firstValidatorDigit]);
    return firstValidatorDigit == separetedDigits[9] && secondValidatorDigit == separetedDigits[10];
  }

  int _calculateVerifierDigit(List<int> digits) {
    final length = digits.length + 1;
    final sum = digits.asMap().entries.fold(
      0,
      (prev, digit) {
        return prev + digit.value * (length - digit.key);
      },
    );
    final remainder = sum % 11;
    return remainder < 2 ? 0 : 11 - remainder;
  }

  bool get isValidCnpj {
    final numbers = replaceAll(RegExp(r'[^0-9]'), '');

    if (numbers.length != 14) return false;

    if (RegExp(r'^(\d)\1*$').hasMatch(numbers)) return false;

    final cnpjDigits = numbers.split('').map((String d) => int.parse(d)).toList();

    var calcFirstCheckDigit = 0;
    var j = 0;
    for (var i in Iterable<int>.generate(12, (i) => i < 4 ? 5 - i : 13 - i)) {
      calcFirstCheckDigit += cnpjDigits[j++] * i;
    }
    calcFirstCheckDigit %= 11;
    final firstCheckDigit = calcFirstCheckDigit < 2 ? 0 : 11 - calcFirstCheckDigit;

    if (cnpjDigits[12] != firstCheckDigit) return false;

    var calcSecondCheckDigit = 0;
    j = 0;
    for (var i in Iterable<int>.generate(13, (i) => i < 5 ? 6 - i : 14 - i)) {
      calcSecondCheckDigit += cnpjDigits[j++] * i;
    }
    calcSecondCheckDigit %= 11;
    final secondCheckDigit = calcSecondCheckDigit < 2 ? 0 : 11 - calcSecondCheckDigit;

    if (cnpjDigits[13] != secondCheckDigit) return false;

    return true;
  }
}

extension NullableStringValidations on String? {
  bool isNullOrEmpty() => this == '' || this == null;
}
