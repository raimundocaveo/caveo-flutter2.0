import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../components/service_type_card.dart';

abstract class ServiceTypeViewModelProtocol with ChangeNotifier {
  void didTapHealthInsurance();
  void didTapParticular();
  void didTapDuty();
  void didTapOthers();
}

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
                l10n.serviceTypeTitleSelectServiceLabel,
                style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
              ),
            ),
            const SizedBox(height: 36),
            ServiceTypeCard(
              icon: Constants.icServiceHealthInsurance,
              title: l10n.serviceTypeHealthInsuranceInputTitle,
              onTap: viewModel?.didTapHealthInsurance,
            ),
            const SizedBox(height: 16),
            ServiceTypeCard(
              icon: Constants.icServiceParticular,
              title: l10n.serviceTypeParticularInputTitle,
              onTap: viewModel?.didTapParticular,
            ),
            const SizedBox(height: 16),
            ServiceTypeCard(
              icon: Constants.icServiceDuty,
              title: l10n.serviceTypeDutyInputTitle,
              onTap: viewModel?.didTapDuty,
            ),
            const SizedBox(height: 16),
            ServiceTypeCard(
              icon: Constants.icServiceOthers,
              title: l10n.serviceTypeOthersInputTitle,
              onTap: viewModel?.didTapOthers,
            ),
          ],
        ),
      ),
    );
  }
}
