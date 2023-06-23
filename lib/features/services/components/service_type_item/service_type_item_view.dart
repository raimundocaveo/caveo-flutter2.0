import 'package:flutter/material.dart';

import '../../../../shared/components/card_button.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';

abstract class ServiceTypeItemViewModelProtocol {
  String get monthAbbreviated;
  String get monthAndYearLabel;
  String get totalServices;
  String get firstDayOfMonthFormatted;
  String get lastDayOfMonthFormatted;
}

class ServiceTypeItemView extends StatelessWidget {
  final ServiceTypeItemViewModelProtocol viewModel;
  final void Function((String, String) dateOfService) didTapMonthServices;

  const ServiceTypeItemView({
    super.key,
    required this.viewModel,
    required this.didTapMonthServices,
  });

  @override
  Widget build(BuildContext context) {
    return CardButton(
      icon: Text(
        viewModel.monthAbbreviated,
        style: AppFonts.golosTextSemiBold(14, AppColors.baseBlue01),
      ),
      labelText: viewModel.monthAndYearLabel,
      subtitleText: viewModel.totalServices,
      subtitleColor: AppColors.grey,
      trailing: const Icon(
        Icons.chevron_right,
        color: AppColors.lightGrey04,
      ),
      onPressed: () {
        didTapMonthServices((
          viewModel.firstDayOfMonthFormatted,
          viewModel.lastDayOfMonthFormatted,
        ));
      },
    );
  }
}
