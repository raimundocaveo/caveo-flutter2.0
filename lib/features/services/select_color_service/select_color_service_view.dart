import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/enums/color_bank.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';

abstract class SelectColorServiceViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  Localization get l10n;
  List<ColorBank> get colorBank;

  void didTapServiceSummary(String color);
}

class SelectColorServiceView extends StatelessWidget {
  final SelectColorServiceViewModelProtocol viewModel;

  const SelectColorServiceView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: viewModel.l10n.homeViewServicesLabel,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          // if (viewModel.isLoading) return const LoadingPlaceholder();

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
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 8),
                        child: Card(
                          elevation: 0,
                          color: Color(int.parse(viewModel.colorBank[index].color)),
                          child: SizedBox(
                            height: 50,
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    viewModel.colorBank[index].nameColor,
                                    style: AppFonts.golosTextMedium(14, AppColors.white),
                                  ),
                                ),
                              ],
                            ),
                          ),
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
