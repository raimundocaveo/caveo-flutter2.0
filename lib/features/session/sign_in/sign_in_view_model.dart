import 'package:flutter/foundation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import '../../../localization/localization.dart';
import '../../../models/enterprise_session.dart';
import '../../../models/user_session.dart';
import '../../../shared/services/storage_service.dart';
import '../../../support/extensions/string_validations.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/local_auth_manager.dart';
import '../../../support/utils/session_manager.dart';
import '../models/sign_in_request.dart';
import '../use_cases/sign_in_use_case.dart';
import 'sign_in_view_controller.dart';

class SignInViewModel extends SignInProtocol {
  /// Private Properties
  String _email = '';
  String _password = '';
  String? _emailErrorText;
  String? _passwordErrorText;

  bool _isLoading = false;
  bool _isObscurePassword = true;

  final Localization l10n;
  final StorageService storageService;
  final SignInUseCaseProtocol signInUseCase;
  final SessionManagerProtocol sessionManager;

  SignInViewModel({
    required this.l10n,
    required this.signInUseCase,
    required this.sessionManager,
    required this.storageService,
  });

  @override
  String? get emailErrorText => _emailErrorText;

  @override
  bool get hasKeyboard => verifyKeyboard?.call() ?? false;

  @override
  bool get isLoading => _isLoading;

  @override
  bool get isObscurePassword => _isObscurePassword;

  @override
  String? get passwordErrorText => _passwordErrorText;

  @override
  void didTapPasswordRecovery() {
    onTapPasswordRecovery?.call();
  }

  @override
  void updateEmail(String email) {
    _email = email;
  }

  @override
  void updatePassword(String password) {
    _password = password;
  }

  @override
  void didTapShowPassword() {
    _isObscurePassword = !_isObscurePassword;
    notifyListeners();
  }

  @override
  void didTapSignIn() {
    if (_validationSignIn) return;
    _changeLoading(true);

    final signInRequest = SignInRequest(email: _email.trim(), password: _password);

    signInUseCase.execute(
      signInRequest: signInRequest,
      success: (session) {
        _successSignIn(
          userSession: session.user,
          enterpriseSession: session.enterprise,
        );
      },
      failure: (error, hasSubscription) async {
        await Sentry.captureMessage('Erro ao realizar login: ${error.description}');
        _failureSignIn(
          message: error.description,
          hasSubscription: hasSubscription,
        );
      },
    );
  }

  @override
  Future<void> verifySavedCredentials() async {
    if (kDebugMode) return;

    final cachedEmail = await storageService.getSecureValue(key: Constants.emailKeyStorage) ?? '';
    final cachedPassword = await storageService.getSecureValue(key: Constants.passwordKeyStorage) ?? '';

    if (cachedPassword.isNotEmpty && cachedEmail.isNotEmpty) {
      await _loginWithBiometry(email: cachedEmail, password: cachedPassword);
    }
  }

  //Private Getters
  bool get _validationSignIn {
    _emailErrorText = _getErrorTextFromEmail();
    _passwordErrorText = _getErrorTextFromPassword();

    final formError = [_emailErrorText ?? '', _passwordErrorText ?? ''].join();

    notifyListeners();

    return formError.isNotEmpty;
  }

  // Private Functions
  void _successSignIn({
    required UserSession userSession,
    EnterpriseSession? enterpriseSession,
  }) {
    sessionManager.saveSession(userSession);
    if (userSession.resetPassword) {
      onTapResetPassword?.call();
    } else {
      onSuccessSignIn?.call();
      _saveCredentials();
      _sendMixPanelProfile(
        name: userSession.name,
        company: enterpriseSession?.enterpriseName,
        userId: userSession.userId,
      );
    }
  }

  void _sendMixPanelProfile({String? name, String? company, String? userId}) {
    EventTrigger.triggerEvent(event: Event.login, name: name, email: _email, company: company, id: userId);
  }

  void _failureSignIn({required String message, required bool hasSubscription}) {
    _changeLoading(false);

    if (hasSubscription) {
      onTapSubscription?.call();
    } else {
      onFailureSignIn?.call(message);
    }
  }

  Future<void> _loginWithBiometry({required String email, required String password}) async {
    if (await LocalAuthManager.instance.authenticate()) {
      _email = email;
      _password = password;
      didTapSignIn();
    }
  }

  Future<void> _saveCredentials() async {
    await storageService.setSecureValue(key: Constants.emailKeyStorage, value: _email);
    await storageService.setSecureValue(key: Constants.passwordKeyStorage, value: _password);
  }

  String? _getErrorTextFromEmail() {
    if (_email.trim().isEmpty) return l10n.signInEmptyEmailInputError;

    if (!_email.trim().isEmail) return l10n.signInInvalidEmailInputError;
  }

  String? _getErrorTextFromPassword() {
    if (_password.trim().isEmpty) return l10n.signInEmptyPasswordInputError;
  }

  void _changeLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }
}
