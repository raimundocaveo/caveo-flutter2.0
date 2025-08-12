import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../design-system/tokens.dart';
import '../../data/repository/get_invoice_repository.dart';
import '../../domain/value-object/invoice_status.dart';
import '../model/invoice_list_item.dart';

class InvoiceDetailViewModel extends ChangeNotifier {
  final GetInvoiceRepository _getInvoiceRepository;
  late final getInvoiceCommand = Command1(_getInvoice);
  InvoiceListItem? _invoice;

  InvoiceListItem? get invoice => _invoice;

  Map<String, Color> _statusTitleColor() {
    return {
      InvoiceStatusValueObject.toEmit().status: Tokens.colors.neutralDark.s500,
    };
  }

  Color getStatusTitleColor(InvoiceStatusValueObject? status) {
    return _statusTitleColor()[status?.status] ?? Colors.white;
  }

  Map<String, Color> _statusBgColor() {
    return {
      InvoiceStatusValueObject.toEmit().status: Tokens.colors.brand.s700,
      InvoiceStatusValueObject.emitting().status: Tokens.colors.brand.s700,
      InvoiceStatusValueObject.canceled().status: Tokens.colors.error.s500,
      InvoiceStatusValueObject.canceled().status: Tokens.colors.error.s500,
      InvoiceStatusValueObject.cancelFailed().status: Tokens.colors.error.s500,
      InvoiceStatusValueObject.emitted().status: Tokens.colors.brandGreen.s700,
    };
  }

  Color getStatusBgColor(InvoiceStatusValueObject? status) {
    return _statusBgColor()[status?.status] ?? Tokens.colors.brand.s700;
  }

  InvoiceDetailViewModel({
    required GetInvoiceRepository getInvoiceRepository,
  }) : _getInvoiceRepository = getInvoiceRepository;

  AsyncResult<Unit> _getInvoice(String invoiceId) async {
    final result = await _getInvoiceRepository.getInvoiceById(invoiceId);
    if (result.isError()) {
      return Failure(
        result.exceptionOrNull() ?? Exception('Erro ao buscar nota fiscal'),
      );
    }

    final response = result.getOrNull();

    if (response == null) {
      return Failure(Exception('Nota fiscal não encontrada'));
    }

    _invoice = response;

    return const Success(unit);
  }
}
