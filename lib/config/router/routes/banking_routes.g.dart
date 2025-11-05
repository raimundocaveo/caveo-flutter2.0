// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banking_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $listTaxesRoute,
  $payTaxesRoute,
  $payTaxesConfirmationRoute,
  $statementDetailsRoute,
  $taxDetailRoute,
  $transferRequestKeyRoute,
  $transferRequestAmountRoute,
  $transferRequestConfirmationRoute,
  $transferRequestResponseRoute,
  $statementsRoute,
  $pixKeyRegistrationRoute,
  $onboardingBankingRoute,
  $accountDetailsRoute,
  $pixClaimRoute,
  $notificationsRoute,
  $notificationDetailsRoute,
];

RouteBase get $listTaxesRoute => GoRouteData.$route(
  path: '/banking/taxes',
  factory: $ListTaxesRoute._fromState,
);

mixin $ListTaxesRoute on GoRouteData {
  static ListTaxesRoute _fromState(GoRouterState state) =>
      const ListTaxesRoute();

  @override
  String get location => GoRouteData.$location('/banking/taxes');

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

RouteBase get $payTaxesRoute => GoRouteData.$route(
  path: '/banking/taxes/pay',
  factory: $PayTaxesRoute._fromState,
);

mixin $PayTaxesRoute on GoRouteData {
  static PayTaxesRoute _fromState(GoRouterState state) => const PayTaxesRoute();

  @override
  String get location => GoRouteData.$location('/banking/taxes/pay');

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

RouteBase get $payTaxesConfirmationRoute => GoRouteData.$route(
  path: '/banking/taxes/pay/confirmation',
  factory: $PayTaxesConfirmationRoute._fromState,
);

mixin $PayTaxesConfirmationRoute on GoRouteData {
  static PayTaxesConfirmationRoute _fromState(GoRouterState state) =>
      PayTaxesConfirmationRoute(
        isMultiple:
            _$convertMapValue(
              'is-multiple',
              state.uri.queryParameters,
              _$boolConverter,
            ) ??
            false,
      );

  PayTaxesConfirmationRoute get _self => this as PayTaxesConfirmationRoute;

  @override
  String get location => GoRouteData.$location(
    '/banking/taxes/pay/confirmation',
    queryParams: {
      if (_self.isMultiple != false) 'is-multiple': _self.isMultiple.toString(),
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

RouteBase get $statementDetailsRoute => GoRouteData.$route(
  path: '/banking/statement/details/:id',
  factory: $StatementDetailsRoute._fromState,
);

mixin $StatementDetailsRoute on GoRouteData {
  static StatementDetailsRoute _fromState(GoRouterState state) =>
      StatementDetailsRoute(id: state.pathParameters['id']!);

  StatementDetailsRoute get _self => this as StatementDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/banking/statement/details/${Uri.encodeComponent(_self.id)}',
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

RouteBase get $taxDetailRoute => GoRouteData.$route(
  path: '/banking/tax/detail/:id',
  factory: $TaxDetailRoute._fromState,
);

mixin $TaxDetailRoute on GoRouteData {
  static TaxDetailRoute _fromState(GoRouterState state) =>
      TaxDetailRoute(id: state.pathParameters['id']!);

  TaxDetailRoute get _self => this as TaxDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/banking/tax/detail/${Uri.encodeComponent(_self.id)}',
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

RouteBase get $transferRequestKeyRoute => GoRouteData.$route(
  path: '/banking/transfer/key',
  factory: $TransferRequestKeyRoute._fromState,
);

mixin $TransferRequestKeyRoute on GoRouteData {
  static TransferRequestKeyRoute _fromState(GoRouterState state) =>
      const TransferRequestKeyRoute();

  @override
  String get location => GoRouteData.$location('/banking/transfer/key');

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

RouteBase get $transferRequestAmountRoute => GoRouteData.$route(
  path: '/banking/transfer/amount',
  factory: $TransferRequestAmountRoute._fromState,
);

mixin $TransferRequestAmountRoute on GoRouteData {
  static TransferRequestAmountRoute _fromState(GoRouterState state) =>
      const TransferRequestAmountRoute();

  @override
  String get location => GoRouteData.$location('/banking/transfer/amount');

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

RouteBase get $transferRequestConfirmationRoute => GoRouteData.$route(
  path: '/banking/transfer/confirmation',
  factory: $TransferRequestConfirmationRoute._fromState,
);

mixin $TransferRequestConfirmationRoute on GoRouteData {
  static TransferRequestConfirmationRoute _fromState(GoRouterState state) =>
      const TransferRequestConfirmationRoute();

  @override
  String get location =>
      GoRouteData.$location('/banking/transfer/confirmation');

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

RouteBase get $transferRequestResponseRoute => GoRouteData.$route(
  path: '/banking/transfer/response',
  factory: $TransferRequestResponseRoute._fromState,
);

mixin $TransferRequestResponseRoute on GoRouteData {
  static TransferRequestResponseRoute _fromState(GoRouterState state) =>
      const TransferRequestResponseRoute();

  @override
  String get location => GoRouteData.$location('/banking/transfer/response');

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

RouteBase get $statementsRoute => GoRouteData.$route(
  path: '/banking/statements',
  factory: $StatementsRoute._fromState,
);

mixin $StatementsRoute on GoRouteData {
  static StatementsRoute _fromState(GoRouterState state) =>
      const StatementsRoute();

  @override
  String get location => GoRouteData.$location('/banking/statements');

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

RouteBase get $pixKeyRegistrationRoute => GoRouteData.$route(
  path: '/banking/pix/key-registration',
  factory: $PixKeyRegistrationRoute._fromState,
);

mixin $PixKeyRegistrationRoute on GoRouteData {
  static PixKeyRegistrationRoute _fromState(GoRouterState state) =>
      const PixKeyRegistrationRoute();

  @override
  String get location => GoRouteData.$location('/banking/pix/key-registration');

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

RouteBase get $onboardingBankingRoute => GoRouteData.$route(
  path: '/banking/onboarding',
  factory: $OnboardingBankingRoute._fromState,
);

mixin $OnboardingBankingRoute on GoRouteData {
  static OnboardingBankingRoute _fromState(GoRouterState state) =>
      const OnboardingBankingRoute();

  @override
  String get location => GoRouteData.$location('/banking/onboarding');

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

RouteBase get $accountDetailsRoute => GoRouteData.$route(
  path: '/banking/account/details',
  factory: $AccountDetailsRoute._fromState,
);

mixin $AccountDetailsRoute on GoRouteData {
  static AccountDetailsRoute _fromState(GoRouterState state) =>
      const AccountDetailsRoute();

  @override
  String get location => GoRouteData.$location('/banking/account/details');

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

RouteBase get $pixClaimRoute => GoRouteData.$route(
  path: '/banking/pix/claim',
  factory: $PixClaimRoute._fromState,
);

mixin $PixClaimRoute on GoRouteData {
  static PixClaimRoute _fromState(GoRouterState state) => const PixClaimRoute();

  @override
  String get location => GoRouteData.$location('/banking/pix/claim');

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

RouteBase get $notificationsRoute => GoRouteData.$route(
  path: '/notifications',
  factory: $NotificationsRoute._fromState,
);

mixin $NotificationsRoute on GoRouteData {
  static NotificationsRoute _fromState(GoRouterState state) =>
      const NotificationsRoute();

  @override
  String get location => GoRouteData.$location('/notifications');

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

RouteBase get $notificationDetailsRoute => GoRouteData.$route(
  path: '/notifications/details/:id',
  factory: $NotificationDetailsRoute._fromState,
);

mixin $NotificationDetailsRoute on GoRouteData {
  static NotificationDetailsRoute _fromState(GoRouterState state) =>
      NotificationDetailsRoute(id: state.pathParameters['id']!);

  NotificationDetailsRoute get _self => this as NotificationDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/notifications/details/${Uri.encodeComponent(_self.id)}',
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
