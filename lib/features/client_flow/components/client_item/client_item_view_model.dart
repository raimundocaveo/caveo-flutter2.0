import '../../../../models/client.dart';
import '../../../../shared/utils/cnpj.dart';
import 'client_item_view.dart';

abstract class ClientItemViewModelDelegate {
  void didTapClient(Client client);
}

class ClientItemViewModel extends ClientItemViewModelProtocol {
  final Client client;
  final ClientItemViewModelDelegate clientItemViewModelDelegate;

  ClientItemViewModel({
    required this.client,
    required this.clientItemViewModelDelegate,
  });

  @override
  String get clientName => client.name ?? '';

  @override
  String get abbreviationName => client.name?.substring(0, 2) ?? '';

  @override
  String get clientDocument => CNPJ.format(client.documentNumber ?? '') ?? '';

  @override
  void didTapClient() {
    clientItemViewModelDelegate.didTapClient(client);
  }
}
