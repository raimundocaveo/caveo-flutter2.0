import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';

class HeaderBackgroundWidget extends StatelessWidget {
  final List<Widget> children;
  const HeaderBackgroundWidget({
    super.key,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          constraints: const BoxConstraints(
            minHeight: 300,
          ),
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: const [0.0, 0.5, 1.0],
              colors: [
                Tokens.colors.brand.s900,
                Tokens.colors.brand.s700,
                Tokens.colors.brand.s500,
              ],
            ),
          ),
          child: Column(children: [...children]),
        ),
      ],
    );
  }
}
