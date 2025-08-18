class InvoiceStatusValueObject {
  final String status;

  InvoiceStatusValueObject._(this.status);

  factory InvoiceStatusValueObject.create(String status) {
    return InvoiceStatusValueObject._(status);
  }

  static InvoiceStatusValueObject toEmit() {
    return InvoiceStatusValueObject._('to_emit');
  }

  static InvoiceStatusValueObject emitting() {
    return InvoiceStatusValueObject._('emitting');
  }

  static InvoiceStatusValueObject emitted() {
    return InvoiceStatusValueObject._('emitted');
  }

  static InvoiceStatusValueObject toCancel() {
    return InvoiceStatusValueObject._('to_cancel');
  }

  static InvoiceStatusValueObject cancelling() {
    return InvoiceStatusValueObject._('cancelling');
  }

  static InvoiceStatusValueObject canceled() {
    return InvoiceStatusValueObject._('canceled');
  }

  static InvoiceStatusValueObject failed() {
    return InvoiceStatusValueObject._('failed');
  }

  static InvoiceStatusValueObject cancelFailed() {
    return InvoiceStatusValueObject._('cancel_failed');
  }

  static InvoiceStatusValueObject emitFailed() {
    return InvoiceStatusValueObject._('emit_failed');
  }

  Map<String, String> _statusMap() {
    return {
      InvoiceStatusValueObject.toEmit().status: 'Agendada',
      InvoiceStatusValueObject.emitting().status: 'Emitindo',
      InvoiceStatusValueObject.emitted().status: 'Emitida',
      InvoiceStatusValueObject.toCancel().status: 'Cancelamento solicitado',
      InvoiceStatusValueObject.cancelling().status: 'Cancelamento solicitado',
      InvoiceStatusValueObject.canceled().status: 'Cancelado',
      InvoiceStatusValueObject.failed().status: 'Processando',
      InvoiceStatusValueObject.cancelFailed().status: 'Cancelamento solicitado',
      InvoiceStatusValueObject.emitFailed().status: 'Processando',
    };
  }

  String description() {
    return _statusMap()[status] ?? 'Desconhecido';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is InvoiceStatusValueObject && other.status == status;
  }

  @override
  int get hashCode => status.hashCode;
}
