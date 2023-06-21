import 'dart:ui';

import '../../../api/routes/bank_data_routes.dart';
import '../../../models/bank_data.dart';
import '../../../models/server_error.dart';

typedef Success = VoidCallback;
typedef Failure = void Function(ServerError error);

abstract class SaveBankDataUseCaseProtocol {
  void execute({required BankData bankdata, required int id, Success? success, Failure? failure});
}

class SaveBankDataUseCase extends SaveBankDataUseCaseProtocol {
  final BankDataRoutesProtocol routes;

  SaveBankDataUseCase({required this.routes});

  @override
  void execute({required BankData bankdata, required int id, Success? success, Failure? failure}) {
    routes.saveBankData(
      id: id,
      bankData: bankdata,
      success: (_) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
