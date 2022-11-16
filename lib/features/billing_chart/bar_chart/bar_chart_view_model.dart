import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../models/bar_chart_billing.dart';
import '../uses_case/bar_chart_use_case.dart';
import 'bar_chart_view_controller.dart';

class BarChartViewModel extends BarChartProtocol {
  double _total = 0.0;
  List<BarChartBilling> _barInformation = [];

  final Localization l10n;
  final BarCharttUseCaseProtocol useCase;

  BarChartViewModel({required this.l10n, required this.useCase});

  @override
  List<BarChartBilling> get listBarGroups => _barInformation;

  @override
  String get totalBilling => _total.toMoney();

  @override
  void buildChart() {
    final date = DateTime.now();

    useCase.execute(
      starDate: DateTime(date.year).yyyyMMdd(),
      endDate: date.yyyyMMdd(),
      success: (listTotalBilling, listDutyBilling) {
        _total = 0;
        _barInformation = listTotalBilling.map(
          (amount) {
            var dutyAmount = 0.0;
            _total += amount.amount;

            for (var element in listDutyBilling) {
              if (element.month == amount.month) {
                dutyAmount = element.amount;
              } else {
                dutyAmount = 0;
              }
            }

            return BarChartBilling(
              billing: amount.amount,
              duty: dutyAmount,
              month: amount.month,
              day: 1,
            );
          },
        ).toList();

        onSuccessGraphicMonth?.call();
      },
      failure: (error) {
        onFailureGraphicMonth?.call(error.description);
      },
    );
  }

  @override
  String currencyBilling(double value) {
    return '${value.toMoney()} \n';
  }

  @override
  String sectionTooltipLabel(int section) {
    if (section == 1) {
      return l10n.dutyLabel;
    } else {
      return l10n.billedLabel;
    }
  }

  @override
  String shortMonth(double month) {
    final date = DateTime.now();

    return DateTime(date.year, month.toInt()).shortMonthName.capitalized();
  }
}
