import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_fonts.dart';
import '../utils/event_trigger.dart';

class DefaultTooltip extends StatelessWidget {
  final bool isVisible;
  final String message;

  const DefaultTooltip({super.key, required this.isVisible, required this.message});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isVisible,
      child: Align(
        alignment: Alignment.topRight,
        child: Tooltip(
          message: message,
          preferBelow: true,
          verticalOffset: 20,
          textAlign: TextAlign.left,
          onTriggered: sendEventTooltip,
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.all(20),
          triggerMode: TooltipTriggerMode.tap,
          showDuration: const Duration(seconds: 3),
          textStyle: AppFonts.golosTextMedium(14, AppColors.white),
          decoration: const BoxDecoration(
            color: AppColors.darkGrey01,
            borderRadius: BorderRadius.all(Radius.circular(12)),
            boxShadow: [
              BoxShadow(
                blurRadius: 10.0,
                color: Colors.grey,
                offset: Offset(6.0, 6.0),
              ), //BoxShadow
            ],
          ),
          child: const Icon(
            Icons.info_outline,
            size: 20,
            color: AppColors.lightGrey,
          ),
        ),
      ),
    );
  }

  void sendEventTooltip() {
    EventTrigger.triggerEvent(event: Event.clicou_em_tooltip, parameters: {'mensagem': message});
  }
}
