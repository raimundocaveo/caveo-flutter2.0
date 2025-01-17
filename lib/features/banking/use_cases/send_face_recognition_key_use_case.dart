import '../../../api/routes/banking_routes.dart';
import '../../../models/server_error.dart';

typedef Success = void Function();
typedef Failure = void Function(ServerError error);

abstract class SendFaceRecognitionKeysUseCaseProtocol {
  void execute({required String faceRecognitionKey, required String sessionId});
}

class SendFaceRecognitionKeysUseCase extends SendFaceRecognitionKeysUseCaseProtocol {
  final BankingRoutesProtocol routes;

  SendFaceRecognitionKeysUseCase({required this.routes});

  @override
  Future<void> execute({required String faceRecognitionKey, required String sessionId}) async {
    return await routes.sendFaceRecognitionKey(faceRecognitionKey, sessionId);
  }
}
