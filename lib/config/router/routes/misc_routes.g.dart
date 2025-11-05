// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'misc_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $npsRoute,
  $monthClosureRoute,
  $extractRoute,
  $monthlyReportRoute,
  $renewalSubscriptionRoute,
  $companyFormRoute,
];

RouteBase get $npsRoute =>
    GoRouteData.$route(path: '/nps', factory: $NpsRoute._fromState);

mixin $NpsRoute on GoRouteData {
  static NpsRoute _fromState(GoRouterState state) => const NpsRoute();

  @override
  String get location => GoRouteData.$location('/nps');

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

RouteBase get $monthClosureRoute => GoRouteData.$route(
  path: '/month-closure',
  factory: $MonthClosureRoute._fromState,
);

mixin $MonthClosureRoute on GoRouteData {
  static MonthClosureRoute _fromState(GoRouterState state) =>
      MonthClosureRoute(id: state.uri.queryParameters['id']);

  MonthClosureRoute get _self => this as MonthClosureRoute;

  @override
  String get location => GoRouteData.$location(
    '/month-closure',
    queryParams: {if (_self.id != null) 'id': _self.id},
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

RouteBase get $extractRoute =>
    GoRouteData.$route(path: '/extract', factory: $ExtractRoute._fromState);

mixin $ExtractRoute on GoRouteData {
  static ExtractRoute _fromState(GoRouterState state) => const ExtractRoute();

  @override
  String get location => GoRouteData.$location('/extract');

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

RouteBase get $monthlyReportRoute => GoRouteData.$route(
  path: '/monthly-report',
  factory: $MonthlyReportRoute._fromState,
);

mixin $MonthlyReportRoute on GoRouteData {
  static MonthlyReportRoute _fromState(GoRouterState state) =>
      const MonthlyReportRoute();

  @override
  String get location => GoRouteData.$location('/monthly-report');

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

RouteBase get $renewalSubscriptionRoute => GoRouteData.$route(
  path: '/renewal-subscription',
  factory: $RenewalSubscriptionRoute._fromState,
);

mixin $RenewalSubscriptionRoute on GoRouteData {
  static RenewalSubscriptionRoute _fromState(GoRouterState state) =>
      const RenewalSubscriptionRoute();

  @override
  String get location => GoRouteData.$location('/renewal-subscription');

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

RouteBase get $companyFormRoute => GoRouteData.$route(
  path: '/company-form',
  factory: $CompanyFormRoute._fromState,
);

mixin $CompanyFormRoute on GoRouteData {
  static CompanyFormRoute _fromState(GoRouterState state) =>
      const CompanyFormRoute();

  @override
  String get location => GoRouteData.$location('/company-form');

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
