import '../../../models/graphic.dart';
import '../../../support/extensions/double_formatter.dart';
import 'billing_chart_view.dart';

abstract class BillingChartViewModelDelegate {
  void didTapSectionChart(int index);
}

class BillingChartViewModel extends BillingChartViewModeProtocol {
  final BillingChart? currentData;

  final int currentSection;
  final List<bool> selectedCharts;
  final BillingChartViewModelDelegate billingViewModelDelegate;

  @override
  final bool userHasActiveBankingAccount;

  @override
  final double balance;

  @override
  final double totalIssuedInvoices;

  BillingChartViewModel({
    required this.isVisible,
    required this.currentData,
    required this.selectedCharts,
    required this.currentSection,
    required this.billingViewModelDelegate,
    required this.balance,
    required this.totalIssuedInvoices,
    required this.userHasActiveBankingAccount
  });

  @override
  final bool isVisible;

  @override
  String get getAmount => isRequestedPosition ? balance.toMoney() : totalIssuedInvoices.toMoney();

  @override
  bool get hasNotAmount => balance == 0 && totalIssuedInvoices == 0;

  @override
  void didTapSelectChart(int chartPosition) {
    billingViewModelDelegate.didTapSectionChart(chartPosition);
  }

  @override
  List<bool> get isSelectedCharts => selectedCharts;

  @override
  bool get isRequestedPosition => currentSection == 0;
}
