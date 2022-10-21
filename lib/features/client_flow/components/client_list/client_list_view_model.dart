import '../../../../shared/models/cliente_model.dart';
import '../../../../shared/utils/cnpj.dart';
import '../../../../shared/utils/cpf.dart';
import 'client_list_view.dart';

class ClientListViewModel extends ClientListViewModelProtocol {
  final List<Cliente> clientList;

  ClientListViewModel({required this.clientList});

  @override
  int get length => clientList.length;

  @override
  String nameClient(int index) {
    return clientList[index].name!;
  }

  @override
  Cliente client(int index) {
    return clientList[index];
  }

  @override
  bool get isEmptyList => clientList.isEmpty;

  @override
  String formattedDocument(int index) {
    final documentNumber = clientList[index].documentNumber ?? '';

    if (documentNumber.length == 11) return CPF.format(documentNumber)!;
    return CNPJ.format(documentNumber)!;
  }
}
