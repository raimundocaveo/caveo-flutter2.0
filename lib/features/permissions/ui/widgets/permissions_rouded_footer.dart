import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../design-system/ui/rounded_footer/rounded_footer.dart';

class PermissionsRoundedFooter extends StatelessWidget {
  const PermissionsRoundedFooter(
      {super.key,
      required this.locationPermissionDisabled,
      required this.activityPermissionDisabled,
      required this.handlePermissionsCompleted});
  final bool locationPermissionDisabled;
  final bool activityPermissionDisabled;
  final VoidCallback handlePermissionsCompleted;

  @override
  Widget build(BuildContext context) {
    final isIos = (locationPermissionDisabled && activityPermissionDisabled);
    final allPermissionsGranted =
        Platform.isIOS ? isIos : locationPermissionDisabled;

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
