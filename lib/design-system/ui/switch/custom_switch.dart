import 'package:flutter/material.dart';

import '../../tokens.dart';

class CustomSwitch extends StatefulWidget {
  const CustomSwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final Function(bool) onChanged;

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  bool light = false;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: widget.value,
      activeColor: Tokens.colors.lightBackground.s50,
      activeTrackColor: Tokens.colors.brandGreen.s500,
      inactiveThumbColor: Tokens.colors.darkBackground.s500,
      inactiveTrackColor: Tokens.colors.lightBackground.s500,
      trackOutlineColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return Tokens.colors.brandGreen.s500;
        }
        return Tokens.colors.darkBackground.s500;
      }),
      onChanged: (value) {
        setState(() {
          light = value;
        });

        widget.onChanged(value);
      },
    );
  }
}
