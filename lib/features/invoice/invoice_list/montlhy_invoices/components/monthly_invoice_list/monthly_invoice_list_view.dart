import 'package:flutter/material.dart';

import '../../../../../../support/components/search_text_input.dart';
import '../../../../../../support/placeholders/text_placeholder.dart';
import '../../../../../../support/styles/app_colors.dart';
import '../../../../../../support/styles/app_fonts.dart';
import '../../../../../../support/utils/localize.dart';
import '../monthly_invoice_item.dart';

abstract class MonthlyInvoiceListViewModelProtocol with ChangeNotifier {
  List<MonthlyInvoiceItem> get invoiceItems;

  void didChangeSearchText(String text);
}

class MonthlyInvoiceList extends StatelessWidget {
  final MonthlyInvoiceListViewModelProtocol viewModel;
  final l10n = Localize.instance.l10n;

  MonthlyInvoiceList({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchTextInput(
                  onChanged: viewModel.didChangeSearchText,
                  hintText: l10n.searchInvoiceNameInput,
                ),
                const SizedBox(height: 40),
                Text(
                  l10n.invoiceCountTotalLabel(viewModel.invoiceItems.length.toString()),
                  style: AppFonts.golosTextMedium(14, AppColors.grey),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
          AnimatedBuilder(
            animation: viewModel,
            builder: ((_, __) {
              if (viewModel.invoiceItems.isEmpty) {
                return SliverToBoxAdapter(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 84),
                      TextPlaceholder(
                        title: l10n.emptyInvoiceListTitle,
                        message: '',
                      ),
                    ],
                  ),
                );
              }

              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (_, index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: viewModel.invoiceItems[index],
                    );
                  },
                  childCount: viewModel.invoiceItems.length,
                ),
              );
            }),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}
