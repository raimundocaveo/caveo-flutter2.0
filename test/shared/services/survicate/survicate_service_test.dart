import 'package:caveo/shared/services/survicate/survicate_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:survicate_sdk/survicate_sdk.dart';
import 'package:survicate_sdk/user_trait.dart';


// Mock classes
class MockSurvicateSdk extends Mock implements SurvicateSdk {}

void main() {
  // Inicializa o binding do Flutter para testes
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SurvicateService', () {
    setUp(() {
      // Reset initialization state before each test
      // Note: In real implementation, you might need to expose a method to reset this state
    });

    group('initialize', () {
      test('deve inicializar o SDK com sucesso', () {
        // This test validates that initialization doesn't throw
        expect(() => SurvicateService.initialize(), returnsNormally);
      });

      test('deve ser idempotente (não crashar se chamado múltiplas vezes)', () {
        SurvicateService.initialize();
        expect(() => SurvicateService.initialize(), returnsNormally);
      });
    });

    group('setWorkspaceKey', () {
      test('não deve crashar com workspace key válida', () {
        expect(
          () => SurvicateService.setWorkspaceKey('test-workspace-key'),
          returnsNormally,
        );
      });

      test('não deve crashar com workspace key vazia', () {
        expect(() => SurvicateService.setWorkspaceKey(''), returnsNormally);
      });
    });

    group('enterScreen', () {
      test('não deve crashar com nome de tela válido', () {
        expect(
          () => SurvicateService.enterScreen('HomeScreen'),
          returnsNormally,
        );
      });

      test('não deve crashar com nome de tela vazio', () {
        expect(() => SurvicateService.enterScreen(''), returnsNormally);
      });

      test('deve aceitar nomes de telas com caracteres especiais', () {
        expect(
          () => SurvicateService.enterScreen('Screen-Name_123'),
          returnsNormally,
        );
      });
    });

    group('leaveScreen', () {
      test('não deve crashar com nome de tela válido', () {
        expect(
          () => SurvicateService.leaveScreen('HomeScreen'),
          returnsNormally,
        );
      });

      test('não deve crashar com nome de tela vazio', () {
        expect(() => SurvicateService.leaveScreen(''), returnsNormally);
      });
    });

    group('invokeEvent', () {
      test('não deve crashar com nome de evento válido', () {
        expect(
          () => SurvicateService.invokeEvent('button_clicked'),
          returnsNormally,
        );
      });

      test('não deve crashar com nome de evento vazio', () {
        expect(() => SurvicateService.invokeEvent(''), returnsNormally);
      });

      test('deve aceitar nomes de eventos com underscores', () {
        expect(
          () => SurvicateService.invokeEvent('purchase_completed'),
          returnsNormally,
        );
      });
    });

    group('invokeEventWithProperties', () {
      test('não deve crashar com propriedades válidas', () {
        expect(
          () => SurvicateService.invokeEventWithProperties(
            'purchase_completed',
            {'product': 'Premium Plan', 'price': '99.90'},
          ),
          returnsNormally,
        );
      });

      test('não deve crashar com propriedades vazias', () {
        expect(
          () =>
              SurvicateService.invokeEventWithProperties('button_clicked', {}),
          returnsNormally,
        );
      });

      test('não deve crashar com nome de evento vazio', () {
        expect(
          () =>
              SurvicateService.invokeEventWithProperties('', {'key': 'value'}),
          returnsNormally,
        );
      });

      test('deve aceitar múltiplas propriedades', () {
        expect(
          () => SurvicateService.invokeEventWithProperties('checkout', {
            'product': 'Premium',
            'price': '99.90',
            'currency': 'BRL',
            'user_id': '12345',
          }),
          returnsNormally,
        );
      });
    });

    group('setUserTrait', () {
      test('não deve crashar com trait válida', () {
        expect(
          () => SurvicateService.setUserTrait(
            UserTrait.string('email', 'user@example.com'),
          ),
          returnsNormally,
        );
      });

      test('deve aceitar diferentes tipos de valores', () {
        expect(
          () => SurvicateService.setUserTrait(UserTrait.num('age', 25)),
          returnsNormally,
        );
        expect(
          () =>
              SurvicateService.setUserTrait(UserTrait.bool('isPremium', true)),
          returnsNormally,
        );
        expect(
          () => SurvicateService.setUserTrait(
            UserTrait.dateTime('lastLogin', DateTime.now()),
          ),
          returnsNormally,
        );
      });
    });

    group('setUserTraits', () {
      test('não deve crashar com lista de traits válida', () {
        expect(
          () => SurvicateService.setUserTraits([
            UserTrait.string('email', 'user@example.com'),
            UserTrait.string('name', 'João Silva'),
            UserTrait.num('age', 25),
          ]),
          returnsNormally,
        );
      });

      test('não deve crashar com lista vazia', () {
        expect(() => SurvicateService.setUserTraits([]), returnsNormally);
      });

      test('deve aceitar múltiplas traits de tipos diferentes', () {
        expect(
          () => SurvicateService.setUserTraits([
            UserTrait.string('email', 'user@example.com'),
            UserTrait.num('age', 30),
            UserTrait.bool('isPremium', true),
            UserTrait.dateTime('lastLogin', DateTime.now()),
          ]),
          returnsNormally,
        );
      });
    });

    group('setLocale', () {
      test('não deve crashar com locale válido', () {
        expect(() => SurvicateService.setLocale('pt-BR'), returnsNormally);
      });

      test('não deve crashar com locale vazio', () {
        expect(() => SurvicateService.setLocale(''), returnsNormally);
      });

      test('deve aceitar diferentes formatos de locale', () {
        expect(() => SurvicateService.setLocale('en-US'), returnsNormally);
        expect(() => SurvicateService.setLocale('pt'), returnsNormally);
        expect(() => SurvicateService.setLocale('en'), returnsNormally);
      });
    });

    group('reset', () {
      test('não deve crashar ao resetar', () {
        expect(() => SurvicateService.reset(), returnsNormally);
      });

      test('deve permitir reinicialização após reset', () {
        SurvicateService.initialize();
        SurvicateService.reset();
        expect(() => SurvicateService.initialize(), returnsNormally);
      });
    });

    group('addEventListeners', () {
      test('deve retornar um listener válido', () {
        final listener = SurvicateService.addEventListeners(
          onSurveyDisplayed: (event) {},
        );
        expect(listener, isNotNull);
        expect(listener, isA<SurvicateEventListener>());
      });

      test('deve aceitar todos os callbacks', () {
        expect(
          () => SurvicateService.addEventListeners(
            onSurveyDisplayed: (event) {},
            onQuestionAnswered: (event) {},
            onSurveyClosed: (event) {},
            onSurveyCompleted: (event) {},
          ),
          returnsNormally,
        );
      });

      test('deve aceitar apenas alguns callbacks', () {
        expect(
          () => SurvicateService.addEventListeners(
            onSurveyDisplayed: (event) {},
            onSurveyCompleted: (event) {},
          ),
          returnsNormally,
        );
      });

      test('deve aceitar nenhum callback', () {
        expect(() => SurvicateService.addEventListeners(), returnsNormally);
      });
    });

    group('removeEventListener', () {
      test('não deve crashar ao remover listener válido', () {
        final listener = SurvicateService.addEventListeners(
          onSurveyDisplayed: (event) {},
        );
        expect(
          () => SurvicateService.removeEventListener(listener),
          returnsNormally,
        );
      });
    });

    group('removeDefaultEventListener', () {
      test('não deve crashar quando não há listener padrão', () {
        expect(
          () => SurvicateService.removeDefaultEventListener(),
          returnsNormally,
        );
      });

      test('não deve crashar após adicionar e remover listener padrão', () {
        SurvicateService.addEventListeners(onSurveyDisplayed: (event) {});
        expect(
          () => SurvicateService.removeDefaultEventListener(),
          returnsNormally,
        );
      });
    });

    group('Fluxo completo', () {
      test('deve executar um fluxo típico de uso sem erros', () {
        // Initialize
        SurvicateService.initialize();

        // Set user traits
        SurvicateService.setUserTraits([
          UserTrait.string('email', 'user@example.com'),
          UserTrait.string('name', 'Test User'),
          UserTrait.bool('isPremium', true),
        ]);

        // Set locale
        SurvicateService.setLocale('pt-BR');

        // Enter screen
        SurvicateService.enterScreen('HomeScreen');

        // Invoke event
        SurvicateService.invokeEvent('app_opened');

        // Invoke event with properties
        SurvicateService.invokeEventWithProperties('button_clicked', {
          'button': 'premium_upgrade',
        });

        // Add event listeners
        final listener = SurvicateService.addEventListeners(
          onSurveyDisplayed: (event) {},
          onSurveyCompleted: (event) {},
        );

        // Leave screen
        SurvicateService.leaveScreen('HomeScreen');

        // Remove listener
        SurvicateService.removeEventListener(listener);

        // Reset
        SurvicateService.reset();

        // All operations should complete without errors
        expect(true, true);
      });
    });

    group('Edge cases', () {
      test('deve lidar com múltiplas chamadas consecutivas', () {
        for (var i = 0; i < 10; i++) {
          SurvicateService.invokeEvent('test_event_$i');
        }
        expect(true, true);
      });

      test('deve lidar com strings muito longas', () {
        final longString = 'a' * 1000;
        expect(() => SurvicateService.enterScreen(longString), returnsNormally);
        expect(() => SurvicateService.invokeEvent(longString), returnsNormally);
      });

      test('deve lidar com caracteres especiais', () {
        expect(
          () => SurvicateService.invokeEvent('event-with-special-chars_123!'),
          returnsNormally,
        );
        expect(
          () => SurvicateService.setUserTrait(
            UserTrait.string('name', 'José María Ñoño'),
          ),
          returnsNormally,
        );
      });
    });
  });
}
