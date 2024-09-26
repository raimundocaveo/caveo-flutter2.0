import 'package:flutter/material.dart';

import '../../../api/routes/invoices_routes.dart';
import '../../../models/server_error.dart';
import '../models/provisioned_invoice_tributes.dart';

typedef Success = void Function(ProvisionedInvoiceTributes provisionedInvoiceTributes);
typedef Failure = void Function(ServerError error);

abstract class GetProvisionedInvoiceTributesUseCaseProtocol {
  void execute({ required double value, Success? success, Failure? failure, VoidCallback? onComplete, });
}

class GetProvisionedInvoiceTributesUseCase extends GetProvisionedInvoiceTributesUseCaseProtocol {
  final InvoicesRoutesProtocol routes;

  GetProvisionedInvoiceTributesUseCase({required this.routes});

  @override
  void execute({ required double value, Success? success, Failure? failure, VoidCallback? onComplete }) {
    routes.getProvisionedInvoiceTributes(
      value: value,
      success: (result) {
        try {
          final provisionedInvoiceTributes = ProvisionedInvoiceTributes.fromMap(result);

          success?.call(provisionedInvoiceTributes);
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
