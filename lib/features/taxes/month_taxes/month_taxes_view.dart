import 'package:flutter/material.dart';

import '../../../models/tax.dart';
import '../../../shared/components/rounded_button.dart';
import '../../../shared/utils/gradients.dart';
import '../../../support/placeholders/empty_placeholder.dart';
import '../../../support/placeholders/loading_placeholder.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/styles/application_typography.dart';
import '../../../support/utils/localize.dart';
import '../components/month_tax_total/month_tax_total_view.dart';
import '../components/selectable_tax_item/selectable_tax_item_view.dart';
import '../components/tax_item/tax_item_view.dart';

abstract class MonthTaxesViewModelProtocol with ChangeNotifier {
  String get year;
  bool get isLoading;
  String get monthName;
  bool get isSelectable;
  Color get statusColor;
  bool get anyTaxHaveBeenSelected;
  List<TaxItemViewModelProtocol> get taxesViewModels;
  MonthTaxTotalViewModelProtocol get totalTaxesViewModel;
  MonthTaxTotalViewModelProtocol get totalWaitingViewModel;
  MonthTaxTotalViewModelProtocol get totalTaxesPaidViewModel;
  MonthTaxTotalViewModelProtocol get totalTaxesUnpaidViewModel;
  List<SelectableTaxItemViewModelProtocol> get selectableTaxesViewModels;

  Future<void> onRefresh();
  void didTapCancel();
  void didTapTax(Tax tax);
  void didTapUpdateStatus();
  void didTapMonthSelector();
  void didSelectTax(int taxId);
  void didTapSaveStatusUpdate();
}

class MonthTaxesView<ViewModel extends MonthTaxesViewModelProtocol> extends StatelessWidget {
  final ViewModel viewModel;

  const MonthTaxesView({Key key, @required this.viewModel}) : super(key: key);

  int get _taxItemCount {
    if (viewModel.isSelectable) return viewModel.selectableTaxesViewModels.length;

    return viewModel.taxesViewModels.length;
  }

  String get _updateTaxActionLabel {
    if (!viewModel.isSelectable) return Localize.instance.l10n.updatePaymentStatus;

    if (viewModel.anyTaxHaveBeenSelected) return Localize.instance.l10n.cancel;

    return Localize.instance.l10n.saveChanges;
  }

  void Function() get _updateTaxActionMethod {
    if (!viewModel.isSelectable) return viewModel.didTapUpdateStatus;

    if (viewModel.anyTaxHaveBeenSelected) return viewModel.didTapCancel;

    return viewModel.didTapSaveStatusUpdate;
  }

  Widget get _buttonTaxAction {
    if (viewModel.taxesViewModels.isEmpty) return Container();

    return RoundedButton(
      label: _updateTaxActionLabel,
      onPressed: _updateTaxActionMethod,
    );
  }

  Widget get _taxesListWidget {
    final l10n = Localize.instance.l10n;

    if (viewModel.taxesViewModels.isEmpty) return EmptyPlaceholder(message: l10n.emptyTaxesListMessage);

    return ListView.separated(
      itemCount: _taxItemCount,
      itemBuilder: _taxItemBuilder,
      separatorBuilder: _taxItemSeparatorBuilder,
    );
  }

  Widget get _iconButtonWidget {
    if (viewModel.isSelectable) return const SizedBox(width: 48);

    return IconButton(
      color: ApplicationColors.lightGray01,
      onPressed: viewModel.didTapMonthSelector,
      icon: const Icon(Icons.keyboard_arrow_down_rounded),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localize.instance.l10n;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(l10n.taxes),
        flexibleSpace: Container(decoration: CaveoGradients.baseGradient(context)),
      ),
      body: RefreshIndicator(
        onRefresh: viewModel.onRefresh,
        child: Stack(
          children: [
            ListView(
              physics: const AlwaysScrollableScrollPhysics(),
            ),
            AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                if (viewModel.isLoading) return const LoadingPlaceholder();

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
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
                          _iconButtonWidget,
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        height: 114,
                        padding: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: ApplicationColors.white,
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
                        ),
                      ),
                      const SizedBox(height: 16),
                      Expanded(child: _taxesListWidget),
                      const SizedBox(height: 16),
                      _buttonTaxAction,
                      const SizedBox(height: 24),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _taxItemBuilder(BuildContext context, int index) {
    if (viewModel.isSelectable) {
      final taxViewModel = viewModel.selectableTaxesViewModels.elementAt(index);
      return SelectableTaxItemView(viewModel: taxViewModel, onPressed: viewModel.didSelectTax);
    }

    final taxViewModel = viewModel.taxesViewModels.elementAt(index);
    return TaxItemView(viewModel: taxViewModel, onPressed: viewModel.didTapTax);
  }

  Widget _taxItemSeparatorBuilder(context, index) {
    return const Divider();
  }
}
