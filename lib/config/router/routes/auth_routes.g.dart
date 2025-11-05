// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $splashRoute,
  $welcomeRoute,
  $loginRoute,
  $passwordRoute,
  $forgotPasswordRoute,
  $resetPasswordSuccessRoute,
  $temporaryPasswordSuccessRoute,
  $changePasswordRoute,
  $changePasswordSuccessRoute,
  $forceUpdateRoute,
];

RouteBase get $splashRoute =>
    GoRouteData.$route(path: '/splash', factory: $SplashRoute._fromState);

mixin $SplashRoute on GoRouteData {
  static SplashRoute _fromState(GoRouterState state) => const SplashRoute();

  @override
  String get location => GoRouteData.$location('/splash');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $welcomeRoute =>
    GoRouteData.$route(path: '/welcome', factory: $WelcomeRoute._fromState);

mixin $WelcomeRoute on GoRouteData {
  static WelcomeRoute _fromState(GoRouterState state) => const WelcomeRoute();

  @override
  String get location => GoRouteData.$location('/welcome');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $loginRoute =>
    GoRouteData.$route(path: '/login', factory: $LoginRoute._fromState);

mixin $LoginRoute on GoRouteData {
  static LoginRoute _fromState(GoRouterState state) => const LoginRoute();

  @override
  String get location => GoRouteData.$location('/login');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $passwordRoute => GoRouteData.$route(
  path: '/login/password',
  factory: $PasswordRoute._fromState,
);

mixin $PasswordRoute on GoRouteData {
  static PasswordRoute _fromState(GoRouterState state) => const PasswordRoute();

  @override
  String get location => GoRouteData.$location('/login/password');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $forgotPasswordRoute => GoRouteData.$route(
  path: '/forgot-password',
  factory: $ForgotPasswordRoute._fromState,
);

mixin $ForgotPasswordRoute on GoRouteData {
  static ForgotPasswordRoute _fromState(GoRouterState state) =>
      ForgotPasswordRoute(email: state.uri.queryParameters['email']);

  ForgotPasswordRoute get _self => this as ForgotPasswordRoute;

  @override
  String get location => GoRouteData.$location(
    '/forgot-password',
    queryParams: {if (_self.email != null) 'email': _self.email},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $resetPasswordSuccessRoute => GoRouteData.$route(
  path: '/reset-password/success',
  factory: $ResetPasswordSuccessRoute._fromState,
);

mixin $ResetPasswordSuccessRoute on GoRouteData {
  static ResetPasswordSuccessRoute _fromState(GoRouterState state) =>
      ResetPasswordSuccessRoute(email: state.uri.queryParameters['email']);

  ResetPasswordSuccessRoute get _self => this as ResetPasswordSuccessRoute;

  @override
  String get location => GoRouteData.$location(
    '/reset-password/success',
    queryParams: {if (_self.email != null) 'email': _self.email},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $temporaryPasswordSuccessRoute => GoRouteData.$route(
  path: '/temporary-password/success',
  factory: $TemporaryPasswordSuccessRoute._fromState,
);

mixin $TemporaryPasswordSuccessRoute on GoRouteData {
  static TemporaryPasswordSuccessRoute _fromState(GoRouterState state) =>
      TemporaryPasswordSuccessRoute(email: state.uri.queryParameters['email']);

  TemporaryPasswordSuccessRoute get _self =>
      this as TemporaryPasswordSuccessRoute;

  @override
  String get location => GoRouteData.$location(
    '/temporary-password/success',
    queryParams: {if (_self.email != null) 'email': _self.email},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $changePasswordRoute => GoRouteData.$route(
  path: '/change-password',
  factory: $ChangePasswordRoute._fromState,
);

mixin $ChangePasswordRoute on GoRouteData {
  static ChangePasswordRoute _fromState(GoRouterState state) =>
      ChangePasswordRoute(
        email: state.uri.queryParameters['email'],
        session: state.uri.queryParameters['session'],
        otp:
            _$convertMapValue(
              'otp',
              state.uri.queryParameters,
              _$boolConverter,
            ) ??
            false,
        isNewPasswordRequired:
            _$convertMapValue(
              'is-new-password-required',
              state.uri.queryParameters,
              _$boolConverter,
            ) ??
            false,
      );

  ChangePasswordRoute get _self => this as ChangePasswordRoute;

  @override
  String get location => GoRouteData.$location(
    '/change-password',
    queryParams: {
      if (_self.email != null) 'email': _self.email,
      if (_self.session != null) 'session': _self.session,
      if (_self.otp != false) 'otp': _self.otp.toString(),
      if (_self.isNewPasswordRequired != false)
        'is-new-password-required': _self.isNewPasswordRequired.toString(),
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}

bool _$boolConverter(String value) {
  switch (value) {
    case 'true':
      return true;
    case 'false':
      return false;
    default:
      throw UnsupportedError('Cannot convert "$value" into a bool.');
  }
}

RouteBase get $changePasswordSuccessRoute => GoRouteData.$route(
  path: '/change-password/success',
  factory: $ChangePasswordSuccessRoute._fromState,
);

mixin $ChangePasswordSuccessRoute on GoRouteData {
  static ChangePasswordSuccessRoute _fromState(GoRouterState state) =>
      ChangePasswordSuccessRoute(
        email: state.uri.queryParameters['email'],
        temporaryPassword: state.uri.queryParameters['temporary-password'],
      );

  ChangePasswordSuccessRoute get _self => this as ChangePasswordSuccessRoute;

  @override
  String get location => GoRouteData.$location(
    '/change-password/success',
    queryParams: {
      if (_self.email != null) 'email': _self.email,
      if (_self.temporaryPassword != null)
        'temporary-password': _self.temporaryPassword,
    },
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $forceUpdateRoute => GoRouteData.$route(
  path: '/force-update',
  factory: $ForceUpdateRoute._fromState,
);

mixin $ForceUpdateRoute on GoRouteData {
  static ForceUpdateRoute _fromState(GoRouterState state) =>
      const ForceUpdateRoute();

  @override
  String get location => GoRouteData.$location('/force-update');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
