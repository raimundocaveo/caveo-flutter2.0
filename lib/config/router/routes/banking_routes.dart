import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../features/banking/banking_factory.dart';
import '../../../features/notifications/notifications_factory.dart';

part 'banking_routes.g.dart';

/// Rotas bancárias e de pagamentos
class BankingRoutes {
  static const listTaxes = '/banking/taxes';
  static const payTaxes = '/banking/taxes/pay';
  static const payTaxesConfirmation = '/banking/taxes/pay/confirmation';
  static const statementDetails = '/banking/statement/details';
  static const taxDetail = '/banking/tax/detail';
  static const transferRequestKey = '/banking/transfer/key';
  static const transferRequestAmount = '/banking/transfer/amount';
  static const transferRequestConfirmation = '/banking/transfer/confirmation';
  static const transferRequestResponse = '/banking/transfer/response';
  static const statements = '/banking/statements';
  static const pixKeyRegistration = '/banking/pix/key-registration';
  static const onboardingBanking = '/banking/onboarding';
  static const accountDetails = '/banking/account/details';
  static const pixClaim = '/banking/pix/claim';
  static const notifications = '/notifications';
  static const notificationDetails = '/notifications/details';

  static final routes = [
    ...$appRoutes,
  ];
}

/// List Taxes route - Lista de tributos
@TypedGoRoute<ListTaxesRoute>(path: '/banking/taxes')
@immutable
class ListTaxesRoute extends GoRouteData with $ListTaxesRoute {
  const ListTaxesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BankingFactory.taxesList();
  }
}

/// Pay Taxes route - Pagamento de tributos
@TypedGoRoute<PayTaxesRoute>(path: '/banking/taxes/pay')
@immutable
class PayTaxesRoute extends GoRouteData with $PayTaxesRoute {
  const PayTaxesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BankingFactory.payTaxes();
  }
}

/// Pay Taxes Confirmation route - Confirmação de pagamento de tributos
@TypedGoRoute<PayTaxesConfirmationRoute>(path: '/banking/taxes/pay/confirmation')
@immutable
class PayTaxesConfirmationRoute extends GoRouteData with $PayTaxesConfirmationRoute {
  const PayTaxesConfirmationRoute({this.isMultiple = false});

  final bool isMultiple;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BankingFactory.payTaxesConfirmation(isMultiple);
  }
}

/// Statement Details route - Detalhes do extrato
@TypedGoRoute<StatementDetailsRoute>(path: '/banking/statement/details/:id')
@immutable
class StatementDetailsRoute extends GoRouteData with $StatementDetailsRoute {
  const StatementDetailsRoute({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BankingFactory.statementDetails(id);
  }
}

/// Tax Detail route - Detalhes do tributo
@TypedGoRoute<TaxDetailRoute>(path: '/banking/tax/detail/:id')
@immutable
class TaxDetailRoute extends GoRouteData with $TaxDetailRoute {
  const TaxDetailRoute({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BankingFactory.taxDetail(id);
  }
}

/// Transfer Request Key route - Transferência por chave Pix
/// Nota: Esta rota usa `extra` para passar dados complexos
@TypedGoRoute<TransferRequestKeyRoute>(path: '/banking/transfer/key')
@immutable
class TransferRequestKeyRoute extends GoRouteData with $TransferRequestKeyRoute {
  const TransferRequestKeyRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final extra = state.extra as Map<String, dynamic>;
    return BankingFactory.transferRequestKey(
      extra['amount'] as num,
      extra['pixKey'] as String?,
      extra['documentNumber'] as String,
    );
  }
}

/// Transfer Request Amount route - Valor da transferência
@TypedGoRoute<TransferRequestAmountRoute>(path: '/banking/transfer/amount')
@immutable
class TransferRequestAmountRoute extends GoRouteData with $TransferRequestAmountRoute {
  const TransferRequestAmountRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BankingFactory.transferRequestAmount();
  }
}

/// Transfer Request Confirmation route - Confirmação de transferência
/// Nota: Esta rota usa `extra` para passar dados complexos
@TypedGoRoute<TransferRequestConfirmationRoute>(path: '/banking/transfer/confirmation')
@immutable
class TransferRequestConfirmationRoute extends GoRouteData with $TransferRequestConfirmationRoute {
  const TransferRequestConfirmationRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final extra = state.extra as Map<String, dynamic>;
    return BankingFactory.transferRequestConfirmation(
      extra['amount'] as double,
      extra['pixKey'] as String,
      extra['documentNumber'] as String,
    );
  }
}

/// Transfer Request Response route - Resposta da transferência
/// Nota: Esta rota usa `extra` para passar o valor total
@TypedGoRoute<TransferRequestResponseRoute>(path: '/banking/transfer/response')
@immutable
class TransferRequestResponseRoute extends GoRouteData with $TransferRequestResponseRoute {
  const TransferRequestResponseRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final totalValue = state.extra as num;
    return BankingFactory.transferRequestResponse(totalValue);
  }
}

/// Statements route - Extrato bancário
@TypedGoRoute<StatementsRoute>(path: '/banking/statements')
@immutable
class StatementsRoute extends GoRouteData with $StatementsRoute {
  const StatementsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BankingFactory.statements();
  }
}

/// Pix Key Registration route - Cadastro de chave Pix
/// Nota: Esta rota usa `extra` para passar dados complexos
@TypedGoRoute<PixKeyRegistrationRoute>(path: '/banking/pix/key-registration')
@immutable
class PixKeyRegistrationRoute extends GoRouteData with $PixKeyRegistrationRoute {
  const PixKeyRegistrationRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final extra = state.extra as Map<String, dynamic>;
    return BankingFactory.pixKeyRegistration(
      extra['total'] as num,
      extra['pixKey'] as String,
      extra['documentNumber'] as String,
    );
  }
}

/// Onboarding Banking route - Onboarding bancário
@TypedGoRoute<OnboardingBankingRoute>(path: '/banking/onboarding')
@immutable
class OnboardingBankingRoute extends GoRouteData with $OnboardingBankingRoute {
  const OnboardingBankingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BankingFactory.onboardingBanking();
  }
}

/// Account Details route - Detalhes da conta
@TypedGoRoute<AccountDetailsRoute>(path: '/banking/account/details')
@immutable
class AccountDetailsRoute extends GoRouteData with $AccountDetailsRoute {
  const AccountDetailsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BankingFactory.accountDetails();
  }
}

/// Pix Claim route - Reivindicação de chave Pix
@TypedGoRoute<PixClaimRoute>(path: '/banking/pix/claim')
@immutable
class PixClaimRoute extends GoRouteData with $PixClaimRoute {
  const PixClaimRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BankingFactory.pixClaim();
  }
}

/// Notifications route - Lista de notificações
@TypedGoRoute<NotificationsRoute>(path: '/notifications')
@immutable
class NotificationsRoute extends GoRouteData with $NotificationsRoute {
  const NotificationsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return NotificationsFactory.notificationsList();
  }
}

/// Notification Details route - Detalhes da notificação
@TypedGoRoute<NotificationDetailsRoute>(path: '/notifications/details/:id')
@immutable
class NotificationDetailsRoute extends GoRouteData with $NotificationDetailsRoute {
  const NotificationDetailsRoute({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return NotificationsFactory.notificationDetails(id);
  }
}
