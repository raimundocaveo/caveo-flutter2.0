import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/cliente_model.dart';
import '../use_cases/get_all_clients_use_case.dart';
import 'client_list_view_controller.dart';

class ClientListViewModel extends ClientListProtocol {
  bool? _isLoading;
  int _selectedIndex = 0;
  List<Cliente>? _legalPerson;
  List<Cliente>? _naturalPerson;

  final Localization l10n;
  final GetAllClientsUseCaseProtocol getAllClientUseCase;

  ClientListViewModel({required this.l10n, required this.getAllClientUseCase});

  @override
  List<Cliente> get allLegalPerson => _legalPerson ?? [];

  @override
  List<Cliente> get allNaturalPerson => _naturalPerson ?? [];

  @override
  bool get isLoading => _isLoading ?? false;

  @override
  List<String> get personTypes {
    return [l10n.legalPerson, l10n.naturalPerson];
  }

  @override
  void updateTabIndex(int index) {
    _selectedIndex = index;
  }

  @override
  void getAllClients() {
    _changeLoadingStatus(true);
    getAllClientUseCase.execute(
      success: (clients) {
        _legalPerson = clients.legalPerson;
        _naturalPerson = clients.naturalPerson;
        _changeLoadingStatus(false);
      },
      failure: (error) {
        onFailureGetAllClients?.call(error.description);
      },
    );
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  void didTapClient(Cliente client) {
    onTapClient?.call(client);
  }

  @override
  void didTapAddClient() {
    if (_selectedIndex == 0) {
      onTapAddClient?.call(true);
    } else {
      onTapAddClient?.call(false);
    }
  }
}
