import '../../../models/graphic.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/extensions/double_formatter.dart';
import 'billing_chart_view.dart';

abstract class BillingChartViewModelDelegate {
  void didTapSectionChart(int index);
  void didTapDataPicker();
}

class BillingChartViewModel extends BillingChartViewModeProtocol {
  final BillingChart? currentData;

  final int currentSection;
  final List<bool> selectedCharts;
  final DateTime _startDate = DateTime.now();
  final List<BillingChart> graphicMonth;
  final BillingChartViewModelDelegate billingViewModelDelegate;

  BillingChartViewModel({
    required this.isVisible,
    required this.currentData,
    required this.selectedCharts,
    required this.graphicMonth,
    required this.currentSection,
    required this.billingViewModelDelegate,
  });

  @override
  final bool isVisible;

  @override
  List<BillingChart> get dataBilling => graphicMonth;

  @override
  BillingChart get currentInfo => currentData ?? graphicMonth.first;

  @override
  String get getAmount => dataBilling[currentSection].amount.toMoney();

  @override
  String get currentDate => DateFormatUtils.yM(_startDate.toIso8601String()) ?? '';

  @override
  bool get hasNotAmount => requestedBillingAmount == 0 && billedBillingAmount == 0;

  double get requestedBillingAmount => graphicMonth[0].amount;

  double get billedBillingAmount => graphicMonth[1].amount;

  @override
  void didTapDataPicker() {
    billingViewModelDelegate.didTapDataPicker();
  }

  @override
  void didTapSelectChart(int chartPosition) {
    billingViewModelDelegate.didTapSectionChart(chartPosition);
  }

  @override
  List<bool> get isSelectedCharts => selectedCharts;

  @override
  bool get isRequestedPosition => selectedCharts.first;
}
