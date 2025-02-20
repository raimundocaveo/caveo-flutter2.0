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

int getMonthInInt(String month) {
  switch (month) {
    case 'Jan':
      return 1;
    case 'Fev':
      return 2;
    case 'Mar':
      return 3;
    case 'Abr':
      return 4;
    case 'Mai':
      return 5;
    case 'Jun':
      return 6;
    case 'Jul':
      return 7;
    case 'Ago':
      return 8;
    case 'Set':
      return 9;
    case 'Out':
      return 10;
    case 'Nov':
      return 11;
    case 'Dez':
      return 12;
    default:
      return 0;
  }
}

String getMonthString(int month) {
  switch (month) {
    case 1:
      return 'Jan';
    case 2:
      return 'Fev';
    case 3:
      return 'Mar';
    case 4:
      return 'Abr';
    case 5:
      return 'Mai';
    case 6:
      return 'Jun';
    case 7:
      return 'Jul';
    case 8:
      return 'Ago';
    case 9:
      return 'Set';
    case 10:
      return 'Out';
    case 11:
      return 'Nov';
    case 12:
      return 'Dez';
    default:
      return '';
  }
}

class BankingTaxes {
  final int id;
  final String category;
  final DateTime deadline;
  final BankingTaxStatus status;
  final num value;
  final DateTime? paymentDate;
  final String year;
  final int month;

  BankingTaxes({
    required this.id,
    required this.category,
    required this.deadline,
    required this.status,
    required this.value,
    this.paymentDate,
    required this.year,
    required this.month,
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
      year: map['year'],
      month: getMonthInInt(map['month']),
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
