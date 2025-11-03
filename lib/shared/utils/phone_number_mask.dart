import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../../support/utils/constants.dart';

class PhoneNumberMaskTextInputFormatter extends MaskTextInputFormatter {
  PhoneNumberMaskTextInputFormatter()
      : super(
          mask: Constants.landlinePhoneMask,
          filter: {'0': RegExp(r'[0-9]')},
          type: MaskAutoCompletionType.eager,
        );
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final mask = getMask();
    if (!oldValue.text.isNotEmpty) {
      return super.formatEditUpdate(oldValue, newValue);
    }

    final numbers = newValue.text.replaceAll(RegExp('[^0-9]'), '');

    final isLandlinePhone = numbers.length <= 10;
    if (isLandlinePhone) {
      updateMaskToLandline(mask);
    } else {
      if (mask != Constants.phoneNumberMask) {
        return updateMaskToCell(numbers, oldValue, newValue);
      }
    }

    return super.formatEditUpdate(oldValue, newValue);
  }

  TextEditingValue updateMaskToCell(
      String numbers, TextEditingValue oldValue, TextEditingValue newValue) {
    updateMask(mask: Constants.phoneNumberMask);
    final phoneMaskTextInputFormatter = MaskTextInputFormatter(
      mask: Constants.phoneNumberMask,
      filter: {'0': RegExp(r'[0-9]')},
    );
    final textWithNewMask = phoneMaskTextInputFormatter.maskText(numbers);
    return super.formatEditUpdate(
      oldValue,
      newValue.copyWith(text: textWithNewMask),
    );
  }

  void updateMaskToLandline(String? mask) {
    if (mask != Constants.landlinePhoneMask) {
      updateMask(mask: Constants.landlinePhoneMask);
    }
  }
}
