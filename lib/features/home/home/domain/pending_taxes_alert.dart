import '../../../banking/models/taxes.dart';

enum PendingAlertType { pending, paid, overdue, regular }

class PendingTaxesAlert {
  static final taxesDateLimit =
      DateTime(DateTime.now().year, DateTime.now().month, 20);

  List<BankingTaxes> _getPendingTaxes({
    required List<BankingTaxes> results,
  }) {
    return results
        .where((tax) => tax.status == BankingTaxStatus.pending)
        .toList();
  }

  PendingAlertType execute({
    required List<BankingTaxes> results,
  }) {
    final pending = _getPendingTaxes(results: results)
        .fold<double>(0.0, (sum, tax) => sum + tax.value);

    final paid = results
        .where((tax) => tax.status == BankingTaxStatus.paid)
        .fold<double>(0.0, (sum, tax) => sum + tax.value);

    final overdue = results
        .where((tax) => tax.status == BankingTaxStatus.expired)
        .fold<double>(0.0, (sum, tax) => sum + tax.value);

    return _renderAlert(
      pending: pending,
      paid: paid,
      overdue: overdue,
    );
  }

  DateTime getClosestPendingTax({
    required List<BankingTaxes> results,
  }) {
    _getPendingTaxes(results: results)
        .sort((a, b) => b.deadline.compareTo(a.deadline));

    return results.first.deadline;
  }

  bool proximoVencimento({
    required PendingAlertType alert,
    required DateTime vencimento,
    required DateTime currentDate,
  }) {
    if (alert != PendingAlertType.pending) return false;

    final difference = vencimento.difference(currentDate).inDays;
    return difference <= 5;
  }

  PendingAlertType _renderAlert({
    required double pending,
    required double paid,
    required double overdue,
  }) {
    if (overdue > 0.0) return PendingAlertType.overdue;

    if (pending > 0.0) return PendingAlertType.pending;

    if (paid > 0.0) return PendingAlertType.paid;

    return PendingAlertType.regular;
  }
}
