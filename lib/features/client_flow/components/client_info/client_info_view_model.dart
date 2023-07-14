import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../../models/client.dart';
import '../../../../support/extensions/string_formatter.dart';
import '../../../../support/utils/constants.dart';
import 'client_info_view.dart';

class ClientInfoViewModel extends ClientInfoViewModelProtocol {
  final Client _client;
  final Localization l10n;

  ClientInfoViewModel({
    required this.l10n,
    this.isEditable = false,
    required Client client,
  }) : _client = client;

  @override
  final bool isEditable;

  @override
  bool get visibility => isEditable && !isLegalPerson;

  @override
  String get name => _client.name;

  //TODO:Débito Técnico: Criar um objeto para exibir o endereço sem precisar concatenar
  @override
  String get address =>
      '${_client.street}, ${_client.number}, ${_client.neighborhood}, CEP: ${_client.zipCode.formatAsCep()}';

  @override
  String get documentNumber {
    final doc = _client.documentNumber;

    if (isLegalPerson) return doc.formatAsCnpj();

    return doc.toCpf();
  }

  @override
  String get documentType => isLegalPerson ? 'CNPJ' : 'CPF';

  @override
  bool get isLegalPerson => _client.personKind == 'JURIDICA';

  @override
  String get showName => isEditable && !isLegalPerson ? '' : _client.name;

  @override
  String get showEmail => isEditable ? '' : _client.financialEmail;
  @override
  String get showSecondaryEmail {
    final extraEmails = _client.extraEmails;
    if (isEditable || extraEmails == null || extraEmails.isEmpty) return '';
    return extraEmails.first;
  }

  @override
  bool get hasSecondaryEmail {
    final extraEmails = _client.extraEmails;
    return extraEmails != null && extraEmails.isNotEmpty;
  }

  @override
  String get showPhone => isEditable ? '' : _client.financialPhone.toPhoneNumber();

  @override
  String get showDescription => isEditable ? '' : _client.description ?? '';

  @override
  String get email => _client.financialEmail;

  @override
  String get secondaryEmail {
    final extraEmails = _client.extraEmails;
    if (extraEmails == null || extraEmails.isEmpty) return '';
    return extraEmails.first;
  }

  @override
  String get emailType => isLegalPerson ? l10n.businessEmailInputTitle : l10n.emailInputTitle;

  @override
  String get phoneNumber => _client.financialPhone.toPhoneNumber();

  @override
  String get phoneType => isLegalPerson ? l10n.businessPhoneInputTitle : l10n.phoneInputTitle;

  @override
  String get fantasyName => _client.commercialName ?? '';

  @override
  String get descriptionField => _client.description ?? '';

  String get counterText => '${descriptionField.length}/${Constants.maxCharacterTextField}';
}
