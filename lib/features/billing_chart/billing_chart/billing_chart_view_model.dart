import 'package:flutter/material.dart';

import '../../../models/graphic.dart';
import '../../../shared/utils/date_format_utils.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/styles/application_colors.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../uses_case/billing_chart_use_case.dart';
import 'billing_chart_view_controller.dart';

class BillingChartViewModel extends BillingChartProtocol {
  bool _isLoading = false;
  List<BillingChart>? _graphicMonth;
  final DateTime _month = DateTime.now();
  final BillingChartUseCaseProtocol useCase;

  BillingChartViewModel({required this.useCase});

  @override
  void getInvoicing() {
    _changeLoadingStatus(true);
    useCase.execute(
      year: _month.year.toString(),
      month: _month.month.toString(),
      success: (graphicMonth) {
        _graphicMonth = graphicMonth;
        _changeLoadingStatus(false);

        onSuccessGraphicMonth?.call();
      },
      failure: (error) {
        _changeLoadingStatus(false);
        onFailureGraphicMonth?.call(error.description);
      },
    );
  }

  @override
  String getAmount(int index) {
    return _graphicMonth![index].amount.toMoney();
  }

  @override
  String currentDate() {
    return DateFormatUtils.yM(_month.toIso8601String())!;
  }

  @override
  void refresh() {
    getInvoicing();
    EventTrigger.triggerEvent(event: Event.atualizou_grafico);
  }

  @override
  bool isLoading() {
    return _isLoading;
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  Map<String, double> get dataMap {
    final l10n = Localize.instance.l10n;
    return {l10n.billedLabel: _graphicMonth![1].amount, l10n.notBilledLabel: _graphicMonth![0].amount};
  }

  @override
  List<Color> get listColors {
    return [ApplicationColors.green, ApplicationColors.yellow];
  }
}
