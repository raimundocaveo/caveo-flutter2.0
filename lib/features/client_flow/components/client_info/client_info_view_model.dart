import '../../../../shared/models/cliente_model.dart';
import '../../../../shared/utils/cnpj.dart';
import '../../../../shared/utils/cpf.dart';
import 'client_info_view.dart';

class ClientInfoViewModel extends ClientInfoViewModelProtocol {
  final Cliente _client;

  ClientInfoViewModel({
    this.isEditable = false,
    required Cliente client,
  }) : _client = client;

  @override
  final bool isEditable;

  @override
  String get name => _client.name ?? '';

  @override
  String get address => _client.address();

  @override
  String? get documentNumber {
    final doc = _client.documentNumber ?? '';

    if (isLegalPerson) return CNPJ.format(doc);
    return CPF.format(doc);
  }

  @override
  String get documentType => isLegalPerson ? 'CNPJ' : 'CPF';

  @override
  bool get isLegalPerson => _client.personKind == 'JURIDICA';

  @override
  String get email => _client.financialEmail ?? '';

  @override
  String get emailType => isLegalPerson ? 'Email do contato comercial' : 'Email';

  @override
  String get phoneNumber => _client.financialPhone ?? '-';

  @override
  String get phoneType => isLegalPerson ? 'Telefone do contato comercial' : 'Telefone';

  @override
  String get fantasyName => _client.commercialName ?? '';
}
