import 'package:flutter/material.dart';

import '../../../models/tax.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../components/month_tax_total/month_tax_total_view.dart';
import '../components/tax_item/tax_item_view.dart';

abstract class MonthTaxesViewModelProtocol with ChangeNotifier {
  String get year;
  bool get isLoading;
  String get monthName;
  Color get statusColor;
  String get monthStatus;
  List<TaxItemViewModelProtocol> get taxesViewModels;
  MonthTaxTotalViewModelProtocol get totalTaxesViewModel;
  MonthTaxTotalViewModelProtocol get totalWaitingViewModel;
  MonthTaxTotalViewModelProtocol get totalTaxesPaidViewModel;
  MonthTaxTotalViewModelProtocol get totalTaxesUnpaidViewModel;

  void didTapTax(Tax tax);
  void didTapUpdateStatus();
  void didTapMonthSelector();
}

class MonthTaxesView<ViewModel extends MonthTaxesViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const MonthTaxesView({Key key, @required this.viewModel}) : super(key: key);

  Widget get _monthStatusWidget {
    if (viewModel.taxesViewModels.isEmpty) return Container();

    return Container(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 4),
      child: Text(
        viewModel.monthStatus,
        style: ApplicationTypography.segoeRegularWhite(13),
      ),
      decoration: BoxDecoration(
        color: viewModel.statusColor,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      backgroundColor: const Color.fromRGBO(248, 249, 249, 1),
      appBar: AppBar(
        centerTitle: true,
        title: Text(l10n.taxes),
        flexibleSpace: Container(decoration: CaveoGradients.baseGradient(context)),
      ),
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (_, __) {
          if (viewModel.isLoading) return const LoadingPlaceholder();

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(width: 48),
                    Text(
                      viewModel.monthName,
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
                _monthStatusWidget,
                const SizedBox(height: 16),
                Container(
                    height: 114,
                    padding: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.all(Radius.circular(6)),
                      border: Border.all(color: ApplicationColors.lightGray01.withOpacity(0.18)),
                    ),
                    child: Column(
                      children: [
                        MonthTaxTotalView(
                          label: l10n.totalTaxes,
                          color: ApplicationColors.darkGray,
                          viewModel: viewModel.totalTaxesViewModel,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            MonthTaxTotalView(
                              label: l10n.paid,
                              color: ApplicationColors.green,
                              viewModel: viewModel.totalTaxesPaidViewModel,
                            ),
                            MonthTaxTotalView(
                              label: l10n.open,
                              color: ApplicationColors.yellow,
                              viewModel: viewModel.totalTaxesUnpaidViewModel,
                            ),
                            MonthTaxTotalView(
                              label: l10n.waiting,
                              color: ApplicationColors.baseBlue02,
                              viewModel: viewModel.totalWaitingViewModel,
                            ),
                          ],
                        ),
                      ],
                    )),
                const SizedBox(height: 32),
                Expanded(
                  child: ListView.separated(
                    itemBuilder: _taxItemBuilder,
                    itemCount: viewModel.taxesViewModels.length,
                    separatorBuilder: (context, index) => const Divider(),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _taxItemBuilder(BuildContext context, int index) {
    final taxViewModel = viewModel.taxesViewModels.elementAt(index);

    return TaxItemView(viewModel: taxViewModel, onPressed: viewModel.didTapTax);
  }
}
