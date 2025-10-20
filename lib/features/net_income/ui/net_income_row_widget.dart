import 'package:flutter/material.dart';

import '../../../design-system/tokens.dart';

class NetIncomeRowWidget extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;
  const NetIncomeRowWidget({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  State<NetIncomeRowWidget> createState() => _NetIncomeRowWidgetState();
}

class _NetIncomeRowWidgetState extends State<NetIncomeRowWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(vertical: Tokens.spacing.s8),
        child: Row(
          children: [
            Icon(widget.icon, color: Tokens.colors.neutral.s400),
            SizedBox(width: Tokens.spacing.s8),
            Expanded(
              child: Text(
                widget.label,
                style: Tokens.typography.paragraph01Regular.copyWith(
                  color: Tokens.colors.neutral.s500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              widget.value,
              style: Tokens.typography.paragraph01Medium.copyWith(
                color: Tokens.colors.neutral.s500,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ],
        ));
  }
}
