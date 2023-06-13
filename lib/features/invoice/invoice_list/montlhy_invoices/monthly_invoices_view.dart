import 'package:flutter/material.dart';

import '../../../../support/components/default_new_scaffold.dart';
import '../../../../support/components/search_text_input.dart';
import '../../../../support/styles/app_colors.dart';
import '../../../../support/styles/app_fonts.dart';
import '../../../../support/utils/constants.dart';
import '../../../../support/utils/localize.dart';
import 'components/monthly_invoice_item.dart';

abstract class MonthlyInvoicesViewModelProtocol with ChangeNotifier {
  String get firstDay;
  String get lastDay;
  String get month;
  String get year;

  void onChangedSearchInvoice(String search);
  void getInvoices();
}

class MonthlyInvoicesView extends StatelessWidget {
  final MonthlyInvoicesViewModelProtocol viewModel;
  final l10n = Localize.instance.l10n;

  MonthlyInvoicesView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return DefaultNewScaffold(
      title: l10n.invoicingTitle,
      subTitle: l10n.invoiceDateSubtitleLabel(viewModel.month, viewModel.year),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 40),
                      SearchTextInput(
                        onChanged: viewModel.onChangedSearchInvoice,
                        hintText: l10n.searchInvoiceNameInput,
                      ),
                      const SizedBox(height: 40),
                      Text(
                        'Total de faturas',
                        style: AppFonts.golosTextMedium(14, AppColors.grey),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: MonthlyInvoiceItem(
                          icon: Constants.icRequestedPath,
                          title: 'Hospital Monte Klimklim $index',
                          date: '15 de Julho, 2023',
                          value: '8.000,00',
                          jobLabel: '3 serviços',
                        ),
                      );
                    },
                    childCount: 10,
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
