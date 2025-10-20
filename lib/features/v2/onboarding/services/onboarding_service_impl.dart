import 'package:dio/dio.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../shared/services/logger/logger.dart';
import '../../../../shared/services/v2/async_http_client.dart';
import '../../../../support/extensions/async_result_exception.dart';
import '../data/models/get_opening_cities_response.dart';
import '../data/models/get_opening_step_answers_response.dart';
import '../data/models/get_opening_steps_response.dart';
import '../data/models/save_answers_request.dart';
import 'onboarding_service.dart';

class OnboardingServiceImpl implements OnboardingService {
  final AsyncHttpClient _httpClient;

  OnboardingServiceImpl({
    required AsyncHttpClient httpClient,
  }) : _httpClient = httpClient;

  @override
  AsyncResult<GetOpeningStepsResponse> getCurrentOpeningStep() async {
    try {
      final result = await _httpClient.get(
        '/onboarding/opening/step',
      );

      final response = result.getOrNull();

      if (response == null) {
        return Failure(AsyncResultException('Erro ao buscar etapa'));
      }

      return Success(GetOpeningStepsResponse.fromJson(response.data));
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar etapa: $e',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingServiceImpl',
          additionalData: {
            'action': 'get_current_opening_step',
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return Failure(AsyncResultException('Erro ao buscar etapa: $e'));
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar etapa: $e',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingServiceImpl',
          additionalData: {
            'action': 'get_current_opening_step',
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return Failure(AsyncResultException('Erro ao buscar etapa: $e'));
    }
  }

  @override
  AsyncResult<GetOpeningStepAnswersResponse> getOpeningStepAnswers() async {
    try {
      final result = await _httpClient.get(
        '/onboarding/opening/step/answers',
      );

      final response = result.getOrNull();

      if (response == null) {
        return Failure(
          AsyncResultException('Erro ao buscar informações'),
        );
      }

      return Success(
        GetOpeningStepAnswersResponse.fromJson(response.data),
      );
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar informações da empresa: $e',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingServiceImpl',
          additionalData: {
            'action': 'get_opening_step_answers',
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return Failure(
        AsyncResultException('Erro ao buscar informações da empresa: $e'),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar informações da empresa: $e',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingServiceImpl',
          additionalData: {
            'action': 'get_opening_step_answers',
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return Failure(
        AsyncResultException('Erro ao buscar informações da empresa: $e'),
      );
    }
  }

  @override
  AsyncResult<GetOpeningCitiesResponse> getOpeningCities(
      {String? uf, String? name}) async {
    try {
      final result = await _httpClient.get(
        '/address',
        queryParameters: {
          'uf': uf,
          'name': name,
        },
      );

      final response = result.getOrNull();

      if (response == null) {
        return Failure(AsyncResultException('Erro ao buscar cidades'));
      }

      final citiesJson = response.data as List<dynamic>;

      return Success(
        GetOpeningCitiesResponse.success(
          cities: citiesJson.map((city) => OpeningCity.fromJson(city)).toList(),
        ),
      );
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar cidades: $e',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingServiceImpl',
          additionalData: {
            'action': 'get_opening_cities',
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return Failure(AsyncResultException('Erro ao buscar cidades: $e'));
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao buscar cidades: $e',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingServiceImpl',
          additionalData: {
            'action': 'get_opening_cities',
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return Failure(AsyncResultException('Erro ao buscar cidades: $e'));
    }
  }

  @override
  AsyncResult<Unit> saveOpeningStepAnswers(SaveAnswersRequest input) async {
    try {
      final result = await _httpClient.post('/onboarding/opening/step',
          body: input.toJson());

      final response = result.getOrNull();

      if (response == null) {
        return Failure(AsyncResultException('Erro ao salvar informações'));
      }

      return const Success(unit);
    } on DioException catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao salvar informações: $e',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingServiceImpl',
          additionalData: {
            'action': 'save_opening_step_answers',
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return Failure(
        AsyncResultException('Erro ao salvar informações: $e'),
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.error(
        'Erro ao salvar informações: $e',
        error: e,
        metadata: LoggerMetadata(
          resource: 'OnboardingServiceImpl',
          additionalData: {
            'action': 'save_opening_step_answers',
            'stack_trace': stackTrace.toString(),
          },
        ),
      );

      return Failure(
        AsyncResultException('Erro ao salvar informações: $e'),
      );
    }
  }
}
