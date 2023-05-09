import '../../../models/graphic.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/extensions/double_formatter.dart';
import 'billing_chart_view.dart';

abstract class BillingChartViewModelDelegate {
  void didTapSectionChart(int index);
  void didTapDataPicker();
}

class BillingChartViewModel extends BillingChartViewModeProtocol {
  BillingChart? _currentData;
  List<bool> _isSelectedCharts = [true, false];

  final int currentSection;
  final DateTime _startDate = DateTime.now();
  final List<BillingChart> graphicMonth;
  final BillingChartViewModelDelegate billingViewModelDelegate;

  BillingChartViewModel({
    required this.isVisible,
    required this.graphicMonth,
    required this.currentSection,
    required this.billingViewModelDelegate,
  });

  @override
  final bool isVisible;

  @override
  List<BillingChart> get dataBilling => graphicMonth;

  @override
  BillingChart get currentInfo => _currentData ?? graphicMonth[1];

  @override
  String get getAmount {
    return _currentData?.amount.toMoney() ?? graphicMonth[currentSection].amount.toMoney();
  }

  @override
  String get currentDate => DateFormatUtils.yM(_startDate.toIso8601String()) ?? '';

  @override
  bool get hasNotAmount => requestedBillingAmount == 0 && billedBillingAmount == 0;

  double get requestedBillingAmount => graphicMonth[0].amount;

  double get billedBillingAmount => graphicMonth[1].amount;

  @override
  void updateLabelSectionChart(int index) {
    _currentData = graphicMonth[index];

    billingViewModelDelegate.didTapSectionChart(index);
  }

  @override
  void didTapDataPicker() {
    billingViewModelDelegate.didTapDataPicker();
  }

  @override
  void didTapSelectChart(int chartPosition) {
    //_isSelectedCharts = _isSelectedCharts.reversed.toList();
    // updateLabelSectionChart(chartPosition);
    if (chartPosition == 0) {
      _isSelectedCharts = [true, false];
    } else {
      _isSelectedCharts = [false, true];
    }

    // _isSelectedCharts.clear();

    // _isSelectedCharts.addAll(_isSelectedCharts.reversed.toList());
    billingViewModelDelegate.didTapSectionChart(chartPosition);

    print(isSelectedCharts);
  }

  @override
  List<bool> get isSelectedCharts => _isSelectedCharts;
}
