import '../../../api/routes/wallet_routes.dart';
import '../../../models/server_error.dart';
import '../models/wallet_data.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(WalletStruct walletData);

abstract class GetDocumentsUseCaseProtocol {
  void execute({required String enterpriseId, Success? success, Failure? failure});
}

class GetDocumentsUseCase extends GetDocumentsUseCaseProtocol {
  final WalletRoutesProtocol routes;

  GetDocumentsUseCase({required this.routes});

  @override
  void execute({required String enterpriseId, Success? success, Failure? failure}) {
    routes.getDocuments(
      enterpriseId: enterpriseId,
      success: (result) {
        try {
          final documents = WalletStruct.fromMap(result);

          success?.call(documents);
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
