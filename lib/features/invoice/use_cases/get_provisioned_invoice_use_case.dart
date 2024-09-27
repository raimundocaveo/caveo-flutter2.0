import 'package:flutter/material.dart';

import '../../../api/routes/invoices_routes.dart';
import '../../../models/server_error.dart';
import '../../../support/remote_config/remote_config_provider.dart';
import '../../../support/remote_config/remote_config_values.dart';
import '../models/provisioned_invoice_tributes.dart';

typedef Success = void Function(ProvisionedInvoiceTributes provisionedInvoiceTributes);
typedef Failure = void Function(ServerError error);

abstract class GetProvisionedInvoiceTributesUseCaseProtocol {
  void execute({ Success? success, Failure? failure, VoidCallback? onComplete, });
  bool enabled();
}

class GetProvisionedInvoiceTributesUseCase extends GetProvisionedInvoiceTributesUseCaseProtocol {
  final InvoicesRoutesProtocol routes;
  final RemoteConfigProviderProtocol remoteConfig;

  GetProvisionedInvoiceTributesUseCase({
    required this.routes,
    required this.remoteConfig,
  });

  @override
  void execute({ Success? success, Failure? failure, VoidCallback? onComplete }) {
    routes.getProvisionedInvoiceTributes(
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

  @override
  bool enabled() {
    return remoteConfig.getBoolean(RemoteConfigValues.alertProvisionedInvoiceTributes.valueKey);
  }
}
