import 'package:flutter/material.dart';

import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../components/month_tax_total/month_tax_total_view.dart';
import '../components/tax_item/tax_item_view.dart';

abstract class MonthTaxesViewModelProtocol with ChangeNotifier {
  String get year;
  String get month;
  String get monthStatus;
  List<TaxItemViewModelProtocol> get taxViewModels;
  MonthTaxTotalViewModelProtocol get totalTaxesViewModel;
  MonthTaxTotalViewModelProtocol get totalTaxesPaidViewModel;
  MonthTaxTotalViewModelProtocol get totalTaxesUnpaidViewModel;

  void didTapUpdateStatus();
  void didTapMonthSelector();
}

class MonthTaxesView<ViewModel extends MonthTaxesViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const MonthTaxesView({Key key, @required this.viewModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(248, 249, 249, 1),
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Tributos'),
        flexibleSpace: Container(decoration: CaveoGradients.baseGradient(context)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: 48),
                Text(
                  viewModel.month,
                  style: ApplicationTypography.poppinsSemiBoldDarkGray(20),
                ),
                const SizedBox(width: 4),
                Text(
                  viewModel.year,
                  style: ApplicationTypography.poppinsRegularDarkGray(20),
                ),
                IconButton(
                  color: ApplicationColors.lightGray01,
                  onPressed: viewModel.didTapMonthSelector,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 4),
              child: Text(
                viewModel.monthStatus,
                style: ApplicationTypography.segoeRegularWhite(13),
              ),
              decoration: const BoxDecoration(
                color: ApplicationColors.green,
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.all(Radius.circular(6)),
                border: Border.all(color: ApplicationColors.lightGray01.withOpacity(0.18)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  MonthTaxTotalView(
                    label: 'Pago',
                    color: ApplicationColors.green,
                    viewModel: viewModel.totalTaxesPaidViewModel,
                  ),
                  MonthTaxTotalView(
                    label: 'Pendente',
                    color: ApplicationColors.lightRed,
                    viewModel: viewModel.totalTaxesUnpaidViewModel,
                  ),
                  MonthTaxTotalView(
                    label: 'Tributos totais',
                    color: ApplicationColors.darkGray,
                    viewModel: viewModel.totalTaxesViewModel,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Expanded(
              child: ListView.separated(
                itemBuilder: _taxItemBuilder,
                itemCount: viewModel.taxViewModels.length,
                separatorBuilder: (context, index) => const Divider(),
              ),
            ),
            RoundedButton(
              label: 'Atualizar status',
              onPressed: viewModel.didTapUpdateStatus,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _taxItemBuilder(BuildContext context, int index) {
    final taxViewModel = viewModel.taxViewModels.elementAt(index);

    return TaxItemView(viewModel: taxViewModel);
  }
}
