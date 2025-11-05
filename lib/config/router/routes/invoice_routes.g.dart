// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $invoiceRoute,
  $invoiceValueRoute,
  $invoiceDescriptionRoute,
  $invoiceReviewRoute,
  $invoiceIssueDateRoute,
  $invoiceDetailRoute,
  $invoiceEditReviewRoute,
  $invoiceDuplicateReviewRoute,
  $payerRoute,
  $businessPayerRoute,
  $businessPayerResumeRoute,
  $businessPayerEmailRoute,
  $businessPayerFeedbackRoute,
  $naturalPersonPayerDataRoute,
  $naturalPersonPayerAddressRoute,
  $naturalPersonPayerResumeRoute,
  $naturalPersonPayerFeedbackRoute,
  $serviceProvisionCityRoute,
  $serviceProvisionAddressAllowedRoute,
];

RouteBase get $invoiceRoute =>
    GoRouteData.$route(path: '/invoice', factory: $InvoiceRoute._fromState);

mixin $InvoiceRoute on GoRouteData {
  static InvoiceRoute _fromState(GoRouterState state) => const InvoiceRoute();

  @override
  String get location => GoRouteData.$location('/invoice');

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

RouteBase get $invoiceValueRoute => GoRouteData.$route(
  path: '/invoice/value',
  factory: $InvoiceValueRoute._fromState,
);

mixin $InvoiceValueRoute on GoRouteData {
  static InvoiceValueRoute _fromState(GoRouterState state) =>
      const InvoiceValueRoute();

  @override
  String get location => GoRouteData.$location('/invoice/value');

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

RouteBase get $invoiceDescriptionRoute => GoRouteData.$route(
  path: '/invoice/description',
  factory: $InvoiceDescriptionRoute._fromState,
);

mixin $InvoiceDescriptionRoute on GoRouteData {
  static InvoiceDescriptionRoute _fromState(GoRouterState state) =>
      const InvoiceDescriptionRoute();

  @override
  String get location => GoRouteData.$location('/invoice/description');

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

RouteBase get $invoiceReviewRoute => GoRouteData.$route(
  path: '/invoice/review',
  factory: $InvoiceReviewRoute._fromState,
);

mixin $InvoiceReviewRoute on GoRouteData {
  static InvoiceReviewRoute _fromState(GoRouterState state) =>
      const InvoiceReviewRoute();

  @override
  String get location => GoRouteData.$location('/invoice/review');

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

RouteBase get $invoiceIssueDateRoute => GoRouteData.$route(
  path: '/invoice/issue-date',
  factory: $InvoiceIssueDateRoute._fromState,
);

mixin $InvoiceIssueDateRoute on GoRouteData {
  static InvoiceIssueDateRoute _fromState(GoRouterState state) =>
      const InvoiceIssueDateRoute();

  @override
  String get location => GoRouteData.$location('/invoice/issue-date');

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

RouteBase get $invoiceDetailRoute => GoRouteData.$route(
  path: '/invoice/detail',
  factory: $InvoiceDetailRoute._fromState,
);

mixin $InvoiceDetailRoute on GoRouteData {
  static InvoiceDetailRoute _fromState(GoRouterState state) =>
      InvoiceDetailRoute(
        id: state.uri.queryParameters['id'],
        emitSuccess: _$convertMapValue(
          'emit-success',
          state.uri.queryParameters,
          _$boolConverter,
        ),
      );

  InvoiceDetailRoute get _self => this as InvoiceDetailRoute;

  @override
  String get location => GoRouteData.$location(
    '/invoice/detail',
    queryParams: {
      if (_self.id != null) 'id': _self.id,
      if (_self.emitSuccess != null)
        'emit-success': _self.emitSuccess!.toString(),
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

RouteBase get $invoiceEditReviewRoute => GoRouteData.$route(
  path: '/invoice/edit/review',
  factory: $InvoiceEditReviewRoute._fromState,
);

mixin $InvoiceEditReviewRoute on GoRouteData {
  static InvoiceEditReviewRoute _fromState(GoRouterState state) =>
      const InvoiceEditReviewRoute();

  @override
  String get location => GoRouteData.$location('/invoice/edit/review');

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

RouteBase get $invoiceDuplicateReviewRoute => GoRouteData.$route(
  path: '/invoice/duplicate/review',
  factory: $InvoiceDuplicateReviewRoute._fromState,
);

mixin $InvoiceDuplicateReviewRoute on GoRouteData {
  static InvoiceDuplicateReviewRoute _fromState(GoRouterState state) =>
      const InvoiceDuplicateReviewRoute();

  @override
  String get location => GoRouteData.$location('/invoice/duplicate/review');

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

RouteBase get $payerRoute =>
    GoRouteData.$route(path: '/payer', factory: $PayerRoute._fromState);

mixin $PayerRoute on GoRouteData {
  static PayerRoute _fromState(GoRouterState state) => const PayerRoute();

  @override
  String get location => GoRouteData.$location('/payer');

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

RouteBase get $businessPayerRoute => GoRouteData.$route(
  path: '/business/payer',
  factory: $BusinessPayerRoute._fromState,
);

mixin $BusinessPayerRoute on GoRouteData {
  static BusinessPayerRoute _fromState(GoRouterState state) =>
      const BusinessPayerRoute();

  @override
  String get location => GoRouteData.$location('/business/payer');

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

RouteBase get $businessPayerResumeRoute => GoRouteData.$route(
  path: '/business/payer/resume',
  factory: $BusinessPayerResumeRoute._fromState,
);

mixin $BusinessPayerResumeRoute on GoRouteData {
  static BusinessPayerResumeRoute _fromState(GoRouterState state) =>
      const BusinessPayerResumeRoute();

  @override
  String get location => GoRouteData.$location('/business/payer/resume');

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

RouteBase get $businessPayerEmailRoute => GoRouteData.$route(
  path: '/business/payer/email',
  factory: $BusinessPayerEmailRoute._fromState,
);

mixin $BusinessPayerEmailRoute on GoRouteData {
  static BusinessPayerEmailRoute _fromState(GoRouterState state) =>
      const BusinessPayerEmailRoute();

  @override
  String get location => GoRouteData.$location('/business/payer/email');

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

RouteBase get $businessPayerFeedbackRoute => GoRouteData.$route(
  path: '/business/payer/feedback',
  factory: $BusinessPayerFeedbackRoute._fromState,
);

mixin $BusinessPayerFeedbackRoute on GoRouteData {
  static BusinessPayerFeedbackRoute _fromState(GoRouterState state) =>
      const BusinessPayerFeedbackRoute();

  @override
  String get location => GoRouteData.$location('/business/payer/feedback');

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

RouteBase get $naturalPersonPayerDataRoute => GoRouteData.$route(
  path: '/personal/payer/data',
  factory: $NaturalPersonPayerDataRoute._fromState,
);

mixin $NaturalPersonPayerDataRoute on GoRouteData {
  static NaturalPersonPayerDataRoute _fromState(GoRouterState state) =>
      const NaturalPersonPayerDataRoute();

  @override
  String get location => GoRouteData.$location('/personal/payer/data');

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

RouteBase get $naturalPersonPayerAddressRoute => GoRouteData.$route(
  path: '/personal/payer/address',
  factory: $NaturalPersonPayerAddressRoute._fromState,
);

mixin $NaturalPersonPayerAddressRoute on GoRouteData {
  static NaturalPersonPayerAddressRoute _fromState(GoRouterState state) =>
      const NaturalPersonPayerAddressRoute();

  @override
  String get location => GoRouteData.$location('/personal/payer/address');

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

RouteBase get $naturalPersonPayerResumeRoute => GoRouteData.$route(
  path: '/personal/payer/resume',
  factory: $NaturalPersonPayerResumeRoute._fromState,
);

mixin $NaturalPersonPayerResumeRoute on GoRouteData {
  static NaturalPersonPayerResumeRoute _fromState(GoRouterState state) =>
      const NaturalPersonPayerResumeRoute();

  @override
  String get location => GoRouteData.$location('/personal/payer/resume');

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

RouteBase get $naturalPersonPayerFeedbackRoute => GoRouteData.$route(
  path: '/personal/payer/feedback',
  factory: $NaturalPersonPayerFeedbackRoute._fromState,
);

mixin $NaturalPersonPayerFeedbackRoute on GoRouteData {
  static NaturalPersonPayerFeedbackRoute _fromState(GoRouterState state) =>
      const NaturalPersonPayerFeedbackRoute();

  @override
  String get location => GoRouteData.$location('/personal/payer/feedback');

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

RouteBase get $serviceProvisionCityRoute => GoRouteData.$route(
  path: '/service/provision/city',
  factory: $ServiceProvisionCityRoute._fromState,
);

mixin $ServiceProvisionCityRoute on GoRouteData {
  static ServiceProvisionCityRoute _fromState(GoRouterState state) =>
      const ServiceProvisionCityRoute();

  @override
  String get location => GoRouteData.$location('/service/provision/city');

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

RouteBase get $serviceProvisionAddressAllowedRoute => GoRouteData.$route(
  path: '/service/provision/cities/allowed',
  factory: $ServiceProvisionAddressAllowedRoute._fromState,
);

mixin $ServiceProvisionAddressAllowedRoute on GoRouteData {
  static ServiceProvisionAddressAllowedRoute _fromState(GoRouterState state) =>
      const ServiceProvisionAddressAllowedRoute();

  @override
  String get location =>
      GoRouteData.$location('/service/provision/cities/allowed');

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
