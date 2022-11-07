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

    _client.name = _name;
    _client.financialEmail = _email;
    _client.financialPhone = _phoneNumber;

    updateClient();
  }

  void updateClient() {
    updateClienteUseCase.execute(
      request: _client,
      id: int.parse(_client.id ?? ' '),
      success: (allClients) {
        onSucessUpdate?.call();
      },
      failure: (error) {
        onFailureUpdate?.call(error.description);
      },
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

    if (email.isEmpty) return l10n.informEmailMessage;
    if (!email.isEmail) return l10n.invalidEmailMessage;
  }

  String? _validateUserName() {
    final name = _name ?? '';

    if (name.isEmpty) return l10n.informNameMessage;
  }

  String? _validatePhoneNumber() {
    final phoneNumber = _phoneNumber ?? '';

    if (phoneNumber.isEmpty) return l10n.informNumberMessage;
    if (phoneNumber.length < 11) return l10n.informValidNumberMessage;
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
      l10n: l10n,
      client: _client,
      isEditable: true,
    );
  }
}
