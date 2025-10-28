import 'package:flutter/material.dart';

import '../../../../design-system/ui/button.dart';

class WelcomeButton extends StatelessWidget {
  const WelcomeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ButtonWidget(
      onPressed: () {
        Navigator.pushNamed(context, '/login');
      },
      text: 'Começar agora',
      variant: ButtonVariant.secondary,
    );
  }
}
