enum BankingTaxStatus { paid, waiting, pending, expired, processing }

String getBankingStatusText(BankingTaxStatus? status) {
  switch (status) {
    case BankingTaxStatus.pending:
      return 'PENDENTE';
    case BankingTaxStatus.expired:
      return 'VENCIDO';
    case BankingTaxStatus.waiting:
      return 'AGUARDANDO_APROVACAO';
    case BankingTaxStatus.paid:
      return 'PAGO';
    case BankingTaxStatus.processing:
      return 'PROCESSANDO';
    default:
      return 'Desconhecido';
  }
}

class BankingTaxes {
  final int id;
  final String category;
  final DateTime deadline;
  final BankingTaxStatus status;
  final num value;
  final DateTime? paymentDate;

  BankingTaxes({
    required this.id,
    required this.category,
    required this.deadline,
    required this.status,
    required this.value,
    this.paymentDate,
  });

  factory BankingTaxes.fromMap(Map<String, dynamic> map) {
    return BankingTaxes(
      id: map['id'],
      category: map['category'],
      deadline: DateTime.parse(map['deadline']),
      status: _getBankingTaxStatus(map['status']),
      value: map['value'],
      paymentDate: map['paymentDate'] != null
          ? DateTime.parse(map['paymentDate'])
          : null,
    );
  }

  static BankingTaxStatus _getBankingTaxStatus(String status) {
    switch (status) {
      case 'PAGO':
        return BankingTaxStatus.paid;
      case 'AGUARDANDO_APROVACAO':
        return BankingTaxStatus.waiting;
      case 'PENDENTE':
        return BankingTaxStatus.pending;
      case 'VENCIDO':
        return BankingTaxStatus.expired;
      case 'PROCESSANDO':
        return BankingTaxStatus.processing;
      default:
        throw Exception('Unknown BankingTaxStatus: $status');
    }
  }
}
