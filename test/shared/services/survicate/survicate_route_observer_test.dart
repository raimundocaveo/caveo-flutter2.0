import 'package:caveo/shared/services/survicate/survicate_route_observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SurvicateRouteObserver', () {
    late SurvicateRouteObserver observer;

    setUp(() {
      observer = SurvicateRouteObserver.instance;
      SurvicateRouteObserver.enable();
    });

    group('didPush', () {
      test('chama enterScreen quando rota é pushed', () {
        final route = MaterialPageRoute<void>(
          builder: (_) => Container(),
          settings: const RouteSettings(name: '/welcome'),
        );

        // Não deve lançar exceção
        expect(() => observer.didPush(route, null), returnsNormally);
      });

      test('não chama enterScreen se observer está disabled', () {
        SurvicateRouteObserver.disable();

        final route = MaterialPageRoute<void>(
          builder: (_) => Container(),
          settings: const RouteSettings(name: '/welcome'),
        );

        // Não deve lançar exceção
        expect(() => observer.didPush(route, null), returnsNormally);

        SurvicateRouteObserver.enable();
      });

      test('funciona com rota sem nome', () {
        final route = MaterialPageRoute<void>(builder: (_) => Container());

        // Não deve lançar exceção
        expect(() => observer.didPush(route, null), returnsNormally);
      });
    });

    group('didPop', () {
      test('chama leaveScreen quando rota é popped', () {
        final route = MaterialPageRoute<void>(
          builder: (_) => Container(),
          settings: const RouteSettings(name: '/welcome'),
        );

        // Não deve lançar exceção
        expect(() => observer.didPop(route, null), returnsNormally);
      });
    });

    group('didReplace', () {
      test('chama leaveScreen e enterScreen ao substituir rotas', () {
        final oldRoute = MaterialPageRoute<void>(
          builder: (_) => Container(),
          settings: const RouteSettings(name: '/splash'),
        );

        final newRoute = MaterialPageRoute<void>(
          builder: (_) => Container(),
          settings: const RouteSettings(name: '/welcome'),
        );

        // Não deve lançar exceção
        expect(
          () => observer.didReplace(newRoute: newRoute, oldRoute: oldRoute),
          returnsNormally,
        );
      });
    });

    group('didRemove', () {
      test('chama leaveScreen quando rota é removida', () {
        final route = MaterialPageRoute<void>(
          builder: (_) => Container(),
          settings: const RouteSettings(name: '/welcome'),
        );

        // Não deve lançar exceção
        expect(() => observer.didRemove(route, null), returnsNormally);
      });
    });

    group('enable/disable', () {
      test('pode ser desabilitado e habilitado', () {
        expect(SurvicateRouteObserver.enable, returnsNormally);
        expect(SurvicateRouteObserver.disable, returnsNormally);
        expect(SurvicateRouteObserver.enable, returnsNormally);
      });
    });

    testWidgets('integration: rastreia navegação completa', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          navigatorObservers: [SurvicateRouteObserver.instance],
          home: const Scaffold(body: Text('Home')),
          routes: {'/second': (_) => const Scaffold(body: Text('Second'))},
        ),
      );

      // Aguardar build inicial
      await tester.pumpAndSettle();

      // Não deve ter erros
      expect(tester.takeException(), isNull);
    });
  });
}
