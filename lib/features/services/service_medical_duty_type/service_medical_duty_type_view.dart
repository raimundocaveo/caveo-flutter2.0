import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

abstract class ServiceDutyTypeViewModelProtocol with ChangeNotifier {
  Localization get l10n;

  void didTapService();
}

class ServiceDutyTypeView extends StatelessWidget {
  final ServiceDutyTypeViewModelProtocol viewModel;
  const ServiceDutyTypeView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: viewModel.l10n.homeViewServicesLabel,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              viewModel.l10n.serviceMedicalDutyTypeSelectServiceLabel,
              style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
            ),
            const SizedBox(height: 36),
            // _listServiceTypeDuty,
          ],
        ),
      ),
    );
  }

  // Widget get _listServiceTypeDuty {
  //   return ListView.builder(
  //     itemCount: ,
  //     itemBuilder: ServiceTypeCard(
  //       icon: Constants.icService24Hours,
  //       title: viewModel.l10n.serviceMedicalDutyType24HoursInputTitle,
  //       onTap: viewModel.didTapService,
  //     );

  //   );
  // }
}
