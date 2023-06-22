import 'package:flutter/material.dart';

import '../../../api/routes/invoices_routes.dart';
import '../../../models/date_range.dart';
import '../../../models/invoice.dart';
import '../../../models/server_error.dart';

typedef Success = void Function(List<Invoice> invoices);
typedef Failure = void Function(ServerError error);

abstract class GetInvoicesUseCaseProtocol {
  void execute({
    Success? success,
    Failure? failure,
    VoidCallback? onComplete,
    DateRange? dateRange,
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
    DateRange? dateRange,
  }) {
    routes.getInvoices(
      dateRange: dateRange,
      success: (result) {
        try {
          final invoices = Invoice.fromMaps(result);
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
