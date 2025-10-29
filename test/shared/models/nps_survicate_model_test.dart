import 'package:caveo/shared/models/nps_survicate_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NpsSurvicateModel', () {
    // ========================================
    // 1. TESTES DO CONSTRUTOR
    // ========================================
    group('constructor', () {
      test('deve criar modelo com todos os campos preenchidos', () {
        // Arrange & Act
        final createdAt = DateTime(2025, 10, 29, 10);
        final updatedAt = DateTime(2025, 10, 29, 11);

        final model = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'npsVisualizarModalEmissao1aNf',
          sendAt: '2025-10-29',
          value: 8,
          comment: 'Ótimo app!',
          createdAt: createdAt,
          updatedAt: updatedAt,
          hasAnswered: true,
          hasViewed: true,
        );

        // Assert
        expect(model.id, 123);
        expect(model.userId, 456);
        expect(model.event, 'npsVisualizarModalEmissao1aNf');
        expect(model.sendAt, '2025-10-29');
        expect(model.value, 8);
        expect(model.comment, 'Ótimo app!');
        expect(model.createdAt, createdAt);
        expect(model.updatedAt, updatedAt);
        expect(model.hasAnswered, true);
        expect(model.hasViewed, true);
      });

      test('deve criar modelo com campos opcionais null', () {
        // Arrange & Act
        const model = NpsSurvicateModel(hasAnswered: false, hasViewed: false);

        // Assert
        expect(model.id, isNull);
        expect(model.userId, isNull);
        expect(model.event, isNull);
        expect(model.sendAt, isNull);
        expect(model.value, isNull);
        expect(model.comment, isNull);
        expect(model.createdAt, isNull);
        expect(model.updatedAt, isNull);
        expect(model.hasAnswered, false);
        expect(model.hasViewed, false);
      });

      test(
        'deve criar modelo com hasAnswered e hasViewed como false por padrão',
        () {
          // Arrange & Act
          const model = NpsSurvicateModel(
            id: 123,
            hasAnswered: false,
            hasViewed: false,
          );

          // Assert
          expect(model.hasAnswered, false);
          expect(model.hasViewed, false);
        },
      );
    });

    // ========================================
    // 2. TESTES DO GETTER shouldShowSurvey
    // ========================================
    group('shouldShowSurvey', () {
      test(
        'deve retornar true quando tem ID e não foi respondida nem visualizada',
        () {
          // Arrange
          const model = NpsSurvicateModel(
            id: 123,
            hasAnswered: false,
            hasViewed: false,
          );

          // Act & Assert
          expect(model.shouldShowSurvey, true);
        },
      );

      test('deve retornar false quando ID é null', () {
        // Arrange
        const model = NpsSurvicateModel(hasAnswered: false, hasViewed: false);

        // Act & Assert
        expect(model.shouldShowSurvey, false);
      });

      test('deve retornar false quando hasAnswered é true', () {
        // Arrange
        const model = NpsSurvicateModel(
          id: 123,
          hasAnswered: true,
          hasViewed: false,
        );

        // Act & Assert
        expect(model.shouldShowSurvey, false);
      });

      test('deve retornar false quando hasViewed é true', () {
        // Arrange
        const model = NpsSurvicateModel(
          id: 123,
          hasAnswered: false,
          hasViewed: true,
        );

        // Act & Assert
        expect(model.shouldShowSurvey, false);
      });

      test('deve retornar false quando hasAnswered e hasViewed são true', () {
        // Arrange
        const model = NpsSurvicateModel(
          id: 123,
          hasAnswered: true,
          hasViewed: true,
        );

        // Act & Assert
        expect(model.shouldShowSurvey, false);
      });

      test(
        'deve retornar false quando ID é null e hasAnswered/hasViewed são false',
        () {
          // Arrange
          const model = NpsSurvicateModel(hasAnswered: false, hasViewed: false);

          // Act & Assert
          expect(model.shouldShowSurvey, false);
        },
      );
    });

    // ========================================
    // 3. TESTES DO GETTER isEmpty
    // ========================================
    group('isEmpty', () {
      test('deve retornar true quando todos os campos são null', () {
        // Arrange
        const model = NpsSurvicateModel(hasAnswered: false, hasViewed: false);

        // Act & Assert
        expect(model.isEmpty, true);
      });

      test('deve retornar false quando ID não é null', () {
        // Arrange
        const model = NpsSurvicateModel(
          id: 123,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model.isEmpty, false);
      });

      test('deve retornar false quando userId não é null', () {
        // Arrange
        const model = NpsSurvicateModel(
          userId: 456,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model.isEmpty, false);
      });

      test('deve retornar false quando event não é null', () {
        // Arrange
        const model = NpsSurvicateModel(
          event: 'test_event',
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model.isEmpty, false);
      });

      test('deve retornar false quando sendAt não é null', () {
        // Arrange
        const model = NpsSurvicateModel(
          sendAt: '2025-10-29',
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model.isEmpty, false);
      });

      test('deve retornar false quando value não é null', () {
        // Arrange
        const model = NpsSurvicateModel(
          value: 8,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model.isEmpty, false);
      });

      test('deve retornar false quando comment não é null', () {
        // Arrange
        const model = NpsSurvicateModel(
          comment: 'Ótimo!',
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model.isEmpty, false);
      });

      test('deve retornar false quando createdAt não é null', () {
        // Arrange
        final model = NpsSurvicateModel(
          createdAt: DateTime(2025, 10, 29),
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model.isEmpty, false);
      });

      test('deve retornar false quando updatedAt não é null', () {
        // Arrange
        final model = NpsSurvicateModel(
          updatedAt: DateTime(2025, 10, 29),
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model.isEmpty, false);
      });

      test('deve retornar false quando vários campos não são null', () {
        // Arrange
        final model = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'test',
          createdAt: DateTime(2025, 10, 29),
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model.isEmpty, false);
      });
    });

    // ========================================
    // 4. TESTES DO fromJson
    // ========================================
    group('fromJson', () {
      test('deve criar modelo a partir de JSON completo', () {
        // Arrange
        final json = {
          'id': 123,
          'userId': 456,
          'event': 'npsVisualizarModalEmissao1aNf',
          'sendAt': '2025-10-29',
          'value': 8,
          'comment': 'Ótimo app!',
          'createdAt': '2025-10-29T10:00:00.000Z',
          'updatedAt': '2025-10-29T11:00:00.000Z',
          'hasAnswered': true,
          'hasViewed': true,
        };

        // Act
        final model = NpsSurvicateModel.fromJson(json);

        // Assert
        expect(model.id, 123);
        expect(model.userId, 456);
        expect(model.event, 'npsVisualizarModalEmissao1aNf');
        expect(model.sendAt, '2025-10-29');
        expect(model.value, 8);
        expect(model.comment, 'Ótimo app!');
        expect(model.createdAt, DateTime.parse('2025-10-29T10:00:00.000Z'));
        expect(model.updatedAt, DateTime.parse('2025-10-29T11:00:00.000Z'));
        expect(model.hasAnswered, true);
        expect(model.hasViewed, true);
      });

      test('deve criar modelo a partir de JSON com campos null', () {
        // Arrange
        final json = {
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

        // Act
        final model = NpsSurvicateModel.fromJson(json);

        // Assert
        expect(model.id, isNull);
        expect(model.userId, isNull);
        expect(model.event, isNull);
        expect(model.sendAt, isNull);
        expect(model.value, isNull);
        expect(model.comment, isNull);
        expect(model.createdAt, isNull);
        expect(model.updatedAt, isNull);
        expect(model.hasAnswered, false);
        expect(model.hasViewed, false);
      });

      test('deve criar modelo com hasAnswered false quando campo ausente', () {
        // Arrange
        final json = {'id': 123};

        // Act
        final model = NpsSurvicateModel.fromJson(json);

        // Assert
        expect(model.hasAnswered, false);
        expect(model.hasViewed, false);
      });

      test('deve criar modelo com hasViewed false quando campo ausente', () {
        // Arrange
        final json = {'id': 123, 'hasAnswered': true};

        // Act
        final model = NpsSurvicateModel.fromJson(json);

        // Assert
        expect(model.hasViewed, false);
      });

      test('deve parsear DateTime corretamente quando createdAt presente', () {
        // Arrange
        final json = {
          'id': 123,
          'createdAt': '2025-10-29T10:30:45.123Z',
          'hasAnswered': false,
          'hasViewed': false,
        };

        // Act
        final model = NpsSurvicateModel.fromJson(json);

        // Assert
        expect(model.createdAt, DateTime.parse('2025-10-29T10:30:45.123Z'));
      });

      test('deve parsear DateTime corretamente quando updatedAt presente', () {
        // Arrange
        final json = {
          'id': 123,
          'updatedAt': '2025-10-29T15:45:30.999Z',
          'hasAnswered': false,
          'hasViewed': false,
        };

        // Act
        final model = NpsSurvicateModel.fromJson(json);

        // Assert
        expect(model.updatedAt, DateTime.parse('2025-10-29T15:45:30.999Z'));
      });

      test('deve retornar createdAt null quando campo ausente', () {
        // Arrange
        final json = {'id': 123, 'hasAnswered': false, 'hasViewed': false};

        // Act
        final model = NpsSurvicateModel.fromJson(json);

        // Assert
        expect(model.createdAt, isNull);
      });

      test('deve retornar updatedAt null quando campo ausente', () {
        // Arrange
        final json = {'id': 123, 'hasAnswered': false, 'hasViewed': false};

        // Act
        final model = NpsSurvicateModel.fromJson(json);

        // Assert
        expect(model.updatedAt, isNull);
      });

      test('deve parsear JSON com apenas alguns campos', () {
        // Arrange
        final json = {
          'id': 123,
          'event': 'npsRecorrente',
          'hasAnswered': false,
          'hasViewed': false,
        };

        // Act
        final model = NpsSurvicateModel.fromJson(json);

        // Assert
        expect(model.id, 123);
        expect(model.event, 'npsRecorrente');
        expect(model.userId, isNull);
        expect(model.sendAt, isNull);
        expect(model.value, isNull);
        expect(model.comment, isNull);
      });
    });

    // ========================================
    // 5. TESTES DO toJson
    // ========================================
    group('toJson', () {
      test('deve converter modelo completo para JSON', () {
        // Arrange
        final createdAt = DateTime(2025, 10, 29, 10);
        final updatedAt = DateTime(2025, 10, 29, 11);

        final model = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'npsVisualizarModalEmissao1aNf',
          sendAt: '2025-10-29',
          value: 8,
          comment: 'Ótimo app!',
          createdAt: createdAt,
          updatedAt: updatedAt,
          hasAnswered: true,
          hasViewed: true,
        );

        // Act
        final json = model.toJson();

        // Assert
        expect(json['id'], 123);
        expect(json['userId'], 456);
        expect(json['event'], 'npsVisualizarModalEmissao1aNf');
        expect(json['sendAt'], '2025-10-29');
        expect(json['value'], 8);
        expect(json['comment'], 'Ótimo app!');
        expect(json['createdAt'], createdAt.toIso8601String());
        expect(json['updatedAt'], updatedAt.toIso8601String());
        expect(json['hasAnswered'], true);
        expect(json['hasViewed'], true);
      });

      test('deve converter modelo vazio para JSON com nulls', () {
        // Arrange
        const model = NpsSurvicateModel(hasAnswered: false, hasViewed: false);

        // Act
        final json = model.toJson();

        // Assert
        expect(json['id'], isNull);
        expect(json['userId'], isNull);
        expect(json['event'], isNull);
        expect(json['sendAt'], isNull);
        expect(json['value'], isNull);
        expect(json['comment'], isNull);
        expect(json['createdAt'], isNull);
        expect(json['updatedAt'], isNull);
        expect(json['hasAnswered'], false);
        expect(json['hasViewed'], false);
      });

      test('deve converter DateTime para ISO8601 string', () {
        // Arrange
        final createdAt = DateTime(2025, 10, 29, 10, 30, 45);
        final model = NpsSurvicateModel(
          id: 123,
          createdAt: createdAt,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act
        final json = model.toJson();

        // Assert
        expect(json['createdAt'], createdAt.toIso8601String());
      });

      test('deve ser reversível (fromJson → toJson → fromJson)', () {
        // Arrange
        final originalJson = {
          'id': 123,
          'userId': 456,
          'event': 'test_event',
          'sendAt': '2025-10-29',
          'value': 8,
          'comment': 'Test',
          'createdAt': '2025-10-29T10:00:00.000Z',
          'updatedAt': '2025-10-29T11:00:00.000Z',
          'hasAnswered': true,
          'hasViewed': false,
        };

        // Act
        final model = NpsSurvicateModel.fromJson(originalJson);
        final newJson = model.toJson();
        final newModel = NpsSurvicateModel.fromJson(newJson);

        // Assert
        expect(newModel.id, model.id);
        expect(newModel.userId, model.userId);
        expect(newModel.event, model.event);
        expect(newModel.sendAt, model.sendAt);
        expect(newModel.value, model.value);
        expect(newModel.comment, model.comment);
        expect(newModel.hasAnswered, model.hasAnswered);
        expect(newModel.hasViewed, model.hasViewed);
      });
    });

    // ========================================
    // 6. TESTES DO copyWith
    // ========================================
    group('copyWith', () {
      test('deve criar cópia modificando apenas ID', () {
        // Arrange
        const original = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'test',
          hasAnswered: false,
          hasViewed: false,
        );

        // Act
        final copy = original.copyWith(id: 999);

        // Assert
        expect(copy.id, 999);
        expect(copy.userId, 456);
        expect(copy.event, 'test');
        expect(copy.hasAnswered, false);
        expect(copy.hasViewed, false);
      });

      test('deve criar cópia modificando hasAnswered', () {
        // Arrange
        const original = NpsSurvicateModel(
          id: 123,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act
        final copy = original.copyWith(hasAnswered: true);

        // Assert
        expect(copy.hasAnswered, true);
        expect(copy.id, 123);
        expect(copy.hasViewed, false);
      });

      test('deve criar cópia modificando hasViewed', () {
        // Arrange
        const original = NpsSurvicateModel(
          id: 123,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act
        final copy = original.copyWith(hasViewed: true);

        // Assert
        expect(copy.hasViewed, true);
        expect(copy.id, 123);
        expect(copy.hasAnswered, false);
      });

      test('deve criar cópia modificando múltiplos campos', () {
        // Arrange
        const original = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'old_event',
          hasAnswered: false,
          hasViewed: false,
        );

        // Act
        final copy = original.copyWith(
          event: 'new_event',
          hasAnswered: true,
          hasViewed: true,
        );

        // Assert
        expect(copy.event, 'new_event');
        expect(copy.hasAnswered, true);
        expect(copy.hasViewed, true);
        expect(copy.id, 123);
        expect(copy.userId, 456);
      });

      test(
        'deve criar cópia sem modificações quando nenhum parâmetro fornecido',
        () {
          // Arrange
          const original = NpsSurvicateModel(
            id: 123,
            userId: 456,
            hasAnswered: false,
            hasViewed: false,
          );

          // Act
          final copy = original.copyWith();

          // Assert
          expect(copy.id, original.id);
          expect(copy.userId, original.userId);
          expect(copy.hasAnswered, original.hasAnswered);
          expect(copy.hasViewed, original.hasViewed);
        },
      );

      test('deve criar cópia modificando DateTime', () {
        // Arrange
        final oldDate = DateTime(2025, 10, 29);
        final newDate = DateTime(2025, 10, 30);

        final original = NpsSurvicateModel(
          id: 123,
          createdAt: oldDate,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act
        final copy = original.copyWith(createdAt: newDate);

        // Assert
        expect(copy.createdAt, newDate);
        expect(copy.id, 123);
      });

      test('deve criar cópia modificando todos os campos', () {
        // Arrange
        final oldCreatedAt = DateTime(2025, 10, 29);
        final oldUpdatedAt = DateTime(2025, 10, 29);
        final newCreatedAt = DateTime(2025, 10, 30);
        final newUpdatedAt = DateTime(2025, 10, 30);

        final original = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'old',
          sendAt: '2025-10-29',
          value: 5,
          comment: 'old comment',
          createdAt: oldCreatedAt,
          updatedAt: oldUpdatedAt,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act
        final copy = original.copyWith(
          id: 999,
          userId: 888,
          event: 'new',
          sendAt: '2025-10-30',
          value: 10,
          comment: 'new comment',
          createdAt: newCreatedAt,
          updatedAt: newUpdatedAt,
          hasAnswered: true,
          hasViewed: true,
        );

        // Assert
        expect(copy.id, 999);
        expect(copy.userId, 888);
        expect(copy.event, 'new');
        expect(copy.sendAt, '2025-10-30');
        expect(copy.value, 10);
        expect(copy.comment, 'new comment');
        expect(copy.createdAt, newCreatedAt);
        expect(copy.updatedAt, newUpdatedAt);
        expect(copy.hasAnswered, true);
        expect(copy.hasViewed, true);
      });
    });

    // ========================================
    // 7. TESTES DO empty()
    // ========================================
    group('empty', () {
      test('deve criar modelo vazio com todos os campos null', () {
        // Act
        final model = NpsSurvicateModel.empty();

        // Assert
        expect(model.id, isNull);
        expect(model.userId, isNull);
        expect(model.event, isNull);
        expect(model.sendAt, isNull);
        expect(model.value, isNull);
        expect(model.comment, isNull);
        expect(model.createdAt, isNull);
        expect(model.updatedAt, isNull);
        expect(model.hasAnswered, false);
        expect(model.hasViewed, false);
      });

      test('modelo vazio deve retornar isEmpty como true', () {
        // Act
        final model = NpsSurvicateModel.empty();

        // Assert
        expect(model.isEmpty, true);
      });

      test('modelo vazio deve retornar shouldShowSurvey como false', () {
        // Act
        final model = NpsSurvicateModel.empty();

        // Assert
        expect(model.shouldShowSurvey, false);
      });
    });

    // ========================================
    // 8. TESTES DO OPERADOR ==
    // ========================================
    group('equality operator (==)', () {
      test('deve retornar true para modelos idênticos', () {
        // Arrange

        const model1 = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'test',
          sendAt: '2025-10-29',
          value: 8,
          comment: 'Test',
          hasAnswered: true,
          hasViewed: false,
        );

        const model2 = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'test',
          sendAt: '2025-10-29',
          value: 8,
          comment: 'Test',
          hasAnswered: true,
          hasViewed: false,
        );

        // Act & Assert
        expect(model1 == model2, true);
        expect(model1.hashCode, model2.hashCode);
      });

      test('deve retornar true para mesma instância', () {
        // Arrange
        const model = NpsSurvicateModel(
          id: 123,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model == model, true);
      });

      test('deve retornar false para modelos com IDs diferentes', () {
        // Arrange
        const model1 = NpsSurvicateModel(
          id: 123,
          hasAnswered: false,
          hasViewed: false,
        );

        const model2 = NpsSurvicateModel(
          id: 456,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model1 == model2, false);
      });

      test('deve retornar false para modelos com eventos diferentes', () {
        // Arrange
        const model1 = NpsSurvicateModel(
          id: 123,
          event: 'event1',
          hasAnswered: false,
          hasViewed: false,
        );

        const model2 = NpsSurvicateModel(
          id: 123,
          event: 'event2',
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model1 == model2, false);
      });

      test('deve retornar false para modelos com hasAnswered diferentes', () {
        // Arrange
        const model1 = NpsSurvicateModel(
          id: 123,
          hasAnswered: false,
          hasViewed: false,
        );

        const model2 = NpsSurvicateModel(
          id: 123,
          hasAnswered: true,
          hasViewed: false,
        );

        // Act & Assert
        expect(model1 == model2, false);
      });

      test('deve retornar false para modelos com hasViewed diferentes', () {
        // Arrange
        const model1 = NpsSurvicateModel(
          id: 123,
          hasAnswered: false,
          hasViewed: false,
        );

        const model2 = NpsSurvicateModel(
          id: 123,
          hasAnswered: false,
          hasViewed: true,
        );

        // Act & Assert
        expect(model1 == model2, false);
      });

      test('deve retornar false para modelos com datas diferentes', () {
        // Arrange
        final model1 = NpsSurvicateModel(
          id: 123,
          createdAt: DateTime(2025, 10, 29),
          hasAnswered: false,
          hasViewed: false,
        );

        final model2 = NpsSurvicateModel(
          id: 123,
          createdAt: DateTime(2025, 10, 30),
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model1 == model2, false);
      });
    });

    // ========================================
    // 9. TESTES DO hashCode
    // ========================================
    group('hashCode', () {
      test('deve retornar mesmo hashCode para modelos idênticos', () {
        // Arrange
        const model1 = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'test',
          hasAnswered: true,
          hasViewed: false,
        );

        const model2 = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'test',
          hasAnswered: true,
          hasViewed: false,
        );

        // Act & Assert
        expect(model1.hashCode, model2.hashCode);
      });

      test('deve retornar hashCode diferentes para modelos diferentes', () {
        // Arrange
        const model1 = NpsSurvicateModel(
          id: 123,
          hasAnswered: false,
          hasViewed: false,
        );

        const model2 = NpsSurvicateModel(
          id: 456,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act & Assert
        expect(model1.hashCode, isNot(model2.hashCode));
      });
    });

    // ========================================
    // 10. TESTES DO toString
    // ========================================
    group('toString', () {
      test('deve retornar representação string com campos principais', () {
        // Arrange
        const model = NpsSurvicateModel(
          id: 123,
          event: 'npsTest',
          hasAnswered: true,
          hasViewed: false,
        );

        // Act
        final result = model.toString();

        // Assert
        expect(result, contains('NpsSurveyModel'));
        expect(result, contains('id: 123'));
        expect(result, contains('event: npsTest'));
        expect(result, contains('hasAnswered: true'));
        expect(result, contains('hasViewed: false'));
        expect(result, contains('shouldShow: false')); // hasAnswered=true
      });

      test('deve retornar representação string para modelo vazio', () {
        // Arrange
        final model = NpsSurvicateModel.empty();

        // Act
        final result = model.toString();

        // Assert
        expect(result, contains('NpsSurveyModel'));
        expect(result, contains('id: null'));
        expect(result, contains('event: null'));
        expect(result, contains('hasAnswered: false'));
        expect(result, contains('hasViewed: false'));
        expect(result, contains('shouldShow: false'));
      });

      test('deve refletir shouldShow correto no toString', () {
        // Arrange
        const model = NpsSurvicateModel(
          id: 123,
          event: 'test',
          hasAnswered: false,
          hasViewed: false,
        );

        // Act
        final result = model.toString();

        // Assert
        expect(result, contains('shouldShow: true'));
      });
    });

    // ========================================
    // 11. TESTES DE CENÁRIOS COMPLEXOS
    // ========================================
    group('complex scenarios', () {
      test('deve manter integridade após múltiplas operações copyWith', () {
        // Arrange
        const original = NpsSurvicateModel(
          id: 123,
          event: 'test',
          hasAnswered: false,
          hasViewed: false,
        );

        // Act
        final step1 = original.copyWith(hasViewed: true);
        final step2 = step1.copyWith(hasAnswered: true);
        final step3 = step2.copyWith(value: 8);

        // Assert
        expect(step3.id, 123);
        expect(step3.event, 'test');
        expect(step3.hasViewed, true);
        expect(step3.hasAnswered, true);
        expect(step3.value, 8);
        expect(step3.shouldShowSurvey, false); // hasAnswered=true
      });

      test('deve serializar e desserializar mantendo estado', () {
        // Arrange
        final original = NpsSurvicateModel(
          id: 61687,
          userId: 12442,
          event: 'npsVisualizarModalEmissao1aNf',
          sendAt: '2025-10-29',
          value: 9,
          comment: 'Excelente!',
          createdAt: DateTime(2025, 10, 29, 10),
          updatedAt: DateTime(2025, 10, 29, 11),
          hasAnswered: true,
          hasViewed: true,
        );

        // Act
        final json = original.toJson();
        final restored = NpsSurvicateModel.fromJson(json);

        // Assert
        expect(restored, original);
        expect(restored.shouldShowSurvey, original.shouldShowSurvey);
        expect(restored.isEmpty, original.isEmpty);
      });

      test('deve funcionar corretamente em collections (Set)', () {
        // Arrange
        const model1 = NpsSurvicateModel(
          id: 123,
          hasAnswered: false,
          hasViewed: false,
        );

        const model2 = NpsSurvicateModel(
          id: 456,
          hasAnswered: false,
          hasViewed: false,
        );

        const model3 = NpsSurvicateModel(
          id: 789,
          hasAnswered: false,
          hasViewed: false,
        );

        // Act
        final set = {model1, model2, model3};

        // Assert
        expect(set.length, 3); // Todos os modelos são diferentes
        expect(set.contains(model1), true);
        expect(set.contains(model2), true);
        expect(set.contains(model3), true);
      });

      test('deve simular fluxo completo de visualização e resposta', () {
        // Arrange - Pesquisa nova
        const initial = NpsSurvicateModel(
          id: 123,
          userId: 456,
          event: 'npsTest',
          hasAnswered: false,
          hasViewed: false,
        );

        expect(initial.shouldShowSurvey, true);

        // Act - Usuário visualiza
        final viewed = initial.copyWith(hasViewed: true);
        expect(viewed.shouldShowSurvey, false); // Não mostra mais

        // Act - Usuário responde
        final answered = viewed.copyWith(hasAnswered: true, value: 9);

        // Assert
        expect(answered.hasViewed, true);
        expect(answered.hasAnswered, true);
        expect(answered.value, 9);
        expect(answered.shouldShowSurvey, false);
      });
    });
  });
}
