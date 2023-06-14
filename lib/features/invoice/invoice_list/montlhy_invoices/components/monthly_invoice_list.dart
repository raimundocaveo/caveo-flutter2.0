import 'package:flutter/material.dart';

import '../../../../../support/components/search_text_input.dart';
import '../../../../../support/styles/app_colors.dart';
import '../../../../../support/styles/app_fonts.dart';
import '../../../../../support/utils/localize.dart';
import 'monthly_invoice_item.dart';

class MonthlyInvoiceList extends StatelessWidget {
  List<MonthlyInvoiceItem> invoiceItems;
  final l10n = Localize.instance.l10n;

  MonthlyInvoiceList({
    super.key,
    required this.invoiceItems,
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
                const SizedBox(height: 40),
                SearchTextInput(
                  //TODO: pesquisar
                  onChanged: (_) {},
                  hintText: l10n.searchInvoiceNameInput,
                ),
                const SizedBox(height: 40),
                Text(
                  l10n.invoiceCountTotalLabel(invoiceItems.length.toString()),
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
                  child: invoiceItems[index],
                );
              },
              childCount: invoiceItems.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}
