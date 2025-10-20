import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class MockDatadogManager {
  List<String> startedViews = [];
  List<String> stoppedViews = [];

  void startView(String viewName) {
    startedViews.add(viewName);
  }

  void stopView(String viewName) {
    stoppedViews.add(viewName);
  }
}

void main() {
  group('DatadogNavigatorObserver', () {
    testWidgets('chama startView ao navegar para nova rota', (tester) async {
      final mockManager = MockDatadogManager();
      final observer = DatadogNavigatorObserverTest(manager: mockManager);

      await tester.pumpWidget(MaterialApp(
        navigatorObservers: [observer],
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => Navigator.of(context).pushNamed('/next'),
            child: Text('Ir para Next'),
          ),
        ),
        routes: {
          '/next': (context) => Scaffold(body: Text('Next')),
        },
      ));

      await tester.tap(find.text('Ir para Next'));
      await tester.pumpAndSettle();

  expect(mockManager.startedViews, isNotEmpty);
  expect(mockManager.startedViews.last, contains('/next'));
    });

    testWidgets('chama stopView ao voltar rota', (tester) async {
      final mockManager = MockDatadogManager();
      final observer = DatadogNavigatorObserverTest(manager: mockManager);

      await tester.pumpWidget(MaterialApp(
        navigatorObservers: [observer],
        home: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => Navigator.of(context).pushNamed('/next'),
            child: Text('Ir para Next'),
          ),
        ),
        routes: {
          '/next': (context) => Scaffold(
            body: Column(
              children: [
                Text('Next'),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('Voltar'),
                ),
              ],
            ),
          ),
        },
      ));

      await tester.tap(find.text('Ir para Next'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Voltar'));
      await tester.pumpAndSettle();

  expect(mockManager.stoppedViews, isNotEmpty);
  expect(mockManager.stoppedViews.last, contains('/next'));
    });
  });
}

// Classe de teste que injeta o mock
class DatadogNavigatorObserverTest extends NavigatorObserver {
  final MockDatadogManager manager;
  DatadogNavigatorObserverTest({required this.manager});

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final routeName = route.settings.name ?? route.runtimeType.toString();
    manager.startView(routeName);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final routeName = route.settings.name ?? route.runtimeType.toString();
    manager.stopView(routeName);
  }
}
