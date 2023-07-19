import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../support/extensions/date_time_formatter.dart';
import '../../../support/extensions/double_formatter.dart';
import '../../../support/extensions/string_formatter.dart';
import '../models/bar_chart_billing.dart';
import 'bar_chart_view.dart';

class BarChartViewModel extends BarChartViewModelProtocol {
  final double total;
  final Localization l10n;
  final List<BarChartBilling> barInformation;

  BarChartViewModel({
    required this.l10n,
    required this.total,
    required this.isVisible,
    required this.barInformation,
  });

  @override
  final bool isVisible;

  @override
  List<BarChartBilling> get listBarGroups => barInformation;

  @override
  String get totalBilling => total.toMoney();

  @override
  String currencyBilling(double value) {
    return '${value.toMoney()} \n';
  }

  @override
  String sectionTooltipLabel(int section) {
    if (section == 0) {
      return l10n.dutyLabel;
    } else {
      return l10n.issuedInvoicesLabel;
    }
  }

  @override
  String shortMonth(double month) {
    final date = DateTime.now();

    return DateTime(date.year, month.toInt()).shortMonthName.capitalized();
  }
}
