import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import 'constants.dart';

class MaskFormatters {
  static MaskTextInputFormatter cpfMask = MaskTextInputFormatter(
    mask: Constants.cpfMask,
    filter: {'0': RegExp(r'[0-9]')},
  );

  static MaskTextInputFormatter zipCodeMask = MaskTextInputFormatter(
    mask: Constants.zipCodeMask,
    filter: {'0': RegExp(r'[0-9]')},
  );

  static MaskTextInputFormatter phoneNumberMask = MaskTextInputFormatter(
    mask: Constants.phoneNumberMask,
    filter: {'0': RegExp(r'[0-9]')},
  );

  static MaskTextInputFormatter landlinePhoneMask = MaskTextInputFormatter(
    mask: Constants.landlinePhoneMask,
    filter: {'0': RegExp(r'[0-9]')},
  );

  static MaskTextInputFormatter companyNumberMask = MaskTextInputFormatter(
    mask: Constants.cnpjMask,
    filter: {'0': RegExp(r'[0-9]')},
  );

  static MaskTextInputFormatter cnpjFormatter = MaskTextInputFormatter(
    mask: Constants.cnpjMask,
    filter: {'0': RegExp(r'[0-9]')},
  );

  final moneyFormatter = MaskTextInputFormatter(
    mask: 'R\$ ###.###.###,##',
    filter: {"#": RegExp(r'[0-9]')},
  );
}
