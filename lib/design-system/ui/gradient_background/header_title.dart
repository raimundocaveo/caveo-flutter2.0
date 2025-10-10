import 'package:flutter/material.dart';

import '../../tokens.dart';

class HeaderTitle extends StatelessWidget {
  const HeaderTitle({super.key, required this.title, required this.titleColor});

  final String title;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    return Text(title,
        style: Tokens.typography.display01SemiBold
            .copyWith(color: titleColor ?? Tokens.colors.neutralDark.s500));
  }
}
