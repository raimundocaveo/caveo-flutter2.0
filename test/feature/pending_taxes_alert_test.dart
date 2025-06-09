import 'package:flutter_test/flutter_test.dart';

enum AlertType { pending, paid, overdue, regular }

AlertType _renderAlert({
  required double pending,
  required double paid,
  required double overdue,
}) {
  if (overdue > 0) return AlertType.overdue;

  if (pending > 0) return AlertType.pending;

  if (paid > 0) return AlertType.paid;

  return AlertType.regular;
}

bool _proximoVencimento({
  required AlertType alert,
  required DateTime vencimento,
  required DateTime currentDate,
}) {
  if (alert != AlertType.pending) return false;

  final difference = vencimento.difference(currentDate).inDays;
  return difference <= 5;
}

void main() {
  final taxesDateLimit =
      DateTime(DateTime.now().year, DateTime.now().month, 20);

  test(
      'QUANDO TENHO PENDING E não TEM PAGO E não TEM VENCIDO, DEVE EXIBIR ALERTA DE TRIBUTOS Pendentes',
      () {
    final alert = _renderAlert(
      pending: 100.0,
      paid: 0.0,
      overdue: 0.0,
    );
    expect(alert, AlertType.pending);
  });

  test('Quando tem vencido deve exibir alerta de tributos vencidos', () {
    final alert = _renderAlert(
      pending: 0.0,
      paid: 0.0,
      overdue: 100.0,
    );
    expect(alert, AlertType.overdue);
  });

  test('Quando tem vencido, pago e pendente, a prioridade é vencido', () {
    final alert = _renderAlert(
      pending: 100.0,
      paid: 100.0,
      overdue: 100.0,
    );
    expect(alert, AlertType.overdue);
  });

  test(
      'Quando todos estao pagos, não tem pendente e não tem vencido, não deve exibir alerta "Tributos quitados"',
      () {
    final alert = _renderAlert(
      pending: 00.0,
      paid: 100.0,
      overdue: 00.0,
    );
    expect(alert, AlertType.paid);
  });

  test(
      'Quando tem pendente e 5 dias para o vencimento, deve exibir alerta de tributos pendentes',
      () {
    final alert = _renderAlert(
      pending: 100.0,
      paid: 0.0,
      overdue: 0.0,
    );

    final checkProximoVencimento = _proximoVencimento(
      alert: alert,
      vencimento: taxesDateLimit,
      currentDate: DateTime(DateTime.now().year, DateTime.now().month, 10),
    );

    expect(checkProximoVencimento, false);
  });

  test(
      "Quando tem pendente, porem sao mais de 5 dias para o vencimento, deve exibir o alerta 'Tributos disponiveis' ",
      () {
    final alert = _renderAlert(
      pending: 100.0,
      paid: 0.0,
      overdue: 0.0,
    );

    final overdueDate = DateTime(DateTime.now().year, DateTime.now().month, 18);

    final checkProximoVencimento = _proximoVencimento(
      alert: alert,
      vencimento: taxesDateLimit,
      currentDate: overdueDate,
    );

    expect(checkProximoVencimento, true);
  });
}
