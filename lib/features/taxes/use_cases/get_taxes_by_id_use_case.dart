import 'dart:ui';

import '../../../api/routes/taxes_routes.dart';
import '../../../models/server_error.dart';
import '../../../models/tax.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(Tax tax);

abstract class GetTaxesByIdUseCaseProtocol {
  void execute({
    required String id,
    Success success,
    Failure failure,
    VoidCallback? onComplete,
  });
}

class GetTaxesByIdUseCase extends GetTaxesByIdUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  GetTaxesByIdUseCase({required this.routes});

  @override
  void execute(
      {required String id,
      Success? success,
      Failure? failure,
      VoidCallback? onComplete}) {
    routes.getTaxesById(
      id: id,
      success: (result) {
        try {
          final tax = Tax.fromMap(result);

          success?.call(tax);
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
      onComplete: () {
        onComplete?.call();
      },
    );
  }
}
