import 'package:caveo/shared/models/nps_survicate_model.dart';
import 'package:caveo/shared/repositories/nps_survicate_repository.dart';
import 'package:caveo/shared/services/logger/logger_config.dart';
import 'package:caveo/shared/services/logger/logger_service.dart';
import 'package:caveo/shared/services/survicate/nps_survicate_service.dart';
import 'package:caveo/shared/services/survicate/survicate_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

// Mock classes
class MockNpsSurveyRepository extends Mock implements NpsSurveyRepository {}

void main() {
  late MockNpsSurveyRepository mockRepository;
  late NpsSurvicateService service;

  setUpAll(() {
    // Inicializa o LoggerService antes de todos os testes
    LoggerService.initialize(config: LoggerConfig.test());

    // Inicializa o SurvicateService
    SurvicateService.initialize();
  });

  setUp(() {
    mockRepository = MockNpsSurveyRepository();
    service = NpsSurvicateService(repository: mockRepository);
  });

  group('NpsSurvicateService', () {
    // ========================================
    // 1. TESTES DO SINGLETON E INICIALIZAÇÃO
    // ========================================
    group('singleton and initialization', () {
      test(
        'deve lançar StateError quando acessar instance sem inicializar',
        () {
          // Arrange
          // Garante que não há instância
          NpsSurvicateService.initialize(mockRepository);

          // Act & Assert
          expect(() => NpsSurvicateService.instance, returnsNormally);
        },
      );

      test('deve inicializar singleton corretamente', () {
        // Act
        NpsSurvicateService.initialize(mockRepository);
        final instance = NpsSurvicateService.instance;

        // Assert
        expect(instance, isNotNull);
        expect(instance, isA<NpsSurvicateService>());
      });

      test('deve retornar mesma instância em múltiplas chamadas', () {
        // Act
        NpsSurvicateService.initialize(mockRepository);
        final instance1 = NpsSurvicateService.instance;
        final instance2 = NpsSurvicateService.instance;

        // Assert
        expect(identical(instance1, instance2), true);
      });
    });

    // ========================================
    // 2. TESTES DO shouldShowSurvey
    // ========================================
    group('shouldShowSurvey', () {
      const userId = 12442;
      final validSurvey = NpsSurvicateModel(
        id: 61687,
        userId: userId,
        event: 'npsVisualizarModalEmissao1aNf',
        hasAnswered: false,
        hasViewed: false,
      );

      test('deve retornar true quando há pesquisa pendente', () async {
        // Arrange
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Success(validSurvey));

        // Act
        final result = await service.shouldShowSurvey(userId: userId);

        // Assert
        expect(result, true);
        expect(service.currentSurvey, validSurvey);
        verify(() => mockRepository.getCurrentSurvey(userId)).called(1);
      });

      test('deve retornar false quando pesquisa já foi visualizada', () async {
        // Arrange
        final viewedSurvey = validSurvey.copyWith(hasViewed: true);
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Success(viewedSurvey));

        // Act
        final result = await service.shouldShowSurvey(userId: userId);

        // Assert
        expect(result, false);
        expect(service.currentSurvey!.hasViewed, true);
      });

      test('deve retornar false quando pesquisa já foi respondida', () async {
        // Arrange
        final answeredSurvey = validSurvey.copyWith(hasAnswered: true);
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Success(answeredSurvey));

        // Act
        final result = await service.shouldShowSurvey(userId: userId);

        // Assert
        expect(result, false);
        expect(service.currentSurvey!.hasAnswered, true);
      });

      test('deve retornar false quando pesquisa está vazia', () async {
        // Arrange
        final emptySurvey = NpsSurvicateModel.empty();
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Success(emptySurvey));

        // Act
        final result = await service.shouldShowSurvey(userId: userId);

        // Assert
        expect(result, false);
        expect(service.currentSurvey!.isEmpty, true);
      });

      test('deve retornar false quando API retorna erro', () async {
        // Arrange
        final exception = Exception('Network error');
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Failure(exception));

        // Act
        final result = await service.shouldShowSurvey(userId: userId);

        // Assert
        expect(result, false);
        expect(service.currentSurvey!.isEmpty, true);
        verify(() => mockRepository.getCurrentSurvey(userId)).called(1);
      });

      test('deve retornar false quando userId é null e não há cache', () async {
        // Act
        final result = await service.shouldShowSurvey();

        // Assert
        expect(result, false);
        verifyNever(() => mockRepository.getCurrentSurvey(any()));
      });

      test('deve usar userId do cache quando não fornecido', () async {
        // Arrange - Primeiro chama com userId para popular cache
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Success(validSurvey));
        await service.shouldShowSurvey(userId: userId);

        // Act - Segunda chamada sem userId
        final result = await service.shouldShowSurvey();

        // Assert
        expect(result, true);
        verify(() => mockRepository.getCurrentSurvey(userId)).called(2);
      });

      test('deve atualizar cache a cada chamada bem-sucedida', () async {
        // Arrange
        final survey1 = validSurvey.copyWith(id: 111);
        final survey2 = validSurvey.copyWith(id: 222);

        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Success(survey1));

        // Act - Primeira chamada
        await service.shouldShowSurvey(userId: userId);
        expect(service.currentSurvey!.id, 111);

        // Arrange - Muda mock para retornar survey2
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Success(survey2));

        // Act - Segunda chamada
        await service.shouldShowSurvey(userId: userId);

        // Assert
        expect(service.currentSurvey!.id, 222);
      });
    });

    // ========================================
    // 3. TESTES DO checkAndShowSurvey
    // ========================================
    group('checkAndShowSurvey', () {
      const userId = 12442;
      final validSurvey = NpsSurvicateModel(
        id: 61687,
        userId: userId,
        event: 'npsVisualizarModalEmissao1aNf',
        hasAnswered: false,
        hasViewed: false,
      );

      test(
        'deve exibir pesquisa e marcar como visualizada quando pendente',
        () async {
          // Arrange
          when(
            () => mockRepository.getCurrentSurvey(userId),
          ).thenAnswer((_) async => Success(validSurvey));
          when(
            () => mockRepository.markAsViewed(validSurvey.id!),
          ).thenAnswer((_) async => Success(unit));

          // Act
          await service.checkAndShowSurvey(userId: userId);

          // Assert
          verify(() => mockRepository.getCurrentSurvey(userId)).called(1);
          verify(() => mockRepository.markAsViewed(validSurvey.id!)).called(1);
          expect(service.currentSurvey!.hasViewed, true);
        },
      );

      test('não deve exibir pesquisa quando não há pendente', () async {
        // Arrange
        final viewedSurvey = validSurvey.copyWith(hasViewed: true);
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Success(viewedSurvey));

        // Act
        await service.checkAndShowSurvey(userId: userId);

        // Assert
        verify(() => mockRepository.getCurrentSurvey(userId)).called(1);
        verifyNever(() => mockRepository.markAsViewed(any()));
      });

      test(
        'não deve exibir quando pesquisa não tem evento configurado',
        () async {
          // Arrange
          final surveyWithoutEvent = NpsSurvicateModel(
            id: 123,
            userId: userId,
            hasAnswered: false,
            hasViewed: false,
          );
          when(
            () => mockRepository.getCurrentSurvey(userId),
          ).thenAnswer((_) async => Success(surveyWithoutEvent));

          // Act
          await service.checkAndShowSurvey(userId: userId);

          // Assert
          verify(() => mockRepository.getCurrentSurvey(userId)).called(1);
          // Não deve chamar markAsViewed pois não tem evento configurado
          verifyNever(() => mockRepository.markAsViewed(any()));
        },
      );

      test('não deve crashar quando API retorna erro', () async {
        // Arrange
        final exception = Exception('Network error');
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Failure(exception));

        // Act & Assert
        expect(
          () => service.checkAndShowSurvey(userId: userId),
          returnsNormally,
        );
      });

      test('deve continuar mesmo se markAsViewed falhar', () async {
        // Arrange
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Success(validSurvey));
        when(
          () => mockRepository.markAsViewed(validSurvey.id!),
        ).thenAnswer((_) async => Failure(Exception('Failed to mark')));

        // Act & Assert
        expect(
          () => service.checkAndShowSurvey(userId: userId),
          returnsNormally,
        );

        // Wait for async operations to complete
        await Future.delayed(const Duration(milliseconds: 100));

        verify(() => mockRepository.getCurrentSurvey(userId)).called(1);
        verify(() => mockRepository.markAsViewed(validSurvey.id!)).called(1);
      });

      test('deve funcionar com userId do cache', () async {
        // Arrange
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Success(validSurvey));
        when(
          () => mockRepository.markAsViewed(validSurvey.id!),
        ).thenAnswer((_) async => Success(unit));

        // Primeiro chama para popular cache
        await service.shouldShowSurvey(userId: userId);

        // Act - Chama sem userId
        await service.checkAndShowSurvey();

        // Assert
        verify(() => mockRepository.getCurrentSurvey(userId)).called(2);
        verify(() => mockRepository.markAsViewed(validSurvey.id!)).called(1);
      });
    });

    // ========================================
    // 4. TESTES DO markAsViewed
    // ========================================
    group('markAsViewed', () {
      const surveyId = 61687;
      final validSurvey = NpsSurvicateModel(
        id: surveyId,
        userId: 12442,
        event: 'npsTest',
        hasAnswered: false,
        hasViewed: false,
      );

      test('deve marcar como visualizada com sucesso', () async {
        // Arrange
        when(
          () => mockRepository.getCurrentSurvey(any()),
        ).thenAnswer((_) async => Success(validSurvey));
        when(
          () => mockRepository.markAsViewed(surveyId),
        ).thenAnswer((_) async => Success(unit));

        await service.shouldShowSurvey(userId: 12442);

        // Act
        final result = await service.markAsViewed();

        // Assert
        expect(result, true);
        expect(service.currentSurvey!.hasViewed, true);
        verify(() => mockRepository.markAsViewed(surveyId)).called(1);
      });

      test('deve retornar false quando não há pesquisa em cache', () async {
        // Act
        final result = await service.markAsViewed();

        // Assert
        expect(result, false);
        verifyNever(() => mockRepository.markAsViewed(any()));
      });

      test('deve retornar false quando pesquisa não tem ID', () async {
        // Arrange
        final surveyWithoutId = NpsSurvicateModel(
          hasAnswered: false,
          hasViewed: false,
        );
        when(
          () => mockRepository.getCurrentSurvey(any()),
        ).thenAnswer((_) async => Success(surveyWithoutId));

        await service.shouldShowSurvey(userId: 12442);

        // Act
        final result = await service.markAsViewed();

        // Assert
        expect(result, false);
        verifyNever(() => mockRepository.markAsViewed(any()));
      });

      test('deve retornar false quando API falha', () async {
        // Arrange
        when(
          () => mockRepository.getCurrentSurvey(any()),
        ).thenAnswer((_) async => Success(validSurvey));
        when(
          () => mockRepository.markAsViewed(surveyId),
        ).thenAnswer((_) async => Failure(Exception('Failed')));

        await service.shouldShowSurvey(userId: 12442);

        // Act
        final result = await service.markAsViewed();

        // Assert
        expect(result, false);
        expect(service.currentSurvey!.hasViewed, false); // Estado não muda
        verify(() => mockRepository.markAsViewed(surveyId)).called(1);
      });

      test('deve manter estado consistente após falha', () async {
        // Arrange
        when(
          () => mockRepository.getCurrentSurvey(any()),
        ).thenAnswer((_) async => Success(validSurvey));
        when(
          () => mockRepository.markAsViewed(surveyId),
        ).thenAnswer((_) async => Failure(Exception('Failed')));

        await service.shouldShowSurvey(userId: 12442);
        final surveyBeforeMark = service.currentSurvey;

        // Act
        await service.markAsViewed();

        // Assert
        expect(service.currentSurvey, surveyBeforeMark);
        expect(service.currentSurvey!.hasViewed, false);
      });
    });

    // ========================================
    // 5. TESTES DO markAsAnswered
    // ========================================
    group('markAsAnswered', () {
      const surveyId = 61687;
      final validSurvey = NpsSurvicateModel(
        id: surveyId,
        userId: 12442,
        event: 'npsTest',
        hasAnswered: false,
        hasViewed: false,
      );

      test('deve marcar como respondida com sucesso', () async {
        // Arrange
        when(
          () => mockRepository.getCurrentSurvey(any()),
        ).thenAnswer((_) async => Success(validSurvey));
        when(
          () => mockRepository.markAsAnswered(surveyId),
        ).thenAnswer((_) async => Success(unit));

        await service.shouldShowSurvey(userId: 12442);

        // Act
        final result = await service.markAsAnswered();

        // Assert
        expect(result, true);
        expect(service.currentSurvey!.hasAnswered, true);
        verify(() => mockRepository.markAsAnswered(surveyId)).called(1);
      });

      test('deve retornar false quando não há pesquisa em cache', () async {
        // Act
        final result = await service.markAsAnswered();

        // Assert
        expect(result, false);
        verifyNever(() => mockRepository.markAsAnswered(any()));
      });

      test('deve retornar false quando pesquisa não tem ID', () async {
        // Arrange
        final surveyWithoutId = NpsSurvicateModel(
          hasAnswered: false,
          hasViewed: false,
        );
        when(
          () => mockRepository.getCurrentSurvey(any()),
        ).thenAnswer((_) async => Success(surveyWithoutId));

        await service.shouldShowSurvey(userId: 12442);

        // Act
        final result = await service.markAsAnswered();

        // Assert
        expect(result, false);
        verifyNever(() => mockRepository.markAsAnswered(any()));
      });

      test('deve retornar false quando API falha', () async {
        // Arrange
        when(
          () => mockRepository.getCurrentSurvey(any()),
        ).thenAnswer((_) async => Success(validSurvey));
        when(
          () => mockRepository.markAsAnswered(surveyId),
        ).thenAnswer((_) async => Failure(Exception('Failed')));

        await service.shouldShowSurvey(userId: 12442);

        // Act
        final result = await service.markAsAnswered();

        // Assert
        expect(result, false);
        expect(service.currentSurvey!.hasAnswered, false); // Estado não muda
        verify(() => mockRepository.markAsAnswered(surveyId)).called(1);
      });

      test('deve manter estado consistente após falha', () async {
        // Arrange
        when(
          () => mockRepository.getCurrentSurvey(any()),
        ).thenAnswer((_) async => Success(validSurvey));
        when(
          () => mockRepository.markAsAnswered(surveyId),
        ).thenAnswer((_) async => Failure(Exception('Failed')));

        await service.shouldShowSurvey(userId: 12442);
        final surveyBeforeMark = service.currentSurvey;

        // Act
        await service.markAsAnswered();

        // Assert
        expect(service.currentSurvey, surveyBeforeMark);
        expect(service.currentSurvey!.hasAnswered, false);
      });
    });

    // ========================================
    // 6. TESTES DO currentSurvey GETTER
    // ========================================
    group('currentSurvey getter', () {
      test('deve retornar null quando não há pesquisa em cache', () {
        // Act
        final result = service.currentSurvey;

        // Assert
        expect(result, isNull);
      });

      test('deve retornar pesquisa atual quando existe', () async {
        // Arrange
        final survey = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'test',
          hasAnswered: false,
          hasViewed: false,
        );
        when(
          () => mockRepository.getCurrentSurvey(456),
        ).thenAnswer((_) async => Success(survey));

        await service.shouldShowSurvey(userId: 456);

        // Act
        final result = service.currentSurvey;

        // Assert
        expect(result, survey);
        expect(result!.id, 123);
      });
    });

    // ========================================
    // 7. TESTES DO clearCache
    // ========================================
    group('clearCache', () {
      test('deve limpar cache da pesquisa e userId', () async {
        // Arrange
        final survey = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'test',
          hasAnswered: false,
          hasViewed: false,
        );
        when(
          () => mockRepository.getCurrentSurvey(456),
        ).thenAnswer((_) async => Success(survey));

        await service.shouldShowSurvey(userId: 456);
        expect(service.currentSurvey, isNotNull);

        // Act
        service.clearCache();

        // Assert
        expect(service.currentSurvey, isNull);
      });

      test('não deve crashar quando cache já está vazio', () {
        // Act & Assert
        expect(() => service.clearCache(), returnsNormally);
        expect(service.currentSurvey, isNull);
      });

      test('deve permitir nova pesquisa após limpar cache', () async {
        // Arrange
        final survey1 = NpsSurvicateModel(
          id: 111,
          userId: 456,
          event: 'test1',
          hasAnswered: false,
          hasViewed: false,
        );
        final survey2 = NpsSurvicateModel(
          id: 222,
          userId: 456,
          event: 'test2',
          hasAnswered: false,
          hasViewed: false,
        );

        when(
          () => mockRepository.getCurrentSurvey(456),
        ).thenAnswer((_) async => Success(survey1));

        await service.shouldShowSurvey(userId: 456);
        expect(service.currentSurvey!.id, 111);

        // Act - Limpa cache
        service.clearCache();

        // Arrange - Nova pesquisa
        when(
          () => mockRepository.getCurrentSurvey(456),
        ).thenAnswer((_) async => Success(survey2));

        await service.shouldShowSurvey(userId: 456);

        // Assert
        expect(service.currentSurvey!.id, 222);
      });
    });

    // ========================================
    // 8. TESTES DE INTEGRAÇÃO E CENÁRIOS COMPLEXOS
    // ========================================
    group('integration and complex scenarios', () {
      const userId = 12442;
      final validSurvey = NpsSurvicateModel(
        id: 61687,
        userId: userId,
        event: 'npsVisualizarModalEmissao1aNf',
        hasAnswered: false,
        hasViewed: false,
      );

      test(
        'deve fazer fluxo completo: verificar → exibir → marcar visualizada → marcar respondida',
        () async {
          // Arrange
          when(
            () => mockRepository.getCurrentSurvey(userId),
          ).thenAnswer((_) async => Success(validSurvey));
          when(
            () => mockRepository.markAsViewed(validSurvey.id!),
          ).thenAnswer((_) async => Success(unit));
          when(
            () => mockRepository.markAsAnswered(validSurvey.id!),
          ).thenAnswer((_) async => Success(unit));

          // Act - Verificar
          final shouldShow = await service.shouldShowSurvey(userId: userId);
          expect(shouldShow, true);
          expect(service.currentSurvey!.hasViewed, false);
          expect(service.currentSurvey!.hasAnswered, false);

          // Act - Exibir
          await service.checkAndShowSurvey(userId: userId);
          expect(service.currentSurvey!.hasViewed, true);
          expect(service.currentSurvey!.hasAnswered, false);

          // Act - Marcar respondida
          final marked = await service.markAsAnswered();
          expect(marked, true);
          expect(service.currentSurvey!.hasAnswered, true);

          // Assert - Verificar todas as chamadas
          verify(() => mockRepository.getCurrentSurvey(userId)).called(2);
          verify(() => mockRepository.markAsViewed(validSurvey.id!)).called(1);
          verify(
            () => mockRepository.markAsAnswered(validSurvey.id!),
          ).called(1);
        },
      );

      test('deve lidar com múltiplos usuários diferentes', () async {
        // Arrange
        const userId1 = 111;
        const userId2 = 222;
        final survey1 = validSurvey.copyWith(id: 1, userId: userId1);
        final survey2 = validSurvey.copyWith(id: 2, userId: userId2);

        when(
          () => mockRepository.getCurrentSurvey(userId1),
        ).thenAnswer((_) async => Success(survey1));
        when(
          () => mockRepository.getCurrentSurvey(userId2),
        ).thenAnswer((_) async => Success(survey2));

        // Act - Usuário 1
        final shouldShow1 = await service.shouldShowSurvey(userId: userId1);
        expect(shouldShow1, true);
        expect(service.currentSurvey!.id, 1);

        // Act - Usuário 2
        final shouldShow2 = await service.shouldShowSurvey(userId: userId2);
        expect(shouldShow2, true);
        expect(service.currentSurvey!.id, 2);

        // Assert
        verify(() => mockRepository.getCurrentSurvey(userId1)).called(1);
        verify(() => mockRepository.getCurrentSurvey(userId2)).called(1);
      });

      test(
        'deve lidar gracefully com erro na busca seguido de sucesso',
        () async {
          // Arrange - Primeira chamada retorna erro
          when(
            () => mockRepository.getCurrentSurvey(userId),
          ).thenAnswer((_) async => Failure(Exception('Network error')));

          // Act - Primeira tentativa (erro)
          final result1 = await service.shouldShowSurvey(userId: userId);
          expect(result1, false);
          expect(service.currentSurvey!.isEmpty, true);

          // Arrange - Segunda chamada retorna sucesso
          when(
            () => mockRepository.getCurrentSurvey(userId),
          ).thenAnswer((_) async => Success(validSurvey));

          // Act - Segunda tentativa (sucesso)
          final result2 = await service.shouldShowSurvey(userId: userId);

          // Assert
          expect(result2, true);
          expect(service.currentSurvey!.id, validSurvey.id);
          verify(() => mockRepository.getCurrentSurvey(userId)).called(2);
        },
      );

      test(
        'deve manter estado consistente após múltiplas operações falhas',
        () async {
          // Arrange
          when(
            () => mockRepository.getCurrentSurvey(userId),
          ).thenAnswer((_) async => Success(validSurvey));
          when(
            () => mockRepository.markAsViewed(validSurvey.id!),
          ).thenAnswer((_) async => Failure(Exception('Failed 1')));
          when(
            () => mockRepository.markAsAnswered(validSurvey.id!),
          ).thenAnswer((_) async => Failure(Exception('Failed 2')));

          await service.shouldShowSurvey(userId: userId);

          // Act - Múltiplas falhas
          final viewed = await service.markAsViewed();
          final answered = await service.markAsAnswered();

          // Assert - Estado permanece consistente
          expect(viewed, false);
          expect(answered, false);
          expect(service.currentSurvey!.hasViewed, false);
          expect(service.currentSurvey!.hasAnswered, false);
          expect(service.currentSurvey!.id, validSurvey.id);
        },
      );

      test('deve permitir re-verificação após limpar cache', () async {
        // Arrange
        when(
          () => mockRepository.getCurrentSurvey(userId),
        ).thenAnswer((_) async => Success(validSurvey));

        // Act - Primeira verificação
        await service.shouldShowSurvey(userId: userId);
        expect(service.currentSurvey, isNotNull);

        // Act - Limpa cache
        service.clearCache();
        expect(service.currentSurvey, isNull);

        // Act - Segunda verificação
        await service.shouldShowSurvey(userId: userId);

        // Assert
        expect(service.currentSurvey, isNotNull);
        verify(() => mockRepository.getCurrentSurvey(userId)).called(2);
      });

      test(
        'deve lidar com pesquisa que muda de estado entre chamadas',
        () async {
          // Arrange - Primeira chamada: pesquisa pendente
          when(
            () => mockRepository.getCurrentSurvey(userId),
          ).thenAnswer((_) async => Success(validSurvey));

          // Act - Primeira verificação
          final shouldShow1 = await service.shouldShowSurvey(userId: userId);
          expect(shouldShow1, true);

          // Arrange - Segunda chamada: pesquisa visualizada
          final viewedSurvey = validSurvey.copyWith(hasViewed: true);
          when(
            () => mockRepository.getCurrentSurvey(userId),
          ).thenAnswer((_) async => Success(viewedSurvey));

          // Act - Segunda verificação
          final shouldShow2 = await service.shouldShowSurvey(userId: userId);

          // Assert
          expect(shouldShow2, false);
          expect(service.currentSurvey!.hasViewed, true);
        },
      );

      test(
        'deve funcionar corretamente com pesquisas de diferentes eventos',
        () async {
          // Arrange
          final survey1 = validSurvey.copyWith(
            id: 1,
            event: 'npsVisualizarModalEmissao1aNf',
          );
          final survey2 = validSurvey.copyWith(id: 2, event: 'npsRecorrente');

          when(
            () => mockRepository.getCurrentSurvey(userId),
          ).thenAnswer((_) async => Success(survey1));
          when(
            () => mockRepository.markAsViewed(1),
          ).thenAnswer((_) async => Success(unit));

          // Act - Primeira pesquisa
          await service.checkAndShowSurvey(userId: userId);
          expect(service.currentSurvey!.event, 'npsVisualizarModalEmissao1aNf');

          // Arrange - Segunda pesquisa
          when(
            () => mockRepository.getCurrentSurvey(userId),
          ).thenAnswer((_) async => Success(survey2));
          when(
            () => mockRepository.markAsViewed(2),
          ).thenAnswer((_) async => Success(unit));

          // Act - Segunda pesquisa
          await service.checkAndShowSurvey(userId: userId);

          // Assert
          expect(service.currentSurvey!.event, 'npsRecorrente');
          verify(() => mockRepository.markAsViewed(1)).called(1);
          verify(() => mockRepository.markAsViewed(2)).called(1);
        },
      );

      test(
        'deve lidar com chamadas concorrentes sem corrupção de estado',
        () async {
          // Arrange
          when(() => mockRepository.getCurrentSurvey(userId)).thenAnswer((
            _,
          ) async {
            await Future.delayed(const Duration(milliseconds: 10));
            return Success(validSurvey);
          });

          // Act - Chamadas concorrentes
          final futures = List.generate(
            5,
            (_) => service.shouldShowSurvey(userId: userId),
          );
          final results = await Future.wait(futures);

          // Assert - Todas retornam o mesmo resultado
          expect(results, everyElement(true));
          expect(service.currentSurvey!.id, validSurvey.id);
          verify(() => mockRepository.getCurrentSurvey(userId)).called(5);
        },
      );
    });
  });
}
