import 'package:result_dart/result_dart.dart';

import '../../api/routes/nps_routes.dart';
import '../../core/domain/entities/logger_metadata.dart';
import '../models/nps_survicate_model.dart';
import '../services/logger/logger_service.dart';
import '../services/v2/async_result_client.dart';
import 'nps_survicate_repository.dart';

class NpsSurvicateRepositoryImpl implements NpsSurveyRepository {
  final AsyncResultClient _client;

  NpsSurvicateRepositoryImpl({required AsyncResultClient client})
    : _client = client;

  @override
  AsyncResult<NpsSurvicateModel> getCurrentSurvey(int userId) {
    LoggerService.info(
      '🔍 [BACKEND] Buscando pesquisa NPS para o usuário $userId',
      metadata: LoggerMetadata(
        resource: 'NpsSurveyRepository',
        userId: userId.toString(),
        additionalData: {'action': 'get_current_survey_start'},
      ),
    );

    return _client
        .get(NpsRoutes.getCurrentNpsSurvey(userId))
        .map((response) {
          // 🔍 LOG: Resposta raw do backend
          LoggerService.info(
            '📦 [BACKEND] Resposta raw recebida',
            metadata: LoggerMetadata(
              resource: 'NpsSurveyRepository',
              userId: userId.toString(),
              additionalData: {
                'action': 'backend_response_raw',
                'responseData': response.data,
                'responseType': response.data.runtimeType.toString(),
              },
            ),
          );

          final survey = NpsSurvicateModel.fromJson(
            response.data as Map<String, dynamic>,
          );

          // 🔍 LOG: Objeto parseado
          LoggerService.info(
            '✅ [BACKEND] Pesquisa NPS obtida e parseada com sucesso',
            metadata: LoggerMetadata(
              resource: 'NpsSurveyRepository',
              userId: userId.toString(),
              additionalData: {
                'action': 'get_current_survey_success',
                'surveyId': survey.id,
                'event': survey.event,
                'shouldShow': survey.shouldShowSurvey,
                'isEmpty': survey.isEmpty,
                'hasViewed': survey.hasViewed,
                'hasAnswered': survey.hasAnswered,
                'surveyJson': survey.toJson(),
              },
            ),
          );

          return survey;
        })
        .mapError((error) {
          LoggerService.error(
            '❌ [BACKEND] Erro ao buscar pesquisa NPS: $error',
            error: error,
            metadata: LoggerMetadata(
              resource: 'NpsSurveyRepository',
              userId: userId.toString(),
              additionalData: {'action': 'get_current_survey_error'},
            ),
          );

          return error;
        });
  }

  @override
  AsyncResult<Unit> markAsViewed(int surveyId) {
    LoggerService.info(
      'Marcando pesquisa NPS como visualizada',
      metadata: LoggerMetadata(
        resource: 'NpsSurveyRepository',
        additionalData: {'action': 'mark_as_viewed', 'surveyId': surveyId},
      ),
    );

    return _client
        .patch(
          NpsRoutes.markSurveyAsViewed(surveyId),
          body: {'hasViewed': true},
        )
        .map((_) {
          LoggerService.info(
            'Pesquisa NPS marcada como visualizada com sucesso',
            metadata: LoggerMetadata(
              resource: 'NpsSurveyRepository',
              additionalData: {
                'action': 'mark_as_viewed',
                'surveyId': surveyId,
              },
            ),
          );
          return unit;
        })
        .mapError((error) {
          LoggerService.error(
            'Erro ao marcar pesquisa NPS como visualizada: $error',
            error: error,
            metadata: LoggerMetadata(
              resource: 'NpsSurveyRepository',
              additionalData: {
                'action': 'mark_as_viewed',
                'surveyId': surveyId,
              },
            ),
          );
          return error;
        });
  }

  @override
  AsyncResult<Unit> markAsAnswered(int surveyId) {
    LoggerService.info(
      'Marcando pesquisa NPS como respondida',
      metadata: LoggerMetadata(
        resource: 'NpsSurveyRepository',
        additionalData: {'action': 'mark_as_answered', 'surveyId': surveyId},
      ),
    );

    return _client
        .patch(
          NpsRoutes.markSurveyAsAnswered(surveyId),
          body: {'hasAnswered': true},
        )
        .map((_) {
          LoggerService.info(
            'Pesquisa NPS marcada como respondida com sucesso',
            metadata: LoggerMetadata(
              resource: 'NpsSurveyRepository',
              additionalData: {
                'action': 'mark_as_answered',
                'surveyId': surveyId,
              },
            ),
          );
          return unit;
        })
        .mapError((error) {
          LoggerService.error(
            'Erro ao marcar pesquisa NPS como respondida: $error',
            error: error,
            metadata: LoggerMetadata(
              resource: 'NpsSurveyRepository',
              additionalData: {
                'action': 'mark_as_answered',
                'surveyId': surveyId,
              },
            ),
          );
          return error;
        });
  }
}
