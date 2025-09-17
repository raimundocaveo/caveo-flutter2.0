import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../shared/models/myself_model.dart';
import '../../../../shared/use-cases/redirect_page_usecase.dart';
import '../../../domain/entities/user.entity.dart';
import '../../user/services/user_storage.dart';
import '../data/repositories/auth_repository.dart';
import '../domain/dtos/credentials.dart';
import '../domain/validators/credentials_validator.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository _authRepository;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isEmailProviderVisible = false;
  final RedirectPageUseCase redirectPageUseCase;
  final UserStorage _userStorage;

  late final logginCommand = Command1(_login);

  Credentials _credentials;

  Credentials get credentials => _credentials;

  CredentialsValidator get credentialsValidation => CredentialsValidator();

  AsyncResult<Myself> get myself async => await _userStorage.getMySelfData();

  LoginViewModel(
    this._authRepository,
    this._credentials,
    this.redirectPageUseCase,
    this._userStorage,
  ) {
    emailController.addListener(() {
      _credentials = _credentials.copyWith(email: emailController.text);
    });

    passwordController.addListener(() {
      _credentials = _credentials.copyWith(password: passwordController.text);
    });
  }

  final Set<String> emailProviders = {
    '@gmail.com',
    '@hotmail.com',
    '@outlook.com',
    '@yahoo.com',
    '@live.com',
    '@bol.com.br',
    '@uol.com.br',
  };

  void setEmail(String email) {
    _credentials = _credentials.copyWith(email: email);

    if (email.length > 3) {
      isEmailProviderVisible = true;
    } else {
      isEmailProviderVisible = false;
    }

    notifyListeners();

    final cursorPosition = emailController.selection;
    emailController.text = email;
    emailController.selection = cursorPosition;
  }

  void setPassword(String password) {
    _credentials = _credentials.copyWith(password: password);
    notifyListeners();
  }

  void setEmailProvider(String emailProvider) {
    final atIndex = _credentials.email.indexOf('@');
    final hasEmailProvider = atIndex != -1;

    if (hasEmailProvider) {
      final emailBase = _credentials.email.substring(0, atIndex);

      setEmail(emailBase + emailProvider);
    } else {
      setEmail(_credentials.email + emailProvider);
    }
  }

  void isValidEmail() {
    credentialsValidation.validate(credentials);

    notifyListeners();
  }

  AsyncResult<LoggedUser> _login(Credentials credentials) async {
    final result = await _authRepository.login(credentials);

    if (result.isError()) {
      return Failure(Exception('Erro ao fazer login'));
    }

    final loggedUser = result.getOrNull();

    if (loggedUser == null) {
      return Failure(Exception('Erro ao fazer login'));
    }

    final redirect = await redirectPageUseCase.execute(loggedUser);

    if (redirect.isError()) {
      return Failure(Exception('Erro ao redirecionar'));
    }

    return Success(loggedUser);
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
