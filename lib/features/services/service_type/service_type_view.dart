import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/card_service_type.dart';

abstract class ServiceTypeViewModelProtocol with ChangeNotifier {}

class ServiceTypeView extends StatelessWidget {
  final ServiceTypeViewModelProtocol? viewModel;
  final l10n = Localize.instance.l10n;

  ServiceTypeView({super.key, this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: l10n.homeViewServicesLabel,
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              child: Text(
                'Selecione o tipo de serviço',
                style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
              ),
            ),
            const SizedBox(height: 36),
            CardServiceType(
              icon: Constants.icServiceHealthInsurance,
              title: 'Convênio',
              onTap: () {},
            ),
            CardServiceType(
              icon: Constants.icServiceParticular,
              title: 'Particular',
              onTap: () {},
            ),
            CardServiceType(
              icon: Icons.add.toString(),
              title: 'Plantão',
              onTap: () {},
            ),
            CardServiceType(
              icon: Constants.icServiceOthers,
              title: 'Outros',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
