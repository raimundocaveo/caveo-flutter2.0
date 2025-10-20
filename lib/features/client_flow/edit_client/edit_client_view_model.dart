
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../localization/localization.dart';
import '../../../models/client.dart';
import '../../../support/extensions/string_validations.dart';
import '../../../support/utils/constants.dart';
import '../components/client_info/client_info_view.dart';
import '../components/client_info/client_info_view_model.dart';
import '../use_cases/update_client_use_case.dart';
import 'edit_client_view_controller.dart';

class EditClientViewModel extends EditClientProtocol {
  String _name = '';
  String _email = '';
  String _secondaryEmail = '';
  String _phoneNumber = '';
  String? _descriptionField = '';

  String? _nameErrorText;
  String? _emailErrorText;
  String? _secondaryEmailErrorText;
  String? _phoneNumberErrorText;

  bool _hasModifiedData = false;
  bool _isLoading = false;

  final Localization l10n;
  final UpdateClientUseCaseProtocol updateClienteUseCase;

  EditClientViewModel({required this.l10n, required this.client, required this.updateClienteUseCase})
      : _name = client.name,
        _email = client.financialEmail,
        _secondaryEmail = client.extraEmails?.firstOrNull ?? '',
        _phoneNumber = client.financialPhone,
        _descriptionField = client.description ?? '';

  @override
  final Client client;

  @override
  bool get hasModifiedData => _hasModifiedData;

  @override
  bool get isLoading => _isLoading;

  @override
  String? get emailErrorText => _emailErrorText;

  @override
  String? get secondaryEmailErrorText => _secondaryEmailErrorText;

  @override
  String? get caracters {
    return _descriptionField?.length.toString();
  }

  @override
  String get totalCaracters {
    return Constants.maxCharacterTextField.toString();
  }

  @override
  String? get nameErrorText => _nameErrorText;

  @override
  String? get phoneNumberErrorText => _phoneNumberErrorText;

  @override
  void didTapUpdate() {
    if (_isNotAValidForm) return;

    client.name = _name;
    client.financialEmail = _email;
    client.financialPhone = _phoneNumber;
    client.description = _descriptionField;
    if (_secondaryEmail.isNullOrEmpty()) {
      client.extraEmails = [];
    } else {
      client.extraEmails = [_secondaryEmail];
    }

    updateClient();
  }

  void updateClient() {
    _changeLoadingStatus(true);
    updateClienteUseCase.execute(
      client: client,
      id: client.id,
      success: (_) {
        _changeLoadingStatus(false);
        onSucessUpdate?.call();
      },
      failure: (error) async {
              await Sentry.captureException(error);

        _changeLoadingStatus(false);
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
  void updateSecondaryEmail(String email) {
    _secondaryEmail = email;
    modifyData();
  }

  @override
  void updatePhone(String phone) {
    _phoneNumber = phone.replaceAll(RegExp('[-() ]*'), '');
    modifyData();
  }

  @override
  void updateDescriptionField(String? description) {
    _descriptionField = description;
    notifyListeners();
  }

  void modifyData() {
    _hasModifiedData = true;
  }

  bool get _isNotAValidForm {
    _validateForm();
    final validates = [
      _emailErrorText ?? '',
      _secondaryEmailErrorText ?? '',
      _nameErrorText ?? '',
      _phoneNumberErrorText ?? ''
    ];

    return validates.join().isNotEmpty;
  }

  String? _validateEmail() {
    final email = _email;

    if (email.isEmpty) return l10n.informEmailMessage;
    if (!email.isEmail) return l10n.invalidEmailInputError;
  }

  String? _validateSecondaryEmail() {
    final email = _secondaryEmail;
    if (email.isEmpty) return null;
    if (!email.isEmail) return l10n.invalidEmailInputError;
  }

  String? _validateUserName() {
    final name = _name;

    if (name.isEmpty) return l10n.informNameInputError;
  }

  String? _validatePhoneNumber() {
    final phoneNumber = _phoneNumber;

    if (phoneNumber.isEmpty) return l10n.informNumberInputError;
    if (phoneNumber.length < 10) return l10n.informValidNumberInputError;
  }

  void _validateForm() {
    _nameErrorText = _validateUserName();
    _emailErrorText = _validateEmail();
    _secondaryEmailErrorText = _validateSecondaryEmail();
    _phoneNumberErrorText = _validatePhoneNumber();
    notifyListeners();
  }

  void _changeLoadingStatus(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  @override
  ClientInfoViewModelProtocol get clientInfoViewModel {
    return ClientInfoViewModel(
      l10n: l10n,
      client: client,
      isEditable: true,
    );
  }
}
