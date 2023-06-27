import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../../invoice/components/description_tile.dart';

abstract class ServiceDescriptionViewModelProtocol with ChangeNotifier {
  String get serviceDate;
  String get clientName;
}

class ServiceDescriptionView extends StatelessWidget {
  final ServiceDescriptionViewModelProtocol viewModel;

  const ServiceDescriptionView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: 'Serviço',
      body: Column(
        children: [
          Text(
            'Qual o serviço?',
            style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
          ),
          DescriptionTile(
            title: viewModel.clientName,
            iconPath: Constants.icCompanyPath,
          ),
        ],
      ),
    );
  }
}
