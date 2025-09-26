import 'dart:ui';

import 'package:flutter/foundation.dart';

import '../../../../support/extensions/date_time_formatter.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/styles/app_colors.dart';
import '../../models/overdue_taxes.dart';
import 'overdue_tax_item_view.dart';

class OverdueTaxItemViewModel extends OverdueTaxItemViewModelProtocol {
  final OverdueTaxes _tax;

  OverdueTaxItemViewModel({required OverdueTaxes tax}) : _tax = tax;

  @override
  OverdueTaxes get tax => _tax;

  @override
  String get title => getTitle(_tax.category, deadline);

  @override
  String get deadline =>
      _tax.deadline.toFormattedString(DateFormatType.shortDisplay);

  @override
  String get value => _tax.value.toDouble().toMoney();

  @override
  String get status => getStatusText(_tax.status);

  @override
  Color get statusColor => getStatusColor(_tax.status);
}

String getStatusText(String status) {
  switch (status) {
    case 'PENDENTE':
      return 'Pendente';
    case 'VENCIDO':
      return 'Vencido';
    case 'AGUARDANDO_APROVACAO':
      return 'Aguardando aprovação';
    case 'PAGO':
      return 'Pago';
    case 'PROCESSANDO':
      return 'Processando';
    default:
      return 'Desconhecido';
  }
}

String getTitle(String title, String deadline) {
  final day = deadline.split('/').first;
  final month = deadline.split('/').last;

  if (kDebugMode) {
    print('$title $day/$month');
  }

  return '$title $day/$month';
}

Color getStatusColor(String status) {
  switch (status) {
    case 'VENCIDO':
      return AppColors.secondaryError;
    case 'PAGO':
      return AppColors.green;
    case 'PENDENTE':
      return AppColors.yellow;
    default:
      return AppColors.greyHight;
  }
}
