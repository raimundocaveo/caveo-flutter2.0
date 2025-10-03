import 'package:result_dart/result_dart.dart';

enum CommonEventsAnalytics {
  clicked('clicked'),
  toggled('toggled'),
  viewed('viewed'),
  accessed('accessed'),
  finished('finished');

  final String value;
  const CommonEventsAnalytics(this.value);
}

abstract class EventAnalytics<T extends Object> {
  AsyncResult<T> setup();
  AsyncResult<Unit> trackEvent(
    String eventName, {
    Map<String, dynamic>? parameters,
  });

  static String _removeSpaces(String input) {
    return input.replaceAll(RegExp(r'\s+'), '-');
  }

  /// Creates an event name using the following structure:
  ///
  /// - Past tense verb (e.g., Clicked, Toggled, Viewed)
  /// - Clear object or element (e.g., Icon, Shortcut, Card, Tool, Carousel)
  /// - Descriptive context or function (e.g., Perfil Usuario, Fazer PIX, Simulador de Tributos)
  ///
  /// Example: `Clicked-Shortcut-FazerPIX`
  ///
  /// [eventName] should be a past tense verb.
  /// [elementName] should specify the object or element.
  /// [context] should describe the context or function.
  static String createEventName({
    required String eventName,
    required String elementName,
    required String context,
  }) {
    return [
      _removeSpaces(eventName),
      _removeSpaces(elementName),
      _removeSpaces(context),
    ].join('-');
  }
}
