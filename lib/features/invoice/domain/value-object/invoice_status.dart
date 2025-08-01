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
      InvoiceStatusValueObject.toEmit().status: 'Processamento',
      InvoiceStatusValueObject.emitting().status: 'Emitindo',
      InvoiceStatusValueObject.emitted().status: 'Emitido',
      InvoiceStatusValueObject.toCancel().status: 'Cancelamento',
      InvoiceStatusValueObject.cancelling().status: 'Cancelando',
      InvoiceStatusValueObject.canceled().status: 'Cancelado',
      InvoiceStatusValueObject.failed().status: 'Falhou',
      InvoiceStatusValueObject.cancelFailed().status: 'Falha ao Cancelar',
      InvoiceStatusValueObject.emitFailed().status: 'Falha ao Emitir',
    };
  }

  String description() {
    return _statusMap()[status] ?? 'Desconhecido';
  }
}
