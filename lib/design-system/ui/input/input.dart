import 'package:flutter/material.dart';

import '../../tokens.dart';

class InputWidget extends StatefulWidget {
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

  const InputWidget({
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
  });

  @override
  State<InputWidget> createState() => _InputWidgetState();
}

class _InputWidgetState extends State<InputWidget> {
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
          style: theme.textTheme.bodyLarge?.copyWith(
            color: widget.disabled
                ? theme.disabledColor
                : theme.textTheme.bodyLarge?.color,
          ),
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hintText,
            helperText: widget.helperText,
            errorText: _getErrorText(),
            prefixIcon: _getPrefixIcon(),
            suffixIcon: _getSuffixIcon(),
            border: UnderlineInputBorder(
              borderSide: BorderSide(
                color: _getBorderColor(),
              ),
            ),
            enabledBorder: UnderlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: _getBorderColor(),
              ),
            ),
            focusedBorder: UnderlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Tokens.colors.brand.s700,
                width: 2,
              ),
            ),
            errorBorder: UnderlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Tokens.colors.error.s500,
              ),
            ),
            focusedErrorBorder: UnderlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Tokens.colors.error.s500,
                width: 2,
              ),
            ),
            // filled: true,
            // fillColor: widget.disabled
            //     ? theme.disabledColor.withOpacity(0.1)
            //     : Colors.transparent,
          ),
        ),
      ],
    );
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
}
