import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../components/type_selector/type_selector_item_view.dart';

abstract class ServiceDutyTypeViewModelProtocol with ChangeNotifier {
  List<TypeSelectorItemViewModelProtocol> get typeSelectorItemViewModels;

  bool get isLoading;
}

class ServiceDutyTypeView extends StatelessWidget {
  final ServiceDutyTypeViewModelProtocol viewModel;

  const ServiceDutyTypeView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: 'Agenda de plantões',
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, _) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.serviceMedicalDutyTypeSelectServiceLabel,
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
                          viewModel:
                              viewModel.typeSelectorItemViewModels[index],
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
