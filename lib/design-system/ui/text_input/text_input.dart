import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../tokens.dart';

abstract class TextInputWidget extends StatefulWidget {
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
  final List<TextInputFormatter>? inputFormatters;
  final bool readonly;
  final TextInputType keyboardType;
  final bool autocorrect;
  final bool obscureText;
  final FocusNode? focusNode;
  final int? maxLines;
  final int? maxLength;
  final int? minLines;

  /// Returns the default border shape for this variant.
  @protected
  InputBorder getDefaultBorder();

  const TextInputWidget({
    Key? key,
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
    this.autocorrect = true,
    this.inputFormatters = const [],
    this.readonly = false,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.maxLines,
    this.maxLength,
    this.minLines,
    this.focusNode,
  }) : super(key: key);

  @override
  State<TextInputWidget> createState() => _TextInputWidgetState();
}

class _TextInputWidgetState extends State<TextInputWidget> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();

    super.dispose();
  }

  String? _getErrorText() =>
      widget.error ? (widget.errorText ?? 'Error') : null;

  Widget? _buildIcon(Icon? icon, bool isPrefix) {
    if (widget.loading && !isPrefix) {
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

    final inner = widget.onTapIcon != null
        ? IconButton(
            visualDensity: VisualDensity.compact,
            iconSize: 24,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: icon,
            onPressed: widget.onTapIcon,
          )
        : icon;

    final padding = isPrefix
        ? (widget.prefixIconPadding ?? EdgeInsets.zero)
        : (widget.suffixIconPadding ?? EdgeInsets.zero);
    return Padding(padding: padding, child: inner);
  }

  Color _getBorderColor() {
    if (widget.error) return Tokens.colors.error.s500;
    if (widget.disabled) return Tokens.colors.neutral.s200;

    return Tokens.colors.neutral.s300;
  }

  @override
  Widget build(BuildContext context) {
    final baseBorder = widget.border ?? widget.getDefaultBorder();
    final enabledBorder = widget.enabledBorder ??
        baseBorder.copyWith(
          borderSide: BorderSide(color: _getBorderColor()),
        );
    final focusedBorder = widget.focusedBorder ??
        baseBorder.copyWith(
          borderSide: BorderSide(color: Tokens.colors.brand.s700),
        );
    final errorBorder = widget.errorBorder ??
        baseBorder.copyWith(
          borderSide: BorderSide(color: Tokens.colors.error.s500),
        );
    final focusedErrorBorder = widget.focusedErrorBorder ??
        baseBorder.copyWith(
          borderSide: BorderSide(color: Tokens.colors.error.s700),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          autocorrect: widget.autocorrect,
          minLines: widget.minLines,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          readOnly: widget.readonly,
          inputFormatters: widget.inputFormatters,
          onTap: widget.onTap,
          controller: _controller,
          keyboardType: widget.keyboardType,
          focusNode: widget.focusNode,
          enabled: !widget.disabled,
          onChanged: widget.onChanged,
          validator: widget.validator,
          obscureText: widget.obscureText,
          decoration: InputDecoration(
            enabled: !widget.disabled,
            filled: widget.disabled,
            fillColor: widget.disabled
                ? Tokens.colors.neutral.s200
                : Tokens.colors.neutral.s50,
            contentPadding: widget.contentPadding ??
                EdgeInsets.symmetric(vertical: Tokens.spacing.s16),
            hintStyle: Tokens.typography.heading02Regular.copyWith(
              color: Tokens.colors.neutral.s900.withOpacity(0.3),
            ),
            errorStyle: Tokens.typography.paragraph02Regular.copyWith(
              color: Tokens.colors.error.s500,
            ),
            prefixIconConstraints: const BoxConstraints(),
            suffixIconConstraints: const BoxConstraints(),
            labelText: widget.label,
            hintText: widget.hintText,
            errorText: _getErrorText(),
            prefixIcon: _buildIcon(widget.leftIcon, true),
            suffixIcon: _buildIcon(widget.rightIcon, false),
            border: baseBorder,
            focusColor: Tokens.colors.brand.s700,
            enabledBorder: enabledBorder,
            focusedBorder: focusedBorder,
            disabledBorder: enabledBorder,
            errorBorder: errorBorder,
            labelStyle: Tokens.typography.paragraph02Regular.copyWith(
              color: widget.disabled
                  ? Tokens.colors.neutral.s500
                  : Tokens.colors.neutralDark.s500,
            ),
            focusedErrorBorder: focusedErrorBorder,
          ),
        ),
        if (widget.helperText != null) ...[
          SizedBox(height: Tokens.spacing.s4),
          Text(
            widget.helperText!,
            style: Tokens.typography.paragraph02Regular.copyWith(
              color: Tokens.colors.neutral.s600,
            ),
          ),
        ],
      ],
    );
  }
}
