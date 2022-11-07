import '../../../shared/models/cliente_model.dart';
import '../use_cases/delete_client_use_case.dart';
import 'client_details_view_controller.dart';

class ClientDetailsViewModel extends ClientDetailsProtocol {
  final Cliente _client;
  final DeleteClientUseCaseProtocol deleteClienteUseCase;

  ClientDetailsViewModel(this._client, this.deleteClienteUseCase);

  @override
  Cliente get client => _client;

  @override
  void didTapDeleteClient() {
    onTapDeleteClient?.call();
  }

  @override
  void didTapEditClient() {
    onTapEditClient?.call(_client);
  }

  @override
  void didTapDeleteCliente() {
    deleteClienteUseCase.execute(
      id: int.parse(_client.id ?? ''),
      success: (clients) {
        onSuccessDelete?.call();
        // print('removido');
      },
      failure: (error) {
        //  onFailureDeleteClient?.call(error.description);
      },
    );
  }
}
