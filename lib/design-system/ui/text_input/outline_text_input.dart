import 'package:flutter/material.dart';

import 'text_input.dart';

class OutlineTextInput extends TextInputWidget {
  OutlineTextInput({
    super.key,
    super.label,
    super.hintText,
    super.rightIcon,
    super.leftIcon,
    super.disabled,
    super.helperText,
    super.loading,
    super.errorText,
    super.controller,
    super.onChanged,
    super.validator,
    super.onTapIcon,
    super.inputFormatters,
    super.keyboardType,
    super.obscureText,
    super.maxLines,
    super.maxLength,
    super.minLines,
    super.contentPadding,
    super.focusNode,
  }) : super(
          prefixIconPadding: EdgeInsets.only(
            left: onTapIcon != null ? 0 : 12,
            right: onTapIcon != null ? 0 : 12,
          ),
          suffixIconPadding: EdgeInsets.only(
            left: onTapIcon != null ? 0 : 12,
            right: onTapIcon != null ? 0 : 12,
          ),
        );

  @override
  InputBorder getDefaultBorder() => OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      );
}
