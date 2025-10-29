import 'package:caveo/api/routes/nps_routes.dart';
import 'package:caveo/shared/repositories/nps_survicate_repository.dart';
import 'package:caveo/shared/repositories/nps_survicate_repository_impl.dart';
import 'package:caveo/shared/services/logger/logger_config.dart';
import 'package:caveo/shared/services/logger/logger_service.dart';
import 'package:caveo/shared/services/v2/async_result_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

// Mock classes
class MockAsyncResultClient extends Mock implements AsyncResultClient {}

class FakeResponse extends Fake implements Response {
  @override
  final dynamic data;

  @override
  final int? statusCode;

  FakeResponse({required this.data, this.statusCode = 200});
}

void main() {
  late MockAsyncResultClient mockClient;
  late NpsSurveyRepository repository;

  setUpAll(() {
    // Inicializa o LoggerService antes de todos os testes
    // Usa configuração de teste que suprime todos os logs
    LoggerService.initialize(config: LoggerConfig.test());
  });

  setUp(() {
    mockClient = MockAsyncResultClient();
    repository = NpsSurvicateRepositoryImpl(client: mockClient);
  });

  group('NpsSurvicateRepositoryImpl', () {
    // ========================================
    // 1. TESTES DO getCurrentSurvey
    // ========================================
    group('getCurrentSurvey', () {
      const userId = 12442;
      final validSurveyJson = {
        'id': 61687,
        'userId': userId,
        'event': 'npsVisualizarModalEmissao1aNf',
        'sendAt': '2025-10-26',
        'value': null,
        'comment': null,
        'createdAt': '2025-10-27T11:48:49.000Z',
        'updatedAt': '2025-10-27T11:51:04.000Z',
        'hasAnswered': false,
        'hasViewed': false,
      };

      test(
        'deve retornar pesquisa NPS com sucesso quando API retorna dados',
        () async {
          // Arrange
          final response = FakeResponse(data: validSurveyJson);
          when(
            () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
          ).thenAnswer((_) async => Success(response));

          // Act
          final result = await repository.getCurrentSurvey(userId);

          // Assert
          expect(result.isSuccess(), true);
          result.fold((survey) {
            expect(survey.id, 61687);
            expect(survey.userId, userId);
            expect(survey.event, 'npsVisualizarModalEmissao1aNf');
            expect(survey.hasAnswered, false);
            expect(survey.hasViewed, false);
            expect(survey.shouldShowSurvey, true);
          }, (error) => fail('Não deveria retornar erro'));

          // Verify
          verify(
            () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
          ).called(1);
        },
      );

      test(
        'deve retornar pesquisa vazia quando API retorna dados null',
        () async {
          // Arrange
          final emptySurveyJson = {
            'id': null,
            'userId': null,
            'event': null,
            'sendAt': null,
            'value': null,
            'comment': null,
            'createdAt': null,
            'updatedAt': null,
            'hasAnswered': false,
            'hasViewed': false,
          };
          final response = FakeResponse(data: emptySurveyJson);
          when(
            () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
          ).thenAnswer((_) async => Success(response));

          // Act
          final result = await repository.getCurrentSurvey(userId);

          // Assert
          expect(result.isSuccess(), true);
          result.fold((survey) {
            expect(survey.isEmpty, true);
            expect(survey.shouldShowSurvey, false);
          }, (error) => fail('Não deveria retornar erro'));
        },
      );

      test('deve retornar pesquisa já visualizada', () async {
        // Arrange
        final viewedSurveyJson = {...validSurveyJson, 'hasViewed': true};
        final response = FakeResponse(data: viewedSurveyJson);
        when(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
        ).thenAnswer((_) async => Success(response));

        // Act
        final result = await repository.getCurrentSurvey(userId);

        // Assert
        expect(result.isSuccess(), true);
        result.fold((survey) {
          expect(survey.hasViewed, true);
          expect(survey.shouldShowSurvey, false);
        }, (error) => fail('Não deveria retornar erro'));
      });

      test('deve retornar pesquisa já respondida', () async {
        // Arrange
        final answeredSurveyJson = {
          ...validSurveyJson,
          'hasAnswered': true,
          'value': 9,
          'comment': 'Ótimo!',
        };
        final response = FakeResponse(data: answeredSurveyJson);
        when(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
        ).thenAnswer((_) async => Success(response));

        // Act
        final result = await repository.getCurrentSurvey(userId);

        // Assert
        expect(result.isSuccess(), true);
        result.fold((survey) {
          expect(survey.hasAnswered, true);
          expect(survey.value, 9);
          expect(survey.comment, 'Ótimo!');
          expect(survey.shouldShowSurvey, false);
        }, (error) => fail('Não deveria retornar erro'));
      });

      test('deve retornar erro quando API falha com erro de rede', () async {
        // Arrange
        final exception = Exception('Network error');
        when(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
        ).thenAnswer((_) async => Failure(exception));

        // Act
        final result = await repository.getCurrentSurvey(userId);

        // Assert
        expect(result.isError(), true);
        result.fold((survey) => fail('Não deveria retornar sucesso'), (error) {
          expect(error, isA<Exception>());
          expect(error.toString(), contains('Network error'));
        });

        // Verify
        verify(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
        ).called(1);
      });

      test('deve retornar erro quando API retorna 404', () async {
        // Arrange
        final dioException = DioException(
          requestOptions: RequestOptions(path: '/api/nps/current/$userId'),
          response: Response(
            requestOptions: RequestOptions(path: '/api/nps/current/$userId'),
            statusCode: 404,
            statusMessage: 'Not Found',
          ),
          type: DioExceptionType.badResponse,
        );
        when(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
        ).thenAnswer((_) async => Failure(dioException));

        // Act
        final result = await repository.getCurrentSurvey(userId);

        // Assert
        expect(result.isError(), true);
        result.fold((survey) => fail('Não deveria retornar sucesso'), (error) {
          expect(error, isA<DioException>());
          final dioError = error as DioException;
          expect(dioError.response?.statusCode, 404);
        });
      });

      test('deve retornar erro quando API retorna 500', () async {
        // Arrange
        final dioException = DioException(
          requestOptions: RequestOptions(path: '/api/nps/current/$userId'),
          response: Response(
            requestOptions: RequestOptions(path: '/api/nps/current/$userId'),
            statusCode: 500,
            statusMessage: 'Internal Server Error',
          ),
          type: DioExceptionType.badResponse,
        );
        when(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
        ).thenAnswer((_) async => Failure(dioException));

        // Act
        final result = await repository.getCurrentSurvey(userId);

        // Assert
        expect(result.isError(), true);
        result.fold((survey) => fail('Não deveria retornar sucesso'), (error) {
          expect(error, isA<DioException>());
          final dioError = error as DioException;
          expect(dioError.response?.statusCode, 500);
        });
      });

      test('deve retornar erro quando API retorna timeout', () async {
        // Arrange
        final dioException = DioException(
          requestOptions: RequestOptions(path: '/api/nps/current/$userId'),
          type: DioExceptionType.connectionTimeout,
          message: 'Connection timeout',
        );
        when(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
        ).thenAnswer((_) async => Failure(dioException));

        // Act
        final result = await repository.getCurrentSurvey(userId);

        // Assert
        expect(result.isError(), true);
        result.fold((survey) => fail('Não deveria retornar sucesso'), (error) {
          expect(error, isA<DioException>());
          final dioError = error as DioException;
          expect(dioError.type, DioExceptionType.connectionTimeout);
        });
      });

      test('deve retornar erro quando response.data não é um Map', () async {
        // Arrange
        final response = FakeResponse(data: 'invalid data');
        when(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
        ).thenAnswer((_) async => Success(response));

        // Act & Assert
        expect(
          () => repository.getCurrentSurvey(userId),
          throwsA(isA<TypeError>()),
        );
      });

      test('deve funcionar com diferentes userIds', () async {
        // Arrange
        const differentUserId = 99999;
        final surveyJson = {...validSurveyJson, 'userId': differentUserId};
        final response = FakeResponse(data: surveyJson);
        when(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(differentUserId)),
        ).thenAnswer((_) async => Success(response));

        // Act
        final result = await repository.getCurrentSurvey(differentUserId);

        // Assert
        expect(result.isSuccess(), true);
        result.fold((survey) {
          expect(survey.userId, differentUserId);
        }, (error) => fail('Não deveria retornar erro'));

        // Verify
        verify(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(differentUserId)),
        ).called(1);
      });
    });

    // ========================================
    // 2. TESTES DO markAsViewed
    // ========================================
    group('markAsViewed', () {
      const surveyId = 61687;

      test('deve marcar pesquisa como visualizada com sucesso', () async {
        // Arrange
        final response = FakeResponse(data: {});
        when(
          () => mockClient.put(NpsRoutes.markSurveyAsViewed(surveyId)),
        ).thenAnswer((_) async => Success(response));

        // Act
        final result = await repository.markAsViewed(surveyId);

        // Assert
        expect(result.isSuccess(), true);
        result.fold((value) {
          expect(value, unit);
        }, (error) => fail('Não deveria retornar erro'));

        // Verify
        verify(
          () => mockClient.put(NpsRoutes.markSurveyAsViewed(surveyId)),
        ).called(1);
      });

      test(
        'deve retornar erro quando API falha ao marcar como visualizada',
        () async {
          // Arrange
          final exception = Exception('Failed to mark as viewed');
          when(
            () => mockClient.put(NpsRoutes.markSurveyAsViewed(surveyId)),
          ).thenAnswer((_) async => Failure(exception));

          // Act
          final result = await repository.markAsViewed(surveyId);

          // Assert
          expect(result.isError(), true);
          result.fold((value) => fail('Não deveria retornar sucesso'), (error) {
            expect(error, isA<Exception>());
            expect(error.toString(), contains('Failed to mark as viewed'));
          });

          // Verify
          verify(
            () => mockClient.put(NpsRoutes.markSurveyAsViewed(surveyId)),
          ).called(1);
        },
      );

      test('deve retornar erro quando API retorna 404', () async {
        // Arrange
        final dioException = DioException(
          requestOptions: RequestOptions(path: '/api/nps/viewed/$surveyId'),
          response: Response(
            requestOptions: RequestOptions(path: '/api/nps/viewed/$surveyId'),
            statusCode: 404,
            statusMessage: 'Survey not found',
          ),
          type: DioExceptionType.badResponse,
        );
        when(
          () => mockClient.put(NpsRoutes.markSurveyAsViewed(surveyId)),
        ).thenAnswer((_) async => Failure(dioException));

        // Act
        final result = await repository.markAsViewed(surveyId);

        // Assert
        expect(result.isError(), true);
        result.fold((value) => fail('Não deveria retornar sucesso'), (error) {
          expect(error, isA<DioException>());
          final dioError = error as DioException;
          expect(dioError.response?.statusCode, 404);
        });
      });

      test('deve retornar erro quando API retorna 500', () async {
        // Arrange
        final dioException = DioException(
          requestOptions: RequestOptions(path: '/api/nps/viewed/$surveyId'),
          response: Response(
            requestOptions: RequestOptions(path: '/api/nps/viewed/$surveyId'),
            statusCode: 500,
            statusMessage: 'Internal Server Error',
          ),
          type: DioExceptionType.badResponse,
        );
        when(
          () => mockClient.put(NpsRoutes.markSurveyAsViewed(surveyId)),
        ).thenAnswer((_) async => Failure(dioException));

        // Act
        final result = await repository.markAsViewed(surveyId);

        // Assert
        expect(result.isError(), true);
        result.fold((value) => fail('Não deveria retornar sucesso'), (error) {
          expect(error, isA<DioException>());
          final dioError = error as DioException;
          expect(dioError.response?.statusCode, 500);
        });
      });

      test('deve funcionar com diferentes surveyIds', () async {
        // Arrange
        const differentSurveyId = 99999;
        final response = FakeResponse(data: {});
        when(
          () => mockClient.put(NpsRoutes.markSurveyAsViewed(differentSurveyId)),
        ).thenAnswer((_) async => Success(response));

        // Act
        final result = await repository.markAsViewed(differentSurveyId);

        // Assert
        expect(result.isSuccess(), true);

        // Verify
        verify(
          () => mockClient.put(NpsRoutes.markSurveyAsViewed(differentSurveyId)),
        ).called(1);
      });
    });

    // ========================================
    // 3. TESTES DO markAsAnswered
    // ========================================
    group('markAsAnswered', () {
      const surveyId = 61687;

      test('deve marcar pesquisa como respondida com sucesso', () async {
        // Arrange
        final response = FakeResponse(data: {});
        when(
          () => mockClient.put(NpsRoutes.markSurveyAsAnswered(surveyId)),
        ).thenAnswer((_) async => Success(response));

        // Act
        final result = await repository.markAsAnswered(surveyId);

        // Assert
        expect(result.isSuccess(), true);
        result.fold((value) {
          expect(value, unit);
        }, (error) => fail('Não deveria retornar erro'));

        // Verify
        verify(
          () => mockClient.put(NpsRoutes.markSurveyAsAnswered(surveyId)),
        ).called(1);
      });

      test(
        'deve retornar erro quando API falha ao marcar como respondida',
        () async {
          // Arrange
          final exception = Exception('Failed to mark as answered');
          when(
            () => mockClient.put(NpsRoutes.markSurveyAsAnswered(surveyId)),
          ).thenAnswer((_) async => Failure(exception));

          // Act
          final result = await repository.markAsAnswered(surveyId);

          // Assert
          expect(result.isError(), true);
          result.fold((value) => fail('Não deveria retornar sucesso'), (error) {
            expect(error, isA<Exception>());
            expect(error.toString(), contains('Failed to mark as answered'));
          });

          // Verify
          verify(
            () => mockClient.put(NpsRoutes.markSurveyAsAnswered(surveyId)),
          ).called(1);
        },
      );

      test('deve retornar erro quando API retorna 404', () async {
        // Arrange
        final dioException = DioException(
          requestOptions: RequestOptions(path: '/api/nps/answered/$surveyId'),
          response: Response(
            requestOptions: RequestOptions(path: '/api/nps/answered/$surveyId'),
            statusCode: 404,
            statusMessage: 'Survey not found',
          ),
          type: DioExceptionType.badResponse,
        );
        when(
          () => mockClient.put(NpsRoutes.markSurveyAsAnswered(surveyId)),
        ).thenAnswer((_) async => Failure(dioException));

        // Act
        final result = await repository.markAsAnswered(surveyId);

        // Assert
        expect(result.isError(), true);
        result.fold((value) => fail('Não deveria retornar sucesso'), (error) {
          expect(error, isA<DioException>());
          final dioError = error as DioException;
          expect(dioError.response?.statusCode, 404);
        });
      });

      test('deve retornar erro quando API retorna 500', () async {
        // Arrange
        final dioException = DioException(
          requestOptions: RequestOptions(path: '/api/nps/answered/$surveyId'),
          response: Response(
            requestOptions: RequestOptions(path: '/api/nps/answered/$surveyId'),
            statusCode: 500,
            statusMessage: 'Internal Server Error',
          ),
          type: DioExceptionType.badResponse,
        );
        when(
          () => mockClient.put(NpsRoutes.markSurveyAsAnswered(surveyId)),
        ).thenAnswer((_) async => Failure(dioException));

        // Act
        final result = await repository.markAsAnswered(surveyId);

        // Assert
        expect(result.isError(), true);
        result.fold((value) => fail('Não deveria retornar sucesso'), (error) {
          expect(error, isA<DioException>());
          final dioError = error as DioException;
          expect(dioError.response?.statusCode, 500);
        });
      });

      test('deve retornar erro quando API retorna timeout', () async {
        // Arrange
        final dioException = DioException(
          requestOptions: RequestOptions(path: '/api/nps/answered/$surveyId'),
          type: DioExceptionType.connectionTimeout,
          message: 'Connection timeout',
        );
        when(
          () => mockClient.put(NpsRoutes.markSurveyAsAnswered(surveyId)),
        ).thenAnswer((_) async => Failure(dioException));

        // Act
        final result = await repository.markAsAnswered(surveyId);

        // Assert
        expect(result.isError(), true);
        result.fold((value) => fail('Não deveria retornar sucesso'), (error) {
          expect(error, isA<DioException>());
          final dioError = error as DioException;
          expect(dioError.type, DioExceptionType.connectionTimeout);
        });
      });

      test('deve funcionar com diferentes surveyIds', () async {
        // Arrange
        const differentSurveyId = 88888;
        final response = FakeResponse(data: {});
        when(
          () =>
              mockClient.put(NpsRoutes.markSurveyAsAnswered(differentSurveyId)),
        ).thenAnswer((_) async => Success(response));

        // Act
        final result = await repository.markAsAnswered(differentSurveyId);

        // Assert
        expect(result.isSuccess(), true);

        // Verify
        verify(
          () =>
              mockClient.put(NpsRoutes.markSurveyAsAnswered(differentSurveyId)),
        ).called(1);
      });
    });

    // ========================================
    // 4. TESTES DE INTEGRAÇÃO E CENÁRIOS COMPLEXOS
    // ========================================
    group('integration scenarios', () {
      test(
        'deve fazer fluxo completo: buscar → marcar visualizada → marcar respondida',
        () async {
          // Arrange
          const userId = 12442;
          const surveyId = 61687;
          final surveyJson = {
            'id': surveyId,
            'userId': userId,
            'event': 'npsTest',
            'hasAnswered': false,
            'hasViewed': false,
          };
          final getSurveyResponse = FakeResponse(data: surveyJson);
          final putResponse = FakeResponse(data: {});

          when(
            () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
          ).thenAnswer((_) async => Success(getSurveyResponse));
          when(
            () => mockClient.put(NpsRoutes.markSurveyAsViewed(surveyId)),
          ).thenAnswer((_) async => Success(putResponse));
          when(
            () => mockClient.put(NpsRoutes.markSurveyAsAnswered(surveyId)),
          ).thenAnswer((_) async => Success(putResponse));

          // Act - Buscar pesquisa
          final getSurveyResult = await repository.getCurrentSurvey(userId);
          expect(getSurveyResult.isSuccess(), true);

          int? fetchedSurveyId;
          getSurveyResult.fold((survey) {
            fetchedSurveyId = survey.id;
            expect(survey.shouldShowSurvey, true);
          }, (error) => fail('Não deveria retornar erro'));

          // Act - Marcar como visualizada
          final markViewedResult = await repository.markAsViewed(
            fetchedSurveyId!,
          );
          expect(markViewedResult.isSuccess(), true);

          // Act - Marcar como respondida
          final markAnsweredResult = await repository.markAsAnswered(
            fetchedSurveyId!,
          );
          expect(markAnsweredResult.isSuccess(), true);

          // Verify - Verificar que todas as chamadas foram feitas
          verify(
            () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
          ).called(1);
          verify(
            () => mockClient.put(NpsRoutes.markSurveyAsViewed(surveyId)),
          ).called(1);
          verify(
            () => mockClient.put(NpsRoutes.markSurveyAsAnswered(surveyId)),
          ).called(1);
        },
      );

      test(
        'deve lidar com erro na busca e não tentar marcar como visualizada',
        () async {
          // Arrange
          const userId = 12442;
          final exception = Exception('Network error');
          when(
            () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
          ).thenAnswer((_) async => Failure(exception));

          // Act
          final result = await repository.getCurrentSurvey(userId);

          // Assert
          expect(result.isError(), true);

          // Verify - Não deve ter chamado markAsViewed
          verify(
            () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId)),
          ).called(1);
          verifyNever(() => mockClient.put(any()));
        },
      );

      test('deve permitir múltiplas chamadas independentes', () async {
        // Arrange
        const userId1 = 111;
        const userId2 = 222;
        final surveyJson1 = {
          'id': 1,
          'userId': userId1,
          'event': 'event1',
          'hasAnswered': false,
          'hasViewed': false,
        };
        final surveyJson2 = {
          'id': 2,
          'userId': userId2,
          'event': 'event2',
          'hasAnswered': false,
          'hasViewed': false,
        };

        when(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId1)),
        ).thenAnswer((_) async => Success(FakeResponse(data: surveyJson1)));
        when(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId2)),
        ).thenAnswer((_) async => Success(FakeResponse(data: surveyJson2)));

        // Act
        final result1 = await repository.getCurrentSurvey(userId1);
        final result2 = await repository.getCurrentSurvey(userId2);

        // Assert
        expect(result1.isSuccess(), true);
        expect(result2.isSuccess(), true);

        result1.fold(
          (survey) => expect(survey.id, 1),
          (error) => fail('Não deveria retornar erro'),
        );

        result2.fold(
          (survey) => expect(survey.id, 2),
          (error) => fail('Não deveria retornar erro'),
        );

        // Verify
        verify(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId1)),
        ).called(1);
        verify(
          () => mockClient.get(NpsRoutes.getCurrentNpsSurvey(userId2)),
        ).called(1);
      });
    });
  });
}
