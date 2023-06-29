import 'dart:ui';

import '../../../api/routes/bank_data_routes.dart';
import '../../../models/bank_data.dart';
import '../../../models/server_error.dart';

typedef Success = VoidCallback;
typedef Failure = void Function(ServerError error);

abstract class UpdateBankDataUseCaseProtocol {
  void execute({required BankData bankData, required int id, Success? success, Failure? failure});
}

class UpdateBankDataUseCase extends UpdateBankDataUseCaseProtocol {
  final BankDataRoutesProtocol routes;

  UpdateBankDataUseCase({required this.routes});

  @override
  void execute({required BankData bankData, required int id, Success? success, Failure? failure}) {
    routes.updateBankData(
      id: id,
      bankData: bankData,
      success: (_) {
        success?.call();
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
