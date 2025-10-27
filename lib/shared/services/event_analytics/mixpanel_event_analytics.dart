import 'package:flutter/foundation.dart';
import 'package:mixpanel_flutter/mixpanel_flutter.dart';
import 'package:result_dart/result_dart.dart';
import '../../../support/utils/constants.dart';
import 'event_analytics.dart';

class MixPanelEventAnalytics extends EventAnalytics<Mixpanel> {
  Mixpanel? _mixpanelInstance;

  @override
  AsyncResult<Mixpanel> setup() async {
    final instance = _mixpanelInstance;
    if (instance != null) {
      return Success(instance);
    }

    try {
      final mixpanel = await Mixpanel.init(Constants.mixPanelToken);
      _mixpanelInstance = mixpanel;
      return Success(mixpanel);
    } on Exception catch (e) {
      return Failure(
        Exception('Error initializing Mixpanel: $e'),
      );
    }
  }

  @override
  AsyncResult<Unit> trackEvent(
    String eventName, {
    Map<String, dynamic>? parameters,
  }) async {
    final mixPanelSetup = await setup();

    final mixPanel = mixPanelSetup.getOrNull();

    if (mixPanel == null) {
      return Failure(Exception('Mixpanel instance is null'));
    }

    if (kDebugMode) {
      debugPrint('MixPanel Event: $eventName ${parameters ?? ''}');

      return const Success(unit);
    }

    mixPanel.track(eventName, properties: parameters);

    return const Success(unit);
  }
}
