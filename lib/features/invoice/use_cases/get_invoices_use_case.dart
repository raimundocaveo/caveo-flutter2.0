import 'package:flutter/material.dart';

import '../../../api/routes/invoices_routes.dart';
import '../../../models/server_error.dart';
import '../../../shared/models/fatura_model.dart';
import '../models/monthly_invoice_range.dart';

typedef Success = void Function(List<Fatura> invoices);
typedef Failure = void Function(ServerError error);

abstract class GetInvoicesUseCaseProtocol {
  void execute({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
    MonthlyInvoiceRange? dateRange,
  });
}

class GetInvoicesUseCase extends GetInvoicesUseCaseProtocol {
  final InvoicesRoutesProtocol routes;
  GetInvoicesUseCase({required this.routes});

  @override
  void execute({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
    MonthlyInvoiceRange? dateRange,
  }) {
    routes.getInvoices(
      starDate: dateRange?.firstDay,
      endDate: dateRange?.lastDay,
      success: (result) {
        try {
          final invoices = Fatura.fromMaps(result);
          success?.call(invoices);
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
      onComplete: onComplete,
    );
  }
}
