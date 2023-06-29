import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/enums/color_bank.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

abstract class SelectColorMedicalDutyViewModelProtocol with ChangeNotifier {
  Localization get l10n;
  List<SelectTagColor> get colorBank;

  void didTapServiceSummary(String color);
}

class SelectColorMedicalDutyView extends StatelessWidget {
  final SelectColorMedicalDutyViewModelProtocol viewModel;

  const SelectColorMedicalDutyView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: viewModel.l10n.homeViewServicesLabel,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                child: Text(
                  viewModel.l10n.serviceSelectColorLabel,
                  style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: viewModel.colorBank.length,
                  itemBuilder: (_, index) {
                    return InkWell(
                      onTap: () => viewModel.didTapServiceSummary(viewModel.colorBank[index].color),
                      child: Container(
                        height: 44,
                        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                        padding: const EdgeInsets.only(left: 16, top: 12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: Color(int.parse(viewModel.colorBank[index].color)),
                        ),
                        child: Text(
                          viewModel.colorBank[index].nameColor,
                          style: AppFonts.golosTextMedium(14, AppColors.white),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
