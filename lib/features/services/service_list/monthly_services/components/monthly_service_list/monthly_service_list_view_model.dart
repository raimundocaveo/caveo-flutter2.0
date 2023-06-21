import '../../../../../../shared/models/servico_model.dart';
import 'monthly_service_list.dart';

class MonthlyServiceListViewModel extends MonthlyServiceListViewModelProtocol {
  final List<Servico> services;
  late final List<Servico> _displayedServices;
  MonthlyServiceListViewModel({required this.services}) {
    _displayedServices = services;
  }

  @override
  List<Servico> get displayedServices => _displayedServices;

  @override
  void didChangeSearchText(String text) {
    // TODO: implement didChangeSearchText
  }
}
