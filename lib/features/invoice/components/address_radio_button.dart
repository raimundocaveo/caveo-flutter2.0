import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';
import '../../../support/enums/address_mode.dart';
import '../../../support/extensions/widget_extension.dart';
import '../../../support/styles/app_colors.dart';

class AddressRadioButton extends StatelessWidget {
  final Widget child;
  final AddressMode radioValue;
  final AddressMode radioGroup;
  final void Function(AddressMode? addressMode) onTap;
  final bool disabled;

  const AddressRadioButton({
    super.key,
    required this.child,
    required this.radioGroup,
    required this.onTap,
    required this.radioValue,
    this.disabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: disabled ? null : () => onTap(radioValue),
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: disabled ? AppColors.lightGrey.withValues(alpha: 0.1) : Colors.transparent,
          border: disabled ? null : Border.all(color: _borderColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            child,
            const Spacer(),
            Radio<AddressMode>(
              value: radioValue,
              groupValue: radioGroup,
              onChanged: disabled ? null : onTap,
              activeColor: disabled
                  ? Tokens.colors.neutralDark.s100
                  : Tokens.colors.brand.s700,
            ).visibility(!disabled),
          ],
        ),
      ),
    );
  }

  Color get _borderColor {
  if (disabled) return AppColors.lightGrey.withValues(alpha: 0.3);
    
    return radioValue == radioGroup
        ? Tokens.colors.brand.s700
        : Tokens.colors.neutralDark.s100;
  }
}
