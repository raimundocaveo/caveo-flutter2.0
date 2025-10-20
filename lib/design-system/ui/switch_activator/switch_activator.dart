import 'package:flutter/material.dart';

import '../../tokens.dart';
import '../switch/custom_switch.dart';

class SwitchActivator extends StatelessWidget {
  const SwitchActivator({
    super.key,
    required this.title,
    this.onTap,
    required this.value,
    this.onChanged,
  });

  final String title;
  final VoidCallback? onTap;
  final bool value;
  final Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Tokens.spacing.s16,
        vertical: Tokens.spacing.s8,
      ),
      decoration: BoxDecoration(
        color: Tokens.colors.lightBackground.s500,
        borderRadius: BorderRadius.circular(Tokens.spacing.s8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: Tokens.typography.paragraph01Medium.copyWith(
                color: Tokens.colors.neutralDark.s600,
              )),
          CustomSwitch(
            value: value,
            onChanged: onChanged ?? (_) {},
          ),
        ],
      ),
    );
  }
}
