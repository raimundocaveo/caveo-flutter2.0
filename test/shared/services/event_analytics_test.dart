import 'package:caveo/shared/services/event_analytics/event_analytics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class MockEventAnalytics extends Mock implements EventAnalytics<Unit> {
  @override
  AsyncResult<Unit> setup() async {
    return const Success(unit);
  }

  @override
  AsyncResult<Unit> trackEvent(
    String eventName, {
    Map<String, dynamic>? parameters,
  }) async {
    return const Success(unit);
  }
}

void main() {
  group('EventsAnalytics', () {
    group('CommonEventsAnalytics', () {
      test('should have correct values', () {
        expect(CommonEventsAnalytics.clicked.value, 'clicked');
        expect(CommonEventsAnalytics.toggled.value, 'toggled');
        expect(CommonEventsAnalytics.viewed.value, 'viewed');
        expect(CommonEventsAnalytics.accessed.value, 'accessed');
      });
    });

    group('EventAnalytics.createEventName', () {
      test('should create event name with no spaces', () {
        final eventName = EventAnalytics.createEventName(
          eventName: 'Clicked',
          elementName: 'Shortcut',
          context: 'Fazer PIX',
        );
        expect(eventName, 'Clicked-Shortcut-Fazer-PIX');
      });

      test('should replace multiple spaces with single dash', () {
        final eventName = EventAnalytics.createEventName(
          eventName: 'Clicked',
          elementName: 'Icon',
          context: 'Perfil Usuario',
        );
        expect(eventName, 'Clicked-Icon-Perfil-Usuario');
      });

      test('should handle empty strings', () {
        final eventName = EventAnalytics.createEventName(
          eventName: '',
          elementName: '',
          context: '',
        );
        expect(eventName, '--');
      });
    });

    group('EventAnalytics abstract methods', () {
      late MockEventAnalytics analytics;

      setUp(() {
        analytics = MockEventAnalytics();
      });

      test('setup returns Success', () async {
        final result = await analytics.setup();
        expect(result.isSuccess(), true);
      });

      test('trackEvent returns Success', () async {
        final result = await analytics.trackEvent(
          'Clicked-Shortcut-FazerPIX',
          parameters: {'key': 'value'},
        );
        expect(result.isSuccess(), true);
      });
    });
  });
}
