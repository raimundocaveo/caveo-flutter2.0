import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../features/extract/extract_factory.dart';
import '../../../features/month_closure/month_closure_factory.dart';
import '../../../features/monthly_report/monthly_report_factory.dart';
import '../../../features/nps/model/nps_arguments.dart';
import '../../../features/nps/nps_factory.dart';
import '../../../features/renewal_subscription/renewal_subscription_factory.dart';
import '../../../shared/screens/forms/empresa/empresa_form.dart';

part 'misc_routes.g.dart';

/// Rotas de features adicionais (NPS, relatórios, assinatura, etc)
class MiscRoutes {
  static const nps = '/nps';
  static const monthClosure = '/month-closure';
  static const extract = '/extract';
  static const monthlyReport = '/monthly-report';
  static const renewalSubscription = '/renewal-subscription';
  static const companyForm = '/company-form';

  static final routes = [
    ...$appRoutes,
  ];
}

/// NPS route - Pesquisa de satisfação
/// Nota: Esta rota usa `extra` para passar NpsArguments
@TypedGoRoute<NpsRoute>(path: '/nps')
@immutable
class NpsRoute extends GoRouteData with $NpsRoute {
  const NpsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final npsArguments = state.extra as NpsArguments;
    return NpsFactory.nps(npsArguments: npsArguments);
  }
}

/// Month Closure route - Fechamento do mês
@TypedGoRoute<MonthClosureRoute>(path: '/month-closure')
@immutable
class MonthClosureRoute extends GoRouteData with $MonthClosureRoute {
  const MonthClosureRoute({this.id});

  final String? id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return MonthClosureFactory.monthClosure(id);
  }
}

/// Extract route - Extrato
@TypedGoRoute<ExtractRoute>(path: '/extract')
@immutable
class ExtractRoute extends GoRouteData with $ExtractRoute {
  const ExtractRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ExtractFactory.extract();
  }
}

/// Monthly Report route - Relatório mensal
@TypedGoRoute<MonthlyReportRoute>(path: '/monthly-report')
@immutable
class MonthlyReportRoute extends GoRouteData with $MonthlyReportRoute {
  const MonthlyReportRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return MonthlyReportFactory.monthlyReport();
  }
}

/// Renewal Subscription route - Renovação de assinatura
@TypedGoRoute<RenewalSubscriptionRoute>(path: '/renewal-subscription')
@immutable
class RenewalSubscriptionRoute extends GoRouteData with $RenewalSubscriptionRoute {
  const RenewalSubscriptionRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return RenewalSubscriptionFactory.renewalSubscription();
  }
}

/// Company Form route - Formulário de empresa
@TypedGoRoute<CompanyFormRoute>(path: '/company-form')
@immutable
class CompanyFormRoute extends GoRouteData with $CompanyFormRoute {
  const CompanyFormRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const CompanyForm();
  }
}
