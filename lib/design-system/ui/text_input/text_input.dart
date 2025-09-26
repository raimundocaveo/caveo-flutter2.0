import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../tokens.dart';

abstract class TextInputWidget extends StatelessWidget {
  final String? label;
  final String? helperText;
  final Icon? leftIcon;
  final Icon? rightIcon;
  final bool disabled;
  final bool error;
  final String? errorText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;
  final String? hintText;
  final InputBorder? border;
  final bool loading;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedErrorBorder;
  final EdgeInsetsGeometry? contentPadding;
  final VoidCallback? onTapIcon;
  final EdgeInsetsGeometry? prefixIconPadding;
  final EdgeInsetsGeometry? suffixIconPadding;
  final VoidCallback? onTap;
  final List<TextInputFormatter> inputFormatters;
  final bool readonly;
  final TextInputType keyboardType;
  final FocusNode? focusNode;
  final bool isFocused;

  /// Returns the default border shape for this variant.
  @protected
  InputBorder getDefaultBorder();

  const TextInputWidget({
    super.key,
    this.label,
    this.helperText,
    this.leftIcon,
    this.rightIcon,
    this.disabled = false,
    this.error = false,
    this.errorText,
    this.controller,
    this.onChanged,
    this.validator,
    this.hintText,
    this.border,
    this.loading = false,
    this.enabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.focusedErrorBorder,
    this.contentPadding,
    this.onTapIcon,
    this.prefixIconPadding,
    this.suffixIconPadding,
    this.onTap,
    this.inputFormatters = const [],
    this.readonly = false,
    this.keyboardType = TextInputType.text,
    this.focusNode,
    this.isFocused = false,
  });

  String? _getErrorText() => error ? (errorText ?? 'Error') : null;

  Widget? _buildIcon(Icon? icon, bool isPrefix) {
    if (loading && !isPrefix) {
      return Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: SizedBox(
          height: 24,
          width: 24,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Tokens.colors.brand.s400,
          ),
        ),
      );
    }

    if (icon == null) return null;

    final Widget inner = onTapIcon != null
        ? IconButton(
            visualDensity: VisualDensity.compact,
            iconSize: 24,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: icon,
            onPressed: onTapIcon,
          )
        : icon;

    final padding = isPrefix
        ? (prefixIconPadding ?? EdgeInsets.zero)
        : (suffixIconPadding ?? EdgeInsets.zero);
    
    return Padding(padding: padding, child: inner);
  }

  Color _getBorderColor() {
    if (error) return Tokens.colors.error.s500;
    if (disabled) return Tokens.colors.neutral.s200;
    if (isFocused) return Tokens.colors.brand.s700;
    return Tokens.colors.neutral.s300;
  }

  @override
  Widget build(BuildContext context) {
    final baseBorder = border ?? getDefaultBorder();
    
    final resolvedEnabledBorder = enabledBorder ??
        baseBorder.copyWith(
          borderSide: BorderSide(color: _getBorderColor()),
        );
    
    final resolvedFocusedBorder = focusedBorder ??
        baseBorder.copyWith(
          borderSide: BorderSide(color: Tokens.colors.brand.s700),
        );
    
    final resolvedErrorBorder = errorBorder ??
        baseBorder.copyWith(
          borderSide: BorderSide(color: Tokens.colors.error.s500),
        );
    
    final resolvedFocusedErrorBorder = focusedErrorBorder ??
        baseBorder.copyWith(
          borderSide: BorderSide(color: Tokens.colors.error.s700),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          readOnly: readonly,
          inputFormatters: inputFormatters,
          onTap: onTap,
          controller: controller,
          keyboardType: keyboardType,
          focusNode: focusNode,
          enabled: !disabled,
          onChanged: onChanged,
          validator: validator,
          decoration: InputDecoration(
            enabled: !disabled,
            filled: disabled,
            fillColor: disabled
                ? Tokens.colors.neutral.s200
                : Tokens.colors.neutral.s50,
            contentPadding: contentPadding ??
                EdgeInsets.symmetric(vertical: Tokens.spacing.s16),
            hintStyle: Tokens.typography.heading02Regular.copyWith(
              color: Tokens.colors.neutral.s900.withOpacity(0.3),
            ),
            errorStyle: Tokens.typography.paragraph02Regular.copyWith(
              color: Tokens.colors.error.s500,
            ),
            prefixIconConstraints: const BoxConstraints(),
            suffixIconConstraints: const BoxConstraints(),
            labelText: label,
            hintText: hintText,
            errorText: _getErrorText(),
            prefixIcon: _buildIcon(leftIcon, true),
            suffixIcon: _buildIcon(rightIcon, false),
            border: baseBorder,
            enabledBorder: resolvedEnabledBorder,
            focusedBorder: resolvedFocusedBorder,
            disabledBorder: resolvedEnabledBorder,
            errorBorder: resolvedErrorBorder,
            focusedErrorBorder: resolvedFocusedErrorBorder,
          ),
        ),
        if (helperText != null) ...[
          SizedBox(height: Tokens.spacing.s4),
          Text(
            helperText!,
            style: Tokens.typography.paragraph02Regular.copyWith(
              color: Tokens.colors.neutral.s600,
            ),
          ),
        ],
      ],
    );
  }
}
