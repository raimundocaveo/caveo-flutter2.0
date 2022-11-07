import 'package:flutter_gen/gen_l10n/localization.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../support/extensions/string_validations.dart';
import '../components/client_info/client_info_view.dart';
import '../components/client_info/client_info_view_model.dart';
import '../use_cases/update_client_use_case.dart';
import 'edit_client_view_controller.dart';

class EditClientViewModel extends EditClientProtocol {
  String? _name = '';
  String? _email = '';
  String? _phoneNumber = '';

  String? _nameErrorText;
  String? _emailErrorText;
  String? _phoneNumberErrorText;

  bool _hasModifiedData = false;

  final Cliente _client;
  final Localization l10n;
  final UpdateClientUseCaseProtocol updateClienteUseCase;

  EditClientViewModel({required this.l10n, required Cliente client, required this.updateClienteUseCase})
      : _client = client,
        _name = client.name,
        _email = client.financialEmail,
        _phoneNumber = client.financialPhone;

  @override
  Cliente get client => _client;

  @override
  bool get hasModifiedData => _hasModifiedData;

  @override
  String? get emailErrorText => _emailErrorText;

  @override
  String? get nameErrorText => _nameErrorText;

  @override
  String? get phoneNumberErrorText => _phoneNumberErrorText;

  @override
  void didTapUpdate() {
    if (_isNotAValidForm) return;

    if (_client.personKind == 'FISICA') {
      _client.name = _name;
      _client.financialEmail = _email;
      _client.financialPhone = _phoneNumber;
    } else {
      _client.financialEmail = _email;
      _client.financialPhone = _phoneNumber;
    }

    updateClient();
  }

  void updateClient() {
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
  void didTapPreviousStep() {
    if (_hasModifiedData) {
      onConfirmAction?.call();
    } else {
      onTapPreviousStep?.call();
    }
  }

  @override
  void updateName(String name) {
    _name = name;
    modifyData();
  }

  @override
  void updateEmail(String email) {
    _email = email;
    modifyData();
  }

  @override
  void updatePhone(String phone) {
    _phoneNumber = phone.replaceAll(RegExp('[-() ]*'), '');
    modifyData();
  }

  void modifyData() {
    _hasModifiedData = true;
  }

  bool get _isNotAValidForm {
    _validateForm();
    final validates = [_emailErrorText ?? '', _nameErrorText ?? '', _phoneNumberErrorText ?? ''];

    return validates.join().isNotEmpty;
  }

  String? _validateEmail() {
    final email = _email ?? '';

    if (email.isEmpty) return 'Informe um e-mail.';
    if (!email.isEmail) return 'E-mail inválido';
  }

  String? _validateUserName() {
    final name = _name ?? '';

    if (name.isEmpty) return 'Informe um nome';
  }

  String? _validatePhoneNumber() {
    final phoneNumber = _phoneNumber ?? '';

    if (phoneNumber.isEmpty) return 'Informe um número';
    if (phoneNumber.length < 11) return 'Informe um número válido';
  }

  void _validateForm() {
    _nameErrorText = _validateUserName();
    _emailErrorText = _validateEmail();
    _phoneNumberErrorText = _validatePhoneNumber();
    notifyListeners();
  }

  @override
  ClientInfoViewModelProtocol get clientInfoViewModel {
    return ClientInfoViewModel(
      client: _client,
      isEditable: true,
    );
  }
}
