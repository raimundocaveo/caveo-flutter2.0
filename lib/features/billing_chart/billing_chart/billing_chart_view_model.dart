import '../../../models/graphic.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/utils/event_trigger.dart';
import '../uses_case/billing_chart_use_case.dart';
import 'billing_chart_view_controller.dart';

class BillingChartViewModel extends BillingChartProtocol {
  bool _isLoading = false;
  bool _isVisible = true;
  BillingChart? _currentData;
  int _currentIndexSection = 1;
  List<BillingChart>? _graphicMonth;
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now();
  final BillingChartUseCaseProtocol useCase;

  BillingChartViewModel({required this.useCase});

  @override
  List<BillingChart> get dataBilling => _graphicMonth!;

  @override
  BillingChart get currentInfo => _currentData ?? _graphicMonth![1];

  @override
  bool get isVisible => _isVisible;

  @override
  String get getAmount {
    return _currentData?.amount.toMoney() ?? _graphicMonth![1].amount.toMoney();
  }

  @override
  String get currentDate => DateFormatUtils.yM(_startDate.toIso8601String())!;

  @override
  void refresh() {
    EventTrigger.triggerEvent(event: Event.atualizou_grafico);
    getInvoicing();
  }

  @override
  bool isLoading() {
    return _isLoading;
  }

  double get requestedBillingAmount => _graphicMonth![0].amount;

  double get billedBillingAmount => _graphicMonth![1].amount;

  @override
  bool get hasNotAmount => requestedBillingAmount == 0 && billedBillingAmount == 0;

  @override
  void getInvoicing({DateTime? startDateInvoice, DateTime? endDateInvoice}) {
    startDateInvoice ??= DateTime(DateTime.now().year, DateTime.now().month);
    endDateInvoice ??= DateTime(DateTime.now().year, DateTime.now().month + 1, 0);

    _endDate = endDateInvoice;
    _startDate = startDateInvoice;

    _changeLoadingStatus(true);
    useCase.execute(
      endDate: endDateInvoice.yyyyMMdd(),
      startDate: startDateInvoice.yyyyMMdd(),
      success: (graphicMonth) {
        _graphicMonth = graphicMonth;
        updateLabelSectionChart(1);
        _changeLoadingStatus(false);

        onSuccessGraphicMonth?.call();
      },
      failure: (error) {
        _changeLoadingStatus(false);
        onFailureGraphicMonth?.call(error.description);
      },
    );
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  void updateLabelSectionChart(int index) {
    _currentData = _graphicMonth![index];
    _animationDescriptionWithDelay(index);
    _currentIndexSection = index;
  }

  void _animationDescriptionWithDelay(int index) {
    if (_currentIndexSection != index) {
      _isVisible = false;
      notifyListeners();
      Future.delayed(const Duration(milliseconds: 200)).then((value) {
        _isVisible = true;
        notifyListeners();
      });
    }
  }

  @override
  void showSheet() {
    onTapShowSheet?.call();
  }

  @override
  String showDateRange() {
    return '${_startDate.yMd()} - ${_endDate.yMd()}';
  }

  void newDate(DateTime start, DateTime end) {
    _startDate = start;
    _endDate = end;
  }

  @override
  void chooseFilter(int index) {
    switch (index) {
      case 0:
        showMonthPicker?.call();
        break;
      case 1:
        showYearPicker?.call();
        break;
      case 2:
        showWeekPickerDate?.call();
        break;
    }
  }

  @override
  void updateDate(DateTime start, DateTime end) {
    getInvoicing(startDateInvoice: start, endDateInvoice: end);
    closeOption?.call();
  }
}
