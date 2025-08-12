import 'package:flutter/material.dart';
import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';

import '../../data/repository/get_invoice_repository.dart';
import '../model/invoice_list_item.dart';

class InvoiceDetailViewModel extends ChangeNotifier {
  final GetInvoiceRepository _getInvoiceRepository;
  late final getInvoiceCommand = Command1(_getInvoice);
  late InvoiceListItem _invoice;

  InvoiceListItem get invoice => _invoice;

  InvoiceDetailViewModel({
    required GetInvoiceRepository getInvoiceRepository,
  }) : _getInvoiceRepository = getInvoiceRepository;

  AsyncResult<Unit> _getInvoice(String invoiceId) async {
    await Future.delayed(const Duration(seconds: 3));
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
