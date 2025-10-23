import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'text_input.dart';

class OutlineTextInput extends TextInputWidget {
  OutlineTextInput({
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
    List<TextInputFormatter>? inputFormatters,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    int? maxLines,
    int? maxLength,
    int? minLines,
    bool autocorrect = false,
    final EdgeInsetsGeometry? contentPadding,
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
          keyboardType: keyboardType,
          maxLength: maxLength,
          maxLines: maxLines,
          minLines: minLines,
          focusNode: focusNode,
          autocorrect: autocorrect,
          prefixIconPadding: EdgeInsets.only(
            left: onTapIcon != null ? 0 : 12,
            right: onTapIcon != null ? 0 : 12,
          ),
          suffixIconPadding: EdgeInsets.only(
            left: onTapIcon != null ? 0 : 12,
            right: onTapIcon != null ? 0 : 12,
          ),
          inputFormatters: inputFormatters,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 16,
          ),
          obscureText: obscureText,
        );

  @override
  InputBorder getDefaultBorder() => OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      );
}
