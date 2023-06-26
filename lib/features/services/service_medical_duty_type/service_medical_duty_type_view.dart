import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../components/type_selector/type_selector_item_view.dart';

abstract class ServiceDutyTypeViewModelProtocol with ChangeNotifier {
  Localization get l10n;
  List<TypeSelectorItemViewModelProtocol> get typeSelectorItemViewModels;

  bool get isLoading;
}

class ServiceDutyTypeView extends StatelessWidget {
  final ServiceDutyTypeViewModelProtocol viewModel;
  const ServiceDutyTypeView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: viewModel.l10n.homeViewServicesLabel,
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  viewModel.l10n.serviceMedicalDutyTypeSelectServiceLabel,
                  style: AppFonts.golosTextSemiBold(16, AppColors.darkGrey04),
                ),
                const SizedBox(height: 36),
                Expanded(
                  child: ListView.builder(
                    itemCount: viewModel.typeSelectorItemViewModels.length,
                    itemBuilder: (_, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: TypeSelectorItemView(
                          viewModel: viewModel.typeSelectorItemViewModels[index],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
