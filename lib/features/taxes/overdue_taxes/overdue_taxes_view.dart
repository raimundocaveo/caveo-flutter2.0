import 'package:flutter/material.dart';

import '../../../shared/components/tax_item_card.dart';
import '../../../support/components/default_new_scaffold.dart';
import '../../../support/components/default_scroll_view.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/localize.dart';

abstract class OverdueTaxesViewModelProtocol with ChangeNotifier {
  bool get isLoading;
  String get totalOverdueTaxes;
  Future<void> onRefresh();
}

class OverdueTaxesView extends StatelessWidget {
  final OverdueTaxesViewModelProtocol viewModel;

  const OverdueTaxesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return DefaultNewScaffold(
      title: l10n.taxes,
      toolbarHeight: 120,
      body: RefreshIndicator(
        onRefresh: viewModel.onRefresh,
        child: DefaultScrollView(
          hasScrollBody: true,
          child: AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              if (viewModel.isLoading) return const LoadingPlaceholder();

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 42,
                ),
                child: Column(
                  children: [
                    Text(
                      'Tributos Vencidos',
                      style:
                          AppFonts.golosTextRegular(12, AppColors.lightGrey02),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      viewModel.totalOverdueTaxes,
                      style: AppFonts.golosTextRegular(28, AppColors.black),
                    ),
                    const SizedBox(height: 40),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Tributos Vencidos',
                              style: AppFonts.golosTextRegular(
                                  12, AppColors.darkGrey04)),
                          const SizedBox(height: 24),
                          const TaxItemCard(
                              title: 'INSS 12/2024',
                              value: 'R\$ 868,56',
                              status: 'Vencido',
                              deadline: '17/04/2023'),
                          const SizedBox(height: 12),
                          const TaxItemCard(
                              title: 'INSS 12/2024',
                              value: 'R\$ 868,56',
                              status: 'Vencido',
                              deadline: '17/04/2023'),
                          const SizedBox(height: 12),
                          const TaxItemCard(
                              title: 'INSS 12/2024',
                              value: 'R\$ 868,56',
                              status: 'Vencido',
                              deadline: '17/04/2023'),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _taxItemSeparatorBuilder(context, index) {
    return const Divider();
  }
}
