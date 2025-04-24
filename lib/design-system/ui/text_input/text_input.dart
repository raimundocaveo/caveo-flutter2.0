import 'package:flutter/material.dart';

import '../../tokens.dart';

class TextInputWidget extends StatefulWidget {
  final String? label;
  final String? helperText;
  final IconData? leftIcon;
  final IconData? rightIcon;
  final bool disabled;
  final bool error;
  final String? errorText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String? Function(String?)? validator;
  final String? hintText;
  final InputBorder? border;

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
    this.border = const UnderlineInputBorder(),
  });

  @override
  State<TextInputWidget> createState() => _TextInputWidgetState();
}

class _TextInputWidgetState extends State<TextInputWidget> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode = FocusNode();
    _focusNode.addListener(_handleFocusChange);
  }

  void _handleFocusChange() {
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  String? _getErrorText() =>
      widget.error ? (widget.errorText ?? 'Error') : null;

  Icon? _getSuffixIcon() {
    return widget.rightIcon != null
        ? Icon(
            widget.rightIcon,
            color: _getIconColor(),
          )
        : null;
  }

  Icon? _getPrefixIcon() {
    return widget.leftIcon != null
        ? Icon(
            widget.leftIcon,
            color: _getIconColor(),
          )
        : null;
  }

  Color _getBorderColor() {
    if (widget.error) return Tokens.colors.error.s500;
    if (widget.disabled) return Tokens.colors.neutral.s200;
    if (_isFocused) return Tokens.colors.brand.s700;
    return Tokens.colors.neutral.s300;
  }

  Color _getIconColor() {
    if (widget.disabled) return Tokens.colors.neutral.s200;

    return Tokens.colors.neutral.s300;
  }

  InputBorder _getBorder() {
    if (widget.border is UnderlineInputBorder) {
      return UnderlineInputBorder(
        borderRadius: const BorderRadius.all(
          Radius.circular(8),
        ),
        borderSide: BorderSide(
          color: _getBorderColor(),
        ),
      );
    }
    return OutlineInputBorder(
      borderRadius: const BorderRadius.all(
        Radius.circular(8),
      ),
      borderSide: BorderSide(
        color: _getBorderColor(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          controller: _controller,
          focusNode: _focusNode,
          enabled: !widget.disabled,
          onChanged: widget.onChanged,
          validator: widget.validator,
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hintText,
            helperText: widget.helperText,
            errorText: _getErrorText(),
            prefixIcon: _getPrefixIcon(),
            suffixIcon: _getSuffixIcon(),
            border: UnderlineInputBorder(
              borderRadius: const BorderRadius.all(
                Radius.circular(8),
              ),
              borderSide: BorderSide(
                color: _getBorderColor(),
              ),
            ),
            enabledBorder: _getBorder(),
            focusedBorder: _getBorder().copyWith(
              borderSide: BorderSide(
                color: Tokens.colors.brand.s700,
                width: 2,
              ),
            ),
            errorBorder: _getBorder().copyWith(
              borderSide: BorderSide(
                color: Tokens.colors.error.s500,
              ),
            ),
            focusedErrorBorder: _getBorder().copyWith(
              borderSide: BorderSide(
                color: Tokens.colors.error.s500,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
