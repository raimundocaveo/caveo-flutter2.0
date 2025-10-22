import 'package:result_command/result_command.dart';
import 'package:result_dart/result_dart.dart';
import 'package:uuid/uuid.dart';

import '../../../shared/models/myself_model.dart';
import '../../../shared/services/v2/async_http_client.dart';
import '../../v2/onboarding/data/models/onboarding_enums.dart';
import '../../v2/onboarding/data/models/save_answers_request.dart';
import '../../v2/onboarding/data/repositories/onboarding_repository.dart';
import '../services/face_recognition_service.dart';

class FaceRecognitionViewModel {
  late final faceRecognitionCommand = Command0(_startFaceRecognition);

  final FaceRecognitionService faceRecognitionService;
  final AsyncHttpClient apiProdClient;
  final OnboardingRepository onboardingRepository;

  FaceRecognitionViewModel({
    required this.faceRecognitionService,
    required this.apiProdClient,
    required this.onboardingRepository,
  });

  AsyncResult<Unit> _startFaceRecognition() async {
    try {
      final sessionId = const Uuid().v4();

      final user = await _getUserData();

      if (user.isError()) {
        return Failure(
          Exception('Falha ao obter documentação do usuário'),
        );
      }

      final userDocumentNumber = user.getOrNull()?.cpf;

      if (userDocumentNumber == null) {
        return Failure(
          Exception('CPF do usuário não encontrado'),
        );
      }

      final service = await faceRecognitionService.execute(
        sessionId: sessionId,
        documentNumber: userDocumentNumber,
      );

      return service.fold(
        (result) async {
          final imageKey = result.imageOutput?.imageKey;

          if (result.error != null) {
            return Failure(
              Exception(
                'Erro no reconhecimento facial: ${result.error}',
              ),
            );
          }

          if (imageKey == null) {
            return Failure(
              Exception(
                'Chave de imagem não retornada pelo reconhecimento facial',
              ),
            );
          }

          final saveKeyResult = await _saveFaceRecognitionKey(
            imageKey,
            sessionId,
          );

          if (saveKeyResult.isError()) {
            return Failure(
              Exception('Falha ao salvar chave de reconhecimento facial'),
            );
          }

          return const Success(unit);
        },
        (error) {
          return Failure(
            Exception(
              'Erro no serviço de reconhecimento facial: ${error.toString()}',
            ),
          );
        },
      );
    } on Exception catch (e) {
      return Failure(
        Exception('Falha ao iniciar reconhecimento facial: ${e.toString()}'),
      );
    }
  }

  AsyncResult<Myself> _getUserData() async {
    try {
      final response = await apiProdClient.get('/v3/auth/myself');

      final user = response.getOrNull()?.data;

      if (user == null) {
        return Failure(
          Exception('Dados do usuário não encontrados'),
        );
      }

      return Success(Myself.fromJson(user));
    } on Exception catch (e) {
      return Failure(
        Exception('Falha ao obter dados do usuário: ${e.toString()}'),
      );
    }
  }

  AsyncResult<Unit> _saveFaceRecognitionKey(
    String imageKey,
    String sessionId,
  ) async {
    try {
      await onboardingRepository.saveOpeningStepAnswers(
        SaveAnswersRequest(
          currentStep: OpeningStep.userFaceRecognition,
          faceRecognition: FaceRecon(key: imageKey, sessionId: sessionId),
        ),
      );

      return const Success(unit);
    } on Exception catch (e) {
      return Failure(
        Exception(
          'Falha ao salvar chave de reconhecimento facial: ${e.toString()}',
        ),
      );
    }
  }
}
