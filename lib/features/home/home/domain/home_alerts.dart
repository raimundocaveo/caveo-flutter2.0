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

  void addPendingClosingAlert({required String taxDueDate}) {
    _addHomeAlert(
      alertType: AlertType.warning,
      'Seus tributos vencem em $taxDueDate. Lembre-se de pagar até essa data para evitar juros e multas.',
      onTap: () => MobileRouter.pushNamed(
        BankingFactory.listTaxesRoute,
      ),
    );
  }

  void addPendingAlert() {
    _addHomeAlert(
      alertType: AlertType.success,
      'Seus tributos já estão disponíveis para pagamento. Pode ficar tranquilo(a)!',
      onTap: () => MobileRouter.pushNamed(
        BankingFactory.listTaxesRoute,
      ),
    );
  }

  void addOverdueTax() {
    _addHomeAlert(
      alertType: AlertType.error,
      'Você tem tributos vencidos da sua empresa. Que tal recalcular agora e regularizar a situação?',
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
