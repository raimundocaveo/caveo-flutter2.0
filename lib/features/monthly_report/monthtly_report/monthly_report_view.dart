import 'package:flutter/material.dart';

import '../../../support/components/list_view_item.dart';
import '../../../support/components/row_bottom.dart';
import '../../../support/row_card_item.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/constants.dart';
import '../componets/monthly_report_appbar.dart';

abstract class MonthlyReportViewModelProtocol extends ChangeNotifier {}

class MonthlyReportView<ViewModel extends MonthlyReportViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const MonthlyReportView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            collapsedHeight: 320,
            expandedHeight: 300,
            title: Text('Relatorio Mensal'),
            flexibleSpace: FlexibleSpaceBar(
              background: MonthlyReportAppBar(
                year: '2022',
                month: 'Janeiro',
                netRevenue: 'R\$ 15.237,89',
                bottomDescription: RowBottom(
                  trailing: 'Dividendos',
                  valueTrailing: 'R\$ 2.398,67',
                  leading: 'Pró-Labore',
                  valueLeading: 'R\$ 1.785,43',
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Row(
                    children: const [
                      RowCardItem(
                        iconPath: Constants.icSheetPaymentPath,
                        title: 'Receita',
                        value: '15k',
                        colorValue: ApplicationColors.green,
                      ),
                      RowCardItem(
                        title: 'Tributos totais',
                        value: '1.5k',
                        iconPath: Constants.icSheetBillPath,
                        colorValue: ApplicationColors.baseBlue02,
                      ),
                      RowCardItem(
                        title: 'Despesas',
                        value: '900',
                        iconPath: Constants.icExpensesPath,
                        colorValue: ApplicationColors.lightRed,
                      ),
                    ],
                  ),
                  ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 6,
                    separatorBuilder: (_, __) {
                      return const Divider();
                    },
                    itemBuilder: (_, index) {
                      return const ListViewItem(
                        title: 'Hospital 1',
                        subTitle: '5%',
                        value: '60000',
                      );
                    },
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
