import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../design-system/ui/rounded_footer/rounded_footer.dart';

class PermissionsRoundedFooter extends StatelessWidget {
  const PermissionsRoundedFooter(
      {super.key,
      required this.activityPermissionDisabled,
      required this.handlePermissionsCompleted});
  final bool activityPermissionDisabled;
  final VoidCallback handlePermissionsCompleted;

  @override
  Widget build(BuildContext context) {
    final isIos = (activityPermissionDisabled);
    final allPermissionsGranted =
        Platform.isIOS ? isIos : true;

    return RoundedFooter(
      onButtonPressed: () {
        if (allPermissionsGranted) {
          handlePermissionsCompleted();
        }
      },
      buttonText: 'Concluir',
      isButtonDisabled: allPermissionsGranted,
    );
  }
}
