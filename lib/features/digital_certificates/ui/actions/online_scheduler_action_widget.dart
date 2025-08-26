import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import '../../../../design-system/ui/button.dart';

class SchedulerActionWidget extends StatelessWidget {
  final bool isDisabled;
  final bool isLoading;
  final bool isValid;
  final String text;
  final VoidCallback onSchedulePressed;
  final VoidCallback onEnterQueuePressed;

  const SchedulerActionWidget({
    super.key,
    required this.isDisabled,
    required this.isLoading,
    required this.isValid,
    required this.text,
    required this.onSchedulePressed,
    required this.onEnterQueuePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ButtonWidget(
          text: text,
          isDisabled: isDisabled || !isValid,
          isLoading: isLoading,
          onPressed: onSchedulePressed,
        ),
        SizedBox(height: Tokens.spacing.s16),
        ButtonWidget(
          text: 'Entrar na fila',
          onPressed: onEnterQueuePressed,
          variant: ButtonVariant.ghost,
        ),
      ],
    );
  }
}
