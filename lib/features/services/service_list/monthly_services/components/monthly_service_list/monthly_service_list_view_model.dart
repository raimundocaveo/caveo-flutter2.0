import '../../../../../../shared/models/servico_model.dart';
import '../../../../../../support/extensions/string_formatter.dart';
import 'monthly_service_list.dart';

class MonthlyServiceListViewModel extends MonthlyServiceListViewModelProtocol {
  final List<Servico> services;
  late List<Servico> _displayedServices;
  MonthlyServiceListViewModel({required this.services}) {
    _displayedServices = services;
  }

  @override
  List<Servico> get displayedServices => _displayedServices;

  @override
  void didChangeSearchText(String text) {
    if (text.isEmpty) {
      _displayedServices = services;
      notifyListeners();
      return;
    }

    _filterServices(text);
  }

  void _filterServices(String searchText) {
    final text = searchText.toLowerCase().accentRemoval();

    _displayedServices = services.where((service) {
      final client = service.cliente?.name.toLowerCase().accentRemoval() ?? '';
      final type = service.tipo?.description?.toLowerCase().accentRemoval() ?? '';
      final subtype = service.subtipo?.description?.toLowerCase().accentRemoval() ?? '';

      final byClient = client.contains(text);
      final byType = type.contains(text);
      final bySubtype = subtype.contains(text);

      return byClient || byType || bySubtype;
    }).toList();
    notifyListeners();
  }
}
