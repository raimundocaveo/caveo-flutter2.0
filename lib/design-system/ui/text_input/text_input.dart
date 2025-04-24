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
  final bool loading;

  const TextInputWidget({
    super.key,
    this.label,
    this.helperText,
    this.leftIcon,
    this.rightIcon,
    this.disabled = false,
    this.error = false,
    this.loading = false,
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

  String? _getErrorText() => widget.error ? (widget.errorText ?? 'Erro') : null;

  Icon? _getSuffixIcon() {
    if (widget.rightIcon == null) return null;

    return Icon(
      size: 24,
      widget.rightIcon,
      color: _getIconColor(),
    );
  }

  SizedBox? _getLoadingIcon() {
    if (!widget.loading) return null;

    return SizedBox(
      height: 24,
      width: 24,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        color: Tokens.colors.brand.s400,
      ),
    );
  }

  Icon? _getPrefixIcon() {
    if (widget.leftIcon == null) return null;

    return Icon(
      size: 24,
      widget.leftIcon,
      color: _getIconColor(),
    );
  }

  Color _getBorderColor() {
    if (widget.error) return Tokens.colors.error.s500;
    if (widget.disabled) return Tokens.colors.neutral.s200;
    if (_isFocused) return Tokens.colors.brand.s700;
    return Tokens.colors.neutral.s300;
  }

  Color _getIconColor() {
    if (widget.disabled) return Tokens.colors.neutral.s400.withOpacity(0.3);

    return Tokens.colors.neutral.s400;
  }

  InputBorder _getBorder() {
    if (widget.border is UnderlineInputBorder) {
      return UnderlineInputBorder(
        borderSide: BorderSide(
          color: _getBorderColor(),
        ),
      );
    }
    return OutlineInputBorder(
      borderRadius: BorderRadius.all(
        Radius.circular(Tokens.spacing.s8),
      ),
      borderSide: BorderSide(
        color: _getBorderColor(),
      ),
    );
  }

  Widget? _renderIcon(Icon? icon) {
    if (widget.loading) return _getLoadingIcon();

    if (icon == null) return null;
    return icon;
  }

  Padding? _renderSuffixIcon() {
    return widget.rightIcon != null
        ? Padding(
            padding: EdgeInsets.only(
              left: Tokens.spacing.s8,
            ),
            child: _renderIcon(
              _getSuffixIcon(),
            ),
          )
        : null;
  }

  Padding? _renderPrefixIcon() {
    return widget.leftIcon != null
        ? Padding(
            padding: EdgeInsets.only(
              right: Tokens.spacing.s8,
            ),
            child: _getPrefixIcon(),
          )
        : null;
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
            contentPadding: EdgeInsets.symmetric(
              vertical: Tokens.spacing.s16,
            ),
            hintStyle: Tokens.typography.heading02Regular.copyWith(
              color: Tokens.colors.neutral.s900.withOpacity(
                widget.disabled ? 0.3 : 1,
              ),
            ),
            helperStyle: Tokens.typography.paragraph02Regular.copyWith(
              color: Tokens.colors.neutral.s600,
            ),
            errorStyle: Tokens.typography.paragraph02Regular.copyWith(
              color: Tokens.colors.error.s500,
            ),
            prefixStyle: TextStyle(
              color: _getIconColor(),
            ),
            suffixStyle: TextStyle(
              color: _getIconColor(),
            ),
            prefixIconConstraints: const BoxConstraints(),
            suffixIconConstraints: const BoxConstraints(),
            labelText: widget.label,
            hintText: widget.hintText,
            helperText: widget.helperText,
            errorText: _getErrorText(),
            prefixIcon: _renderPrefixIcon(),
            suffixIcon: _renderSuffixIcon(),
            border: _getBorder(),
            enabledBorder: _getBorder(),
            focusedBorder: _getBorder(),
            errorBorder: _getBorder(),
            focusedErrorBorder: _getBorder(),
          ),
        ),
      ],
    );
  }
}
