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
}
