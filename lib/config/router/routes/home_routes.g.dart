// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $homeRoute,
  $homeErrorRoute,
  $menuRoute,
  $termsRoute,
  $errorRoute,
  $connectionRoute,
];

RouteBase get $homeRoute =>
    GoRouteData.$route(path: '/home', factory: $HomeRoute._fromState);

mixin $HomeRoute on GoRouteData {
  static HomeRoute _fromState(GoRouterState state) => const HomeRoute();

  @override
  String get location => GoRouteData.$location('/home');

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

RouteBase get $homeErrorRoute => GoRouteData.$route(
  path: '/home/error',
  factory: $HomeErrorRoute._fromState,
);

mixin $HomeErrorRoute on GoRouteData {
  static HomeErrorRoute _fromState(GoRouterState state) =>
      const HomeErrorRoute();

  @override
  String get location => GoRouteData.$location('/home/error');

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

RouteBase get $menuRoute =>
    GoRouteData.$route(path: '/menu', factory: $MenuRoute._fromState);

mixin $MenuRoute on GoRouteData {
  static MenuRoute _fromState(GoRouterState state) => const MenuRoute();

  @override
  String get location => GoRouteData.$location('/menu');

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

RouteBase get $termsRoute =>
    GoRouteData.$route(path: '/terms', factory: $TermsRoute._fromState);

mixin $TermsRoute on GoRouteData {
  static TermsRoute _fromState(GoRouterState state) =>
      TermsRoute(from: state.uri.queryParameters['from']);

  TermsRoute get _self => this as TermsRoute;

  @override
  String get location => GoRouteData.$location(
    '/terms',
    queryParams: {if (_self.from != null) 'from': _self.from},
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

RouteBase get $errorRoute =>
    GoRouteData.$route(path: '/error', factory: $ErrorRoute._fromState);

mixin $ErrorRoute on GoRouteData {
  static ErrorRoute _fromState(GoRouterState state) => ErrorRoute(
    title: state.uri.queryParameters['title'],
    message: state.uri.queryParameters['message'],
  );

  ErrorRoute get _self => this as ErrorRoute;

  @override
  String get location => GoRouteData.$location(
    '/error',
    queryParams: {
      if (_self.title != null) 'title': _self.title,
      if (_self.message != null) 'message': _self.message,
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

RouteBase get $connectionRoute => GoRouteData.$route(
  path: '/connection',
  factory: $ConnectionRoute._fromState,
);

mixin $ConnectionRoute on GoRouteData {
  static ConnectionRoute _fromState(GoRouterState state) =>
      const ConnectionRoute();

  @override
  String get location => GoRouteData.$location('/connection');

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
