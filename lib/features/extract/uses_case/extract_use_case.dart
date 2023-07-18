import '../../../api/routes/bank_data_routes.dart';
import '../../../models/server_error.dart';
import '../models/extract.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(Extract extract);

abstract class BankDataUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class BankDataUseCaseUseCase extends BankDataUseCaseProtocol {
  BankDataRoutesProtocol routes;

  BankDataUseCaseUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getBankData(
      success: (result) {
        try {
          final report = Extract.fromMap(result);
          success?.call(report);
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
