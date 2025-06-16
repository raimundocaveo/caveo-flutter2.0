import 'package:flutter/material.dart';

import '../../tokens.dart';

enum CheckboxSide {
  left,
  right,
}

class CheckboxWidget extends StatefulWidget {
  final bool isChecked;
  final CheckboxSide side;
  final String text;
  final Function(bool?)? onChanged;
  final bool disabled;
  final bool loading;

  const CheckboxWidget({
    super.key,
    required this.isChecked,
    this.side = CheckboxSide.left,
    required this.text,
    required this.onChanged,
    this.disabled = false,
    this.loading = false,
  });

  @override
  State<CheckboxWidget> createState() => _CheckboxWidgetState();
}

class _CheckboxWidgetState extends State<CheckboxWidget> {
  Color _getBorderColor() {
    if (widget.disabled) {
      return Tokens.colors.neutral.s200.withOpacity(0.3);
    }

    return widget.isChecked
        ? Tokens.colors.brandGreen.s600
        : Tokens.colors.neutral.s200;
  }

  Widget _buildCheckbox() {
    return Transform.scale(
      scale: 1,
      child: SizedBox(
        width: 20,
        height: 20,
        child: Checkbox(
          visualDensity: VisualDensity.compact,
          value: widget.disabled ? false : widget.isChecked,
          onChanged: widget.disabled ? null : widget.onChanged,
          activeColor: Tokens.colors.brandGreen.s600,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          side: BorderSide(
            color: _getBorderColor(),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      child: AbsorbPointer(
        absorbing: widget.disabled,
        child: InkWell(
          highlightColor: widget.disabled
              ? Colors.transparent
              : Tokens.colors.neutral.s200.withOpacity(0.3),
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            if (widget.disabled) return;
            widget.onChanged?.call(!widget.isChecked);
          },
          child: Container(
            constraints: const BoxConstraints(),
            padding: EdgeInsets.symmetric(
              vertical: Tokens.spacing.s16,
              horizontal: Tokens.spacing.s16,
            ),
            decoration: BoxDecoration(
              border: Border.all(
                color: _getBorderColor(),
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                if (widget.side == CheckboxSide.left) _buildCheckbox(),
                if (widget.side == CheckboxSide.left)
                  SizedBox(width: Tokens.spacing.s12),
                Expanded(
                  child: Text(
                    widget.text,
                    style: Tokens.typography.paragraph01Regular.copyWith(
                      color: Tokens.colors.neutral.s900
                          .withOpacity(widget.disabled ? 0.3 : 1),
                    ),
                  ),
                ),
                if (widget.side == CheckboxSide.right)
                  SizedBox(width: Tokens.spacing.s12),
                if (widget.side == CheckboxSide.right) _buildCheckbox(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
