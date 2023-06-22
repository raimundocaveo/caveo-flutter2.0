import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../shared/utils/datetime_util.dart';
import '../../../../support/extensions/date_time_formatter.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../models/monthly_service.dart';
import 'service_type_item_view.dart';

class ServiceTypeItemViewModel extends ServiceTypeItemViewModelProtocol {
  final MonthlyService monthlyServiceType;

  final Localization l10n;

  ServiceTypeItemViewModel({
    required this.monthlyServiceType,
    required this.l10n,
  });

  DateTime get _date => DateTime(monthlyServiceType.year, monthlyServiceType.month);

  @override
  String get monthAbbreviated => _date.toFormattedString(DateFormatType.monthDisplay).capitalized();

  @override
  String get monthAndYearLabel => _date.toFormattedString(DateFormatType.fullMonthAndYearDisplay).capitalized();

  @override
  String get firstDayOfMonthFormatted => _date.firstDayOfMonth().toFormattedString(DateFormatType.request);

  @override
  String get lastDayOfMonthFormatted => _date.lastDayOfMonth().toFormattedString(DateFormatType.request);

  @override
  String get totalServices => l10n.serviceCountLabel(monthlyServiceType.totalServices);
}
