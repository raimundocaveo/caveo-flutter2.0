import 'package:flutter/material.dart';

import '../../../support/enums/address_mode.dart';
import '../../../support/styles/app_colors.dart';

class AddressRadioButton extends StatelessWidget {
  final Widget child;
  final AddressMode radioValue;
  final AddressMode radioGroup;
  final void Function(AddressMode? addressMode) onTap;

  const AddressRadioButton({
    super.key,
    required this.child,
    required this.radioGroup,
    required this.onTap,
    required this.radioValue,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(radioValue),
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: _borderColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            child,
            const Spacer(),
            Radio<AddressMode>(
              value: radioValue,
              groupValue: radioGroup,
              onChanged: onTap,
            )
          ],
        ),
      ),
    );
  }

  Color get _borderColor {
    if (radioValue == radioGroup) return AppColors.blue.withOpacity(0.7);

    return AppColors.lightGrey.withOpacity(0.3);
  }
}
