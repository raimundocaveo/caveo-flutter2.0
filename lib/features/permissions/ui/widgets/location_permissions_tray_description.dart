import 'package:flutter/material.dart';

import 'permissions_tray_description.dart';

class LocationPermissionsTrayDescription extends StatelessWidget {
  const LocationPermissionsTrayDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return const PermissionsTrayDescription(
      firstText:
          'No seu celular, abra as Configurações e procure pelo app Caveo. Toque nele e ',
      secondText: 'ative a opção Localização. ',
      thirdText: 'Assim, o app consegue usar sua posição para funcionar do jeito certo.',
    );
  }
}
