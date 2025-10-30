import 'package:flutter/material.dart';

import '../../../support/components/default_new_scaffold.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';
import '../components/type_selector/type_selector_item_view.dart';

abstract class ServiceTypeViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  List<TypeSelectorItemViewModelProtocol> get typeSelectorItemViewModels;
}

class ServiceTypeView extends StatelessWidget {
  final ServiceTypeViewModelProtocol viewModel;

  const ServiceTypeView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: 'Agenda de plantões',
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: AnimatedBuilder(
          animation: viewModel,
          builder: (_, _) {
            if (viewModel.isLoading) return const LoadingPlaceholder();

            return CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverList(
                  delegate: SliverChildListDelegate([
                    Text(
                      l10n.serviceTypeSelectServiceLabel,
                      style: AppFonts.golosTextSemiBold(
                        16,
                        AppColors.darkGrey04,
                      ),
                    ),
                    const SizedBox(height: 36),
                  ]),
                ),
                SliverList.builder(
                  itemBuilder: (_, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: TypeSelectorItemView(
                        viewModel: viewModel.typeSelectorItemViewModels[index],
                      ),
                    );
                  },
                  itemCount: viewModel.typeSelectorItemViewModels.length,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
