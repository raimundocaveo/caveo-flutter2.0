import 'package:flutter/material.dart';

import '../../../../design-system/ui/button.dart';

class EnterQueueActionWidget extends StatelessWidget {
  final bool isDisabled;
  final bool isLoading;
  final VoidCallback onEnterQueuePressed;

  const EnterQueueActionWidget({
    super.key,
    required this.isDisabled,
    required this.isLoading,
    required this.onEnterQueuePressed,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonWidget(
      text: 'Entrar na fila',
      isDisabled: isDisabled,
      isLoading: isLoading,
      onPressed: onEnterQueuePressed,
    );
  }
}
