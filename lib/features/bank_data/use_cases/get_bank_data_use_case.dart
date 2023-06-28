import '../../../api/routes/bank_data_routes.dart';
import '../../../models/bank_data.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(BankData bankData);

abstract class GetBankDataUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetBankDataUseCase extends GetBankDataUseCaseProtocol {
  final BankDataRoutesProtocol routes;

  GetBankDataUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getDataBank(
      success: (dataBank) {
        try {
          dataBank = BankData.fromMap(dataBank.first);
          success?.call(dataBank);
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
