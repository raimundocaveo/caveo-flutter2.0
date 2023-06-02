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
    return replaceAll(RegExp(r'[^\d]+'), '');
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
}
