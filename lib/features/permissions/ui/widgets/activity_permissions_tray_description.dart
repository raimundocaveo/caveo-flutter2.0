import 'package:flutter/material.dart';

import '../../../../design-system/tokens.dart';
import 'permissions_tray_description.dart';

class ActivityPermissionsTrayDescription extends StatelessWidget {
  const ActivityPermissionsTrayDescription({super.key});

  @override
  Widget build(BuildContext context) {

    return const PermissionsTrayDescription(
      firstText:
          'Abra as confirgurações, procure o app Caveo e ative a opção ',
      secondText: 'Acompanhamento de Atividade. ',
      thirdText:
          'Dessa forma, o aplicativo pode acompanhar suas atividades e entregar a experiência completa.',
    );
  }
}
