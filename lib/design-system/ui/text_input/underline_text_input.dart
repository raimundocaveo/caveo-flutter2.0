import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'text_input.dart';

class UnderlineTextInput extends TextInputWidget {
  UnderlineTextInput({
    Key? key,
    String? label,
    String? hintText,
    Icon? rightIcon,
    Icon? leftIcon,
    bool disabled = false,
    String? helperText,
    bool loading = false,
    bool error = false,
    String? errorText,
    TextEditingController? controller,
    ValueChanged<String>? onChanged,
    String? Function(String?)? validator,
    VoidCallback? onTapIcon,
    VoidCallback? onTap,
    List<TextInputFormatter>? inputFormatters,
    bool readonly = false,
    bool obscureText = false,
    keyboardType = TextInputType.text,
    bool autocorrect = false,
    FocusNode? focusNode,
  }) : super(
          key: key,
          label: label,
          hintText: hintText,
          rightIcon: rightIcon,
          leftIcon: leftIcon,
          disabled: disabled,
          helperText: helperText,
          error: error,
          errorText: errorText,
          loading: loading,
          controller: controller,
          onChanged: onChanged,
          validator: validator,
          onTapIcon: onTapIcon,
          onTap: onTap,
          readonly: readonly,
          inputFormatters: inputFormatters,
          autocorrect: autocorrect,
          obscureText: obscureText,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
          ),
          prefixIconPadding: EdgeInsets.only(
            right: onTapIcon != null ? 0 : 12,
          ),
          suffixIconPadding: EdgeInsets.only(
            left: onTapIcon != null ? 0 : 12,
          ),
          keyboardType: keyboardType,
          focusNode: focusNode,
        );

  @override
  InputBorder getDefaultBorder() => const UnderlineInputBorder();
}
