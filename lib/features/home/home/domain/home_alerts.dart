import 'dart:ui';
import 'package:flutter/widgets.dart';
import '../../../../config/router/app_router.dart';
import '../../../../config/router/routes/banking_routes.dart';
import '../../../../design-system/ui/alert/alert.dart';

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
      final context = AppRouter.currentContext;
      if (context != null) {
        return _addHomeAlert(
          'Tributos agendados para $taxDueDate. Adicione saldo e evite falhas no pagamento.',
          alertType: AlertType.warning,
          onTap: () => ListTaxesRoute().push(context),
        );
      }
    }

    if (hasBalanceToPayWithAutomaticPayment) {
      final context = AppRouter.currentContext;
      if (context != null) {
      return _addHomeAlert(
        'Seus tributos já estão agendados para pagamento automático a partir de $taxDueDate.',
        alertType: AlertType.success,
        onTap: () => ListTaxesRoute().push(context),
        );
      }
    }

    final context = AppRouter.currentContext;
    
    if (context != null) {
      _addHomeAlert(
        alertType: AlertType.warning,
        'Seus tributos vencem em $taxDueDate. Lembre-se de pagar até essa data para evitar juros e multas.',
        onTap: () => ListTaxesRoute().push(context),
      );
    }
    return;
  }

  void addPendingAlert({
    required bool automaticPayment,
    required String taxDueDate,
  }) {
    final context = AppRouter.currentContext;
    if (context != null) {
    _addHomeAlert(
      alertType: AlertType.success,
      'Seus tributos já estão disponíveis para pagamento. Pode ficar tranquilo(a)!',
      onTap: () => ListTaxesRoute().push(context),
      );
    }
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
      final context = AppRouter.currentContext;
      if (context != null) {
      return _addHomeAlert(
        'Você tem tributos vencidos. Que tal recalcular agora e realizar a situação?',
        alertType: AlertType.error,
        onTap: () => ListTaxesRoute().push(context),
        );
      }
    }

    if (!hasAccountBalanceToPayWithAutomaticPayment) {
      final context = AppRouter.currentContext;
      if (context != null) {
      return _addHomeAlert(
        'Pagamento dos tributos não realizado por falta de saldo. Transfira agora e evite atrasos.',
        alertType: AlertType.error,
        onTap: () => ListTaxesRoute().push(context),
        );
      }
    }

    final context = AppRouter.currentContext;
    if (context != null) {
    _addHomeAlert(
      alertType: AlertType.error,
      'Você tem tributos vencidos. Que tal recalcular agora e realizar a situação?',
      onTap: () => ListTaxesRoute().push(context),
      );
    }
  }

  void addPaidTax() {
    final context = AppRouter.currentContext;
    if (context != null) {
    _addHomeAlert(
      alertType: AlertType.success,
      'Tudo certo! Os tributos foram quitados com sucesso. Agora é só ficar tranquilo(a).',
      onTap: () => ListTaxesRoute().push(context),
      );
    }
  }
}
