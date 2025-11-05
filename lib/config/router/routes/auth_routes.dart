import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../features/auth/ui/change_password_screen.dart';
import '../../../features/auth/ui/change_password_success_screen.dart';
import '../../../features/auth/ui/email_screen.dart';
import '../../../features/auth/ui/forgot_password_screen.dart';
import '../../../features/auth/ui/password_screen.dart';
import '../../../features/auth/ui/reset_password_success_screen.dart';
import '../../../features/auth/ui/temporary_password_success_screen.dart';
import '../../../features/force_update/force_update_factory.dart';
import '../../../features/splash/ui/splash_screen.dart';
import '../../../features/welcome/ui/welcome_screen.dart';

part 'auth_routes.g.dart';

/// Rotas de autenticação e fluxo inicial
/// Organizado por feature seguindo estrutura do projeto (ARQUITETURA.md)
class AuthRoutes {
  static const splash = '/splash';
  static const welcome = '/welcome';
  static const login = '/login';
  static const password = '/login/password';
  static const forgotPassword = '/forgot-password';
  static const resetPasswordSuccess = '/reset-password/success';
  static const temporaryPasswordSuccess = '/temporary-password/success';
  static const changePassword = '/change-password';
  static const changePasswordSuccess = '/change-password/success';
  static const forceUpdate = '/force-update';

  static final routes = [
    ...$appRoutes,
  ];
}

/// Splash route - Tela inicial do app
@TypedGoRoute<SplashRoute>(path: '/splash')
@immutable
class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const SplashScreen();
  }
}

/// Welcome route - Tela de boas-vindas
@TypedGoRoute<WelcomeRoute>(path: '/welcome')
@immutable
class WelcomeRoute extends GoRouteData with $WelcomeRoute {
  const WelcomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const WelcomeScreen();
  }
}

/// Login route - Tela de login (email)
@TypedGoRoute<LoginRoute>(path: '/login')
@immutable
class LoginRoute extends GoRouteData with $LoginRoute {
  const LoginRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const EmailScreen();
  }
}

/// Password route - Tela de senha
@TypedGoRoute<PasswordRoute>(path: '/login/password')
@immutable
class PasswordRoute extends GoRouteData with $PasswordRoute {
  const PasswordRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const PasswordScreen();
  }
}

/// Forgot Password route - Tela de recuperação de senha
@TypedGoRoute<ForgotPasswordRoute>(path: '/forgot-password')
@immutable
class ForgotPasswordRoute extends GoRouteData with $ForgotPasswordRoute {
  const ForgotPasswordRoute({this.email});

  /// Email do usuário (opcional)
  final String? email;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ForgotPasswordScreen(email: email);
  }
}

/// Reset Password Success route - Tela de sucesso ao resetar senha
@TypedGoRoute<ResetPasswordSuccessRoute>(path: '/reset-password/success')
@immutable
class ResetPasswordSuccessRoute extends GoRouteData with $ResetPasswordSuccessRoute {
  const ResetPasswordSuccessRoute({this.email});

  /// Email do usuário (opcional)
  final String? email;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ResetPasswordSuccessScreen(email: email);
  }
}

/// Temporary Password Success route - Tela de sucesso com senha temporária
@TypedGoRoute<TemporaryPasswordSuccessRoute>(path: '/temporary-password/success')
@immutable
class TemporaryPasswordSuccessRoute extends GoRouteData with $TemporaryPasswordSuccessRoute {
  const TemporaryPasswordSuccessRoute({this.email});

  /// Email do usuário (opcional)
  final String? email;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return TemporaryPasswordSuccessScreen(email: email);
  }
}

/// Change Password route - Tela de alteração de senha
@TypedGoRoute<ChangePasswordRoute>(path: '/change-password')
@immutable
class ChangePasswordRoute extends GoRouteData with $ChangePasswordRoute {
  const ChangePasswordRoute({
    this.email,
    this.session,
    this.otp = false,
    this.isNewPasswordRequired = false,
  });

  final String? email;
  final String? session;
  final bool otp;
  final bool isNewPasswordRequired;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ChangePasswordScreen(
      email: email,
      session: session,
      otp: otp,
      isNewPasswordRequired: isNewPasswordRequired,
    );
  }
}

/// Change Password Success route - Tela de sucesso ao alterar senha
@TypedGoRoute<ChangePasswordSuccessRoute>(path: '/change-password/success')
@immutable
class ChangePasswordSuccessRoute extends GoRouteData with $ChangePasswordSuccessRoute {
  const ChangePasswordSuccessRoute({
    this.email,
    this.temporaryPassword,
  });

  final String? email;
  final String? temporaryPassword;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ChangePasswordSuccessScreen(
      email: email,
      session: null,
      otp: false,
      temporaryPassword: temporaryPassword,
    );
  }
}

/// Force Update route - Tela de atualização forçada
@TypedGoRoute<ForceUpdateRoute>(path: '/force-update')
@immutable
class ForceUpdateRoute extends GoRouteData with $ForceUpdateRoute {
  const ForceUpdateRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ForceUpdateFactory.forceUpdate();
}
}
