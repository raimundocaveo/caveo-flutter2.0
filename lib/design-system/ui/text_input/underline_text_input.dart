import 'package:flutter/material.dart';

import 'text_input.dart';

class UnderlineTextInput extends TextInputWidget {
  UnderlineTextInput({
    super.key,
    super.label,
    super.hintText,
    super.rightIcon,
    super.leftIcon,
    super.disabled,
    super.helperText,
    super.loading,
    super.error,
    super.errorText,
    super.controller,
    super.onChanged,
    super.validator,
    super.onTapIcon,
    super.onTap,
    super.inputFormatters,
    super.readonly,
    super.obscureText,
    super.keyboardType,
    super.autocorrect,
    super.focusNode,
  }) : super(
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
          ),
          prefixIconPadding: EdgeInsets.only(
            right: onTapIcon != null ? 0 : 12,
          ),
          suffixIconPadding: EdgeInsets.only(
            left: onTapIcon != null ? 0 : 12,
          ),
        );

  @override
  InputBorder getDefaultBorder() => const UnderlineInputBorder();
}
