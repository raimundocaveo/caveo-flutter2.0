import 'package:flutter/material.dart';

import '../../tokens.dart';

class CustomSwitch extends StatelessWidget {
  const CustomSwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      activeThumbColor: Tokens.colors.lightBackground.s50,
      activeTrackColor: Tokens.colors.brandGreen.s500,
      inactiveThumbColor: Tokens.colors.darkBackground.s500,
      inactiveTrackColor: Tokens.colors.lightBackground.s500,
      trackOutlineColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Tokens.colors.brandGreen.s500;
        }
        return Tokens.colors.darkBackground.s500;
      }),
      onChanged: onChanged,
    );
  }
}
