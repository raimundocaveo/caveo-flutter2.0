import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/models/myself_model.dart';
import '../../../../shared/services/logger/logger.dart';
import '../../../../shared/services/rum/rum_metrics_service.dart';
import '../../../../shared/use-cases/redirect_page_usecase.dart';
import '../../../domain/entities/user.entity.dart';
import '../../user/services/user_storage.dart';
import '../data/repositories/auth_repository.dart';
import '../domain/dtos/credentials.dart';
import '../domain/validators/credentials_validator.dart';
import '../services/auth_analytics_service.dart';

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

    // Track user interaction
    RUMMetricsService.trackFeatureUsage(
      feature: 'email_input',
      action: 'email_typed',
      additionalData: {
        'email_length': email.length,
        'has_at_symbol': email.contains('@'),
        'is_valid_format': email.isNotEmpty && email.contains('@'),
      },
    );
  }

  void setPassword(String password) {
    _credentials = _credentials.copyWith(password: password);

    notifyListeners();

    // Track user interaction
    RUMMetricsService.trackFeatureUsage(
      feature: 'password_input',
      action: 'password_typed',
      additionalData: {
        'password_length': password.length,
        'has_content': password.isNotEmpty,
        'is_strong': password.length >= 8,
      },
    );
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

    // Track email provider selection
    RUMMetricsService.trackFeatureUsage(
      feature: 'email_provider',
      action: 'provider_selected',
      additionalData: {
        'provider': emailProvider,
        'email_base': hasEmailProvider
            ? _credentials.email.substring(0, atIndex)
            : _credentials.email,
        'final_email': hasEmailProvider
            ? _credentials.email.substring(0, atIndex) + emailProvider
            : _credentials.email + emailProvider,
      },
    );
  }

  void isValidEmail() {
    credentialsValidation.validate(credentials);

    notifyListeners();
  }

  AsyncResult<LoggedUser> _login(Credentials credentials) async {
    final stopwatch = Stopwatch()..start();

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
      final error = result.exceptionOrNull();
      final errorType = _getErrorType(error);
      final errorMessage = error?.toString() ?? 'Unknown error';

      AuthAnalyticsService.trackAuthPerformance(
        operation: 'login_viewmodel',
        duration: stopwatch.elapsed,
        success: false,
        email: credentials.email,
        additionalData: {
          'screen': 'login_screen',
          'error': error?.toString(),
          'errorType': errorType,
          'errorMessage': errorMessage,
        },
      );

      LoggerService.logUserAction(
        action: 'login_failed',
        screen: 'login_screen',
        additionalData: {
          'email': credentials.email,
          'error': error?.toString(),
        },
      );

      return Failure(Exception('Erro ao fazer login'));
    }

    final loggedUser = result.getOrNull();

    if (loggedUser == null) {
      LoggerService.error(
        'Login retornou usuário nulo',
        metadata: LoggerMetadata(
          resource: 'LoginViewModel',
          additionalData: {
            'email': credentials.email,
            'screen': 'login_screen',
          },
        ),
      );

      return Failure(Exception('Erro ao fazer login'));
    }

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

    LoggerService.logUserAction(
      action: 'login_success',
      screen: 'login_screen',
      userId: loggedUser.id,
      additionalData: {
        'email': credentials.email,
        'userName': loggedUser.name,
      },
    );

    final redirect = await redirectPageUseCase.execute(loggedUser);

    if (redirect.isError()) {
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

      LoggerService.error(
        'Falha ao redirecionar usuário após login',
        error: redirect.exceptionOrNull(),
        metadata: LoggerMetadata(
          resource: 'LoginViewModel',
          userId: loggedUser.id,
          additionalData: {
            'email': credentials.email,
            'screen': 'login_screen',
          },
        ),
      );

      return Failure(Exception('Erro ao redirecionar'));
    }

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

    LoggerService.info(
      'Usuário redirecionado com sucesso após login',
      metadata: LoggerMetadata(
        resource: 'LoginViewModel',
        userId: loggedUser.id,
        additionalData: {
          'email': credentials.email,
          'screen': 'login_screen',
        },
      ),
    );

    return Success(loggedUser);
  }

  String _getErrorType(Object? error) {
    if (error == null) return 'unknown_error';

    final errorString = error.toString().toLowerCase();

    if (errorString.contains('invalid') &&
        errorString.contains('credentials')) {
      return 'invalid_credentials';
    } else if (errorString.contains('network') ||
        errorString.contains('connection')) {
      return 'network_error';
    } else if (errorString.contains('timeout')) {
      return 'timeout_error';
    } else if (errorString.contains('server') || errorString.contains('500')) {
      return 'server_error';
    } else if (errorString.contains('unauthorized') ||
        errorString.contains('401')) {
      return 'unauthorized_error';
    } else if (errorString.contains('forbidden') ||
        errorString.contains('403')) {
      return 'forbidden_error';
    } else if (errorString.contains('not found') ||
        errorString.contains('404')) {
      return 'not_found_error';
    } else if (errorString.contains('change password') ||
        errorString.contains('reset')) {
      return 'password_change_required';
    } else {
      return 'authentication_error';
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
