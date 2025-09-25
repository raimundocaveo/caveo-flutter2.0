import 'package:flutter/material.dart';

import '../../tokens.dart';
import '../switch/custom_switch.dart';

class SwitchActivator extends StatefulWidget {
  const SwitchActivator({super.key, required this.title});

  final String title;

  @override
  State<SwitchActivator> createState() => _SwitchActivatorState();
}

class _SwitchActivatorState extends State<SwitchActivator> {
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
          Text(widget.title,
              style: Tokens.typography.paragraph01Medium.copyWith(
                color: Tokens.colors.neutralDark.s600,
              )),
          CustomSwitch(
            value: false,
            onChanged: (value) {
              setState(() {
                value = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
