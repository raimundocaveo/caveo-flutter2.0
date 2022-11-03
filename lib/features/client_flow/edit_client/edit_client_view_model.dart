import '../../../shared/models/cliente_model.dart';
import '../use_cases/update_client_use_case.dart';
import 'edit_client_view_controller.dart';

class EditClientViewModel extends EditClientProtocol {
  final Cliente _client;

  String _name1 = '';
  final String _end = '';
  String? _email = '';
  String? _phone;

  final UpdateClientUseCaseProtocol updateClienteUseCase;

  EditClientViewModel(this._client, this.updateClienteUseCase);

  @override
  Cliente get client => _client;

  @override
  void didTapUpdate() {
    if (_client.personKind == 'FISICA') {
      _client.name = _name1;
      _client.financialEmail = _email;
      _client.financialPhone = _phone;
    } else {
      _client.financialEmail = _email;
      _client.financialPhone = _phone;
    }

    updateClienteUseCase.execute(
      request: _client,
      id: int.parse(_client.id ?? ' '),
      success: (allClients) {
        onSucessUpdate?.call();
      },
      failure: (error) {},
    );
  }

  @override
  void updateName(String name) {
    _name1 = name;
  }

  @override
  void updateEmail(String email) {
    _email = email;
  }

  @override
  void updatePhone(String phone) {
    _phone = phone;
  }
}
