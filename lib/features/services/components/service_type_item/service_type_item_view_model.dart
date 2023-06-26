import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../models/date_range.dart';
import '../../../../shared/utils/datetime_util.dart';
import '../../../../support/extensions/date_time_formatter.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../models/monthly_service.dart';
import 'service_type_item_view.dart';

class ServiceTypeItemViewModel extends ServiceTypeItemViewModelProtocol {
  final MonthlyService monthlyService;

  final Localization l10n;

  ServiceTypeItemViewModel({
    required this.monthlyService,
    required this.l10n,
  });

  DateTime get _date => DateTime(monthlyService.year, monthlyService.month);

  @override
  String get monthAbbreviated => _date.toFormattedString(DateFormatType.monthDisplay).capitalized();

  @override
  String get monthAndYearLabel => _date.toFormattedString(DateFormatType.fullMonthAndYearDisplay).capitalized();

  @override
  DateRange get serviceDateRange {
    final firstDay = _date.firstDayOfMonth().toFormattedString(DateFormatType.request);
    final lastDay = _date.lastDayOfMonth().toFormattedString(DateFormatType.request);

    return DateRange(firstDay: firstDay, lastDay: lastDay);
  }

  @override
  String get totalServices => l10n.serviceCountLabel(monthlyService.totalServices);
}
