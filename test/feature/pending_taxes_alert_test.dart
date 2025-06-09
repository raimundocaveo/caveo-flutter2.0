import 'package:caveo/features/banking/models/taxes.dart';
import 'package:caveo/features/home/home/domain/pending_taxes_alert.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final taxesDateLimit =
      DateTime(DateTime.now().year, DateTime.now().month, 20);

  BankingTaxes createPendingTax() {
    return BankingTaxes(
      id: 2,
      category: 'IR',
      deadline: taxesDateLimit,
      status: BankingTaxStatus.pending,
      value: 200.0,
      year: DateTime.now().year.toString(),
      month: DateTime.april,
    );
  }

  BankingTaxes createPaidTax() {
    return BankingTaxes(
      id: 3,
      category: 'FGTS',
      deadline: taxesDateLimit,
      status: BankingTaxStatus.paid,
      value: 300.0,
      year: DateTime.now().year.toString(),
      month: DateTime.april,
    );
  }

  BankingTaxes createOverdueTax() {
    return BankingTaxes(
      id: 4,
      category: 'ISS',
      deadline: taxesDateLimit,
      status: BankingTaxStatus.expired,
      value: 400.0,
      year: DateTime.now().year.toString(),
      month: DateTime.april,
    );
  }

  test(
      'quando tenho pending e não tem pago e não tem vencido, deve exibir alerta de tributos pendentes',
      () {
    final taxes = PendingTaxesAlert();

    final alert = taxes.execute(results: [createPendingTax()]);
    expect(alert, PendingAlertType.pending);
  });

  test('Quando tem vencido deve exibir alerta de tributos vencidos', () {
    final alert = PendingTaxesAlert().execute(
      results: [createOverdueTax()],
    );
    expect(alert, PendingAlertType.overdue);
  });

  test('Quando tem vencido, pago e pendente, a prioridade é vencido', () {
    final alert = PendingTaxesAlert().execute(
      results: [
        createOverdueTax(),
        createPaidTax(),
        createPendingTax(),
      ],
    );
    expect(alert, PendingAlertType.overdue);
  });

  test(
      'Quando todos estao pagos, não tem pendente e não tem vencido, não deve exibir alerta "Tributos quitados"',
      () {
    final alert = PendingTaxesAlert().execute(
      results: [createPaidTax()],
    );
    expect(alert, PendingAlertType.paid);
  });

  test(
      'Quando tem pendente e 5 dias para o vencimento, deve exibir alerta de tributos pendentes',
      () {
    final pendingTax = PendingTaxesAlert();

    final alert = pendingTax.execute(
      results: [createPendingTax()],
    );

    final checkProximoVencimento = pendingTax.proximoVencimento(
      alert: alert,
      vencimento: taxesDateLimit,
      currentDate: DateTime(DateTime.now().year, DateTime.now().month, 10),
    );

    expect(checkProximoVencimento, false);
  });

  test(
      "Quando tem pendente, porem sao mais de 5 dias para o vencimento, deve exibir o alerta 'Tributos disponiveis' ",
      () {
    final pendingTax = PendingTaxesAlert();

    final alert = pendingTax.execute(
      results: [createPendingTax()],
    );

    final overdueDate = DateTime(DateTime.now().year, DateTime.now().month, 18);

    final checkProximoVencimento = pendingTax.proximoVencimento(
      alert: alert,
      vencimento: taxesDateLimit,
      currentDate: overdueDate,
    );

    expect(checkProximoVencimento, true);
  });
}
