import '../../../../shared/models/servico_model.dart';
import '../../../../support/extensions/date_time_formatter.dart';
import '../../../../support/extensions/double_formatter.dart';
import '../../../../support/extensions/string_formatter.dart';
import 'service_item_view.dart';

abstract class ServiceItemViewModelDelegate {
  void onChangedCheckbox(Servico service);
}

class ServiceItemViewModel extends ServiceItemViewModelProtocol {
  final Servico service;
  final bool _isSelected;
  final ServiceItemViewModelDelegate serviceItemViewModelDelegate;

  ServiceItemViewModel({
    required this.serviceItemViewModelDelegate,
    required this.service,
    required isSelected,
  }) : _isSelected = isSelected;

  @override
  bool get isSelected => _isSelected;

  @override
  String get serviceDate => service.dataFormatada;

  @override
  String get amount {
    final amount = service.valorServico ?? 0.0;

    return amount.toMoney();
  }

  @override
  String get monthAbbreviation {
    final date = service.data ?? '';

    return date.toDate()?.toFormattedString(DateFormatType.monthDisplay).capitalized() ?? '';
  }

  @override
  void didTapService() {
    serviceItemViewModelDelegate.onChangedCheckbox(service);
  }
}
