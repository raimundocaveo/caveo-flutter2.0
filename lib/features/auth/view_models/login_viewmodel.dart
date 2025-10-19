import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import '../../../../shared/models/myself_model.dart';
import '../../../../shared/services/logger/logger.dart';
import '../../../../shared/use-cases/redirect_page_usecase.dart';
import '../services/auth_analytics_service.dart';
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
    final stopwatch = Stopwatch()..start();

    // Log login attempt from view model
    LoggerService.logUserAction(
      action: 'login_attempt',
      screen: 'login_screen',
      additionalData: {
        'email': credentials.email,
        'hasPassword': credentials.password.isNotEmpty,
      },
    );

    final result = await _authRepository.login(credentials);

    if (result.isError()) {
      // Track failed login performance from view model
      AuthAnalyticsService.trackAuthPerformance(
        operation: 'login_viewmodel',
        duration: stopwatch.elapsed,
        success: false,
        email: credentials.email,
        additionalData: {
          'screen': 'login_screen',
          'error': result.exceptionOrNull()?.toString(),
        },
      );

      // Log login failure from view model
      LoggerService.logUserAction(
        action: 'login_failed',
        screen: 'login_screen',
        additionalData: {
          'email': credentials.email,
          'error': result.exceptionOrNull()?.toString(),
        },
      );
      return Failure(Exception('Erro ao fazer login'));
    }

    final loggedUser = result.getOrNull();

    if (loggedUser == null) {
      // Log null user error
      LoggerService.error(
        'Login retornou usuário nulo',
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          additionalData: {
            'email': credentials.email,
            'screen': 'login_screen',
          },
        ),
      );
      return Failure(Exception('Erro ao fazer login'));
    }

    // Track successful login performance from view model
    AuthAnalyticsService.trackAuthPerformance(
      operation: 'login_viewmodel',
      duration: stopwatch.elapsed,
      success: true,
      userId: loggedUser.id,
      email: credentials.email,
      additionalData: {
        'screen': 'login_screen',
        'userName': loggedUser.name,
      },
    );

    // Log successful login from view model
    LoggerService.logUserAction(
      action: 'login_success',
      screen: 'login_screen',
      userId: loggedUser.id,
      additionalData: {
        'email': credentials.email,
        'userName': loggedUser.name,
      },
    );

    // Log redirect attempt
    LoggerService.debug(
      'Tentando redirecionar usuário após login',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        userId: loggedUser.id,
        additionalData: {
          'email': credentials.email,
          'screen': 'login_screen',
        },
      ),
    );

    final redirect = await redirectPageUseCase.execute(loggedUser);

    if (redirect.isError()) {
      // Track redirect failure performance
      AuthAnalyticsService.trackAuthPerformance(
        operation: 'login_redirect',
        duration: stopwatch.elapsed,
        success: false,
        userId: loggedUser.id,
        email: credentials.email,
        additionalData: {
          'screen': 'login_screen',
          'error': redirect.exceptionOrNull()?.toString(),
        },
      );

      // Log redirect failure
      LoggerService.error(
        'Falha ao redirecionar usuário após login',
        error: redirect.exceptionOrNull(),
        metadata: LoggerMetadata(
          resource: 'AUTHENTICATION',
          userId: loggedUser.id,
          additionalData: {
            'email': credentials.email,
            'screen': 'login_screen',
          },
        ),
      );
      return Failure(Exception('Erro ao redirecionar'));
    }

    // Track successful redirect performance
    AuthAnalyticsService.trackAuthPerformance(
      operation: 'login_redirect',
      duration: stopwatch.elapsed,
      success: true,
      userId: loggedUser.id,
      email: credentials.email,
      additionalData: {
        'screen': 'login_screen',
      },
    );

    // Log successful redirect
    LoggerService.info(
      'Usuário redirecionado com sucesso após login',
      metadata: LoggerMetadata(
        resource: 'AUTHENTICATION',
        userId: loggedUser.id,
        additionalData: {
          'email': credentials.email,
          'screen': 'login_screen',
        },
      ),
    );

    return Success(loggedUser);
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
