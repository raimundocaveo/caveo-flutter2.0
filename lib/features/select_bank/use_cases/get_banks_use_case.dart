import '../../../api/routes/bank_data_routes.dart';
import '../../../models/agency_bank.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<AgencyBank> banks);

abstract class GetBanksUseCaseProtocol {
  void execute({Success? success, Failure? failure});
}

class GetBanksUseCase extends GetBanksUseCaseProtocol {
  final BankDataRoutesProtocol routes;

  GetBanksUseCase({required this.routes});

  @override
  void execute({Success? success, Failure? failure}) {
    routes.getAllBanks(
      success: (bankMaps) {
        try {
          success?.call(AgencyBank.fromMaps(bankMaps));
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
