import 'dart:ui';
import 'package:flutter/widgets.dart';
import '../../../../design-system/ui/alert/alert.dart';
import '../../../../support/utils/mobile_router.dart';
import '../../../banking/banking_factory.dart';

final class HomeAlerts {
  final String message;
  final VoidCallback? onTap;
  final int priority;
  AlertType alertType = AlertType.warning;

  HomeAlerts({
    required this.message,
    required this.alertType,
    this.onTap,
    this.priority = 0,
  });
}

class ListHomeAlerts {
  final List<HomeAlerts> alerts;

  ListHomeAlerts({required this.alerts});

  List<HomeAlerts> get sortedByPriority {
    final sorted = List<HomeAlerts>.from(alerts);
    sorted.sort((a, b) => b.priority.compareTo(a.priority));
    return sorted;
  }

  void _addHomeAlert(String message,
      {VoidCallback? onTap, int priority = 0, required AlertType alertType}) {
    final clampedPriority = priority.clamp(0, 10);
    alerts.add(
      HomeAlerts(
        message: message,
        onTap: onTap,
        priority: clampedPriority,
        alertType: alertType,
      ),
    );
  }

  void addPendingClosingAlert({
    required String taxDueDate,
    required bool automaticPayment,
    required double accountBalance,
    required double totalTaxValue,
  }) {
    final hasAccountBalanceToPay = accountBalance >= totalTaxValue;

    final hasNotBalanceWithAutomaticPayment =
        automaticPayment && !hasAccountBalanceToPay;

    final hasBalanceToPayWithAutomaticPayment =
        automaticPayment && hasAccountBalanceToPay;

    if (hasNotBalanceWithAutomaticPayment) {
      return _addHomeAlert(
        'Tributos agendados para $taxDueDate. Adicione saldo e evite falhas no pagamento.',
        alertType: AlertType.warning,
        onTap: () => MobileRouter.pushNamed(
          BankingFactory.listTaxesRoute,
        ),
      );
    }

    if (hasBalanceToPayWithAutomaticPayment) {
      return _addHomeAlert(
        'Seus tributos já estão agendados para pagamento automático a partir de $taxDueDate.',
        alertType: AlertType.success,
        onTap: () => MobileRouter.pushNamed(
          BankingFactory.listTaxesRoute,
        ),
      );
    }

    _addHomeAlert(
      alertType: AlertType.warning,
      'Seus tributos vencem em $taxDueDate. Lembre-se de pagar até essa data para evitar juros e multas.',
      onTap: () => MobileRouter.pushNamed(
        BankingFactory.listTaxesRoute,
      ),
    );
    return;
  }

  void addPendingAlert({
    required bool automaticPayment,
    required String taxDueDate,
  }) {
    final message = automaticPayment
        ? 'Seus tributos já estão agendados para pagamento automático a partir de $taxDueDate. Pode ficar tranquilo(a)!.'
        : 'Seus tributos já estão disponíveis para pagamento. Pode ficar tranquilo(a)!';
    _addHomeAlert(
      alertType: AlertType.success,
      message,
      onTap: () => MobileRouter.pushNamed(
        BankingFactory.listTaxesRoute,
      ),
    );
  }

  void addOverdueTax({
    required bool automaticPayment,
    required double accountBalance,
    required double totalTaxValue,
  }) {
    final hasAccountBalanceToPay = accountBalance >= totalTaxValue;

    final hasAccountBalanceToPayWithAutomaticPayment =
        automaticPayment && hasAccountBalanceToPay;

    final hasAccountBalanceToPayWithoutAutomaticPayment =
        !automaticPayment && hasAccountBalanceToPay;

    if (hasAccountBalanceToPayWithoutAutomaticPayment) {
      return _addHomeAlert(
        'Você tem tributos vencidos. Que tal recalcular agora e realizar a situação?',
        alertType: AlertType.error,
        onTap: () => MobileRouter.pushNamed(
          BankingFactory.listTaxesRoute,
        ),
      );
    }

    if (!hasAccountBalanceToPayWithAutomaticPayment) {
      return _addHomeAlert(
        'Pagamento dos tributos não realizado por falta de saldo. Transfira agora e evite atrasos.',
        alertType: AlertType.error,
        onTap: () => MobileRouter.pushNamed(
          BankingFactory.listTaxesRoute,
        ),
      );
    }

    _addHomeAlert(
      alertType: AlertType.error,
      'Você tem tributos vencidos. Que tal recalcular agora e realizar a situação?',
      onTap: () => MobileRouter.pushNamed(
        BankingFactory.listTaxesRoute,
      ),
    );
  }

  void addPaidTax() {
    _addHomeAlert(
      alertType: AlertType.success,
      'Tudo certo! Os tributos foram quitados com sucesso. Agora é só ficar tranquilo(a).',
      onTap: () => MobileRouter.pushNamed(
        BankingFactory.listTaxesRoute,
      ),
    );
  }
}
