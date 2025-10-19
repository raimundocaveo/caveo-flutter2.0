import 'dart:async';
import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart';
import 'package:flutter/widgets.dart';

import '../logger/logger.dart';

/// Service for tracking RUM sessions when errors occur
/// This provides enhanced session tracking for debugging purposes
class RumSessionTracker {
  static RumSessionTracker? _instance;
  static RumSessionTracker get instance => _instance ??= RumSessionTracker._();

  RumSessionTracker._();

  bool _isTracking = false;
  bool _hasErrorOccurred = false;
  Timer? _trackingTimer;
  final Duration _trackingDuration = const Duration(minutes: 5);
  final Duration _errorCooldown = const Duration(minutes: 2);
  String? _currentSessionId;
  String? _currentScreen;
  bool _isAppInBackground = false;

  /// Whether session tracking is currently active
  bool get isTracking => _isTracking;

  /// Whether an error has occurred recently
  bool get hasErrorOccurred => _hasErrorOccurred;

  /// Current session ID
  String? get currentSessionId => _currentSessionId;

  /// Initialize the RUM session tracker
  void initialize() {
    LoggerService.info(
      'RUM Session Tracker inicializado',
      metadata: const LoggerMetadata(
        resource: 'RumSessionTracker',
        additionalData: {'action': 'initialize'},
      ),
    );
  }

  /// Handle app lifecycle changes (called from external lifecycle observer)
  void handleAppLifecycleChange(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _isAppInBackground = false;
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
        _isAppInBackground = true;
        // Stop tracking when app goes to background
        if (_isTracking) {
          stopErrorTracking(reason: 'app_backgrounded');
        }
        break;
      case AppLifecycleState.detached:
        _isAppInBackground = true;
        // Stop tracking when app is detached
        if (_isTracking) {
          stopErrorTracking(reason: 'app_detached');
        }
        break;
    }
  }

  /// Start enhanced RUM tracking for error sessions
  Future<void> startErrorTracking({
    required String errorType,
    required String errorMessage,
    String? userId,
    String? screen,
    Map<String, dynamic>? request,
    Map<String, dynamic>? additionalData,
  }) async {
    // If already tracking, restart for new error
    if (_isTracking) {
      LoggerService.info(
        'Novo erro detectado, reiniciando RUM tracking',
        metadata: LoggerMetadata(
          resource: 'RumSessionTracker',
          userId: userId,
          request: request,
          additionalData: {
            'action': 'restart_tracking',
            'error_type': errorType,
            'screen': screen,
          },
        ),
      );

      // Stop current tracking
      await stopErrorTracking(userId: userId, reason: 'new_error_detected');
    }

    try {
      // Generate session ID for this error session
      _currentSessionId =
          'error_session_${DateTime.now().millisecondsSinceEpoch}';

      // Update current screen
      _currentScreen = screen;

      // Add custom attributes to RUM session
      DatadogSdk.instance.rum
          ?.addAttribute('error_session_id', _currentSessionId);
      DatadogSdk.instance.rum?.addAttribute('error_type', errorType);
      DatadogSdk.instance.rum?.addAttribute('error_message', errorMessage);
      DatadogSdk.instance.rum?.addAttribute('error_triggered', true);
      DatadogSdk.instance.rum?.addAttribute(
          'tracking_started_at', DateTime.now().toIso8601String());
      DatadogSdk.instance.rum
          ?.addAttribute('current_screen', screen ?? 'unknown');
      DatadogSdk.instance.rum
          ?.addAttribute('app_in_background', _isAppInBackground);

      if (userId != null) {
        DatadogSdk.instance.rum?.addAttribute('user_id', userId);
      }

      // Add additional data as attributes
      if (additionalData != null) {
        additionalData.forEach((key, value) {
          DatadogSdk.instance.rum
              ?.addAttribute('error_data_$key', value.toString());
        });
      }

      // Track the error that triggered enhanced tracking
      DatadogSdk.instance.rum?.addError(
        errorMessage,
        RumErrorSource.source,
        attributes: {
          'error_type': errorType,
          'custom_session_id': _currentSessionId!,
          'triggered_enhanced_tracking': true,
        },
      );

      _isTracking = true;
      _hasErrorOccurred = true;

      LoggerService.info(
        'RUM tracking aprimorado iniciado devido a erro',
        metadata: LoggerMetadata(
          resource: 'RumSessionTracker',
          userId: userId,
          request: request,
          additionalData: {
            'action': 'start_error_tracking',
            'error_type': errorType,
            'error_message': errorMessage,
            'custom_session_id': _currentSessionId,
          },
          response: {
            'tracking_duration_minutes': _trackingDuration.inMinutes,
          },
        ),
      );

      // Set up automatic stop after duration
      _trackingTimer?.cancel();
      _trackingTimer = Timer(_trackingDuration, () {
        stopErrorTracking(userId: userId, reason: 'timeout');
      });

      // Set up error cooldown
      Timer(_errorCooldown, () {
        _hasErrorOccurred = false;
      });
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao iniciar RUM tracking aprimorado',
        error: e,
        metadata: LoggerMetadata(
          resource: 'RumSessionTracker',
          userId: userId,
          additionalData: {'action': 'start_error_tracking'},
          response: {'error': e.toString()},
        ),
      );
    }
  }

  /// Stop enhanced RUM tracking
  Future<void> stopErrorTracking({
    String? userId,
    String reason = 'manual',
  }) async {
    if (!_isTracking) {
      LoggerService.debug(
        'RUM tracking não está ativo, ignorando solicitação de parada',
        metadata: LoggerMetadata(
          resource: 'RumSessionTracker',
          userId: userId,
          additionalData: {'action': 'stop_tracking'},
        ),
      );
      return;
    }

    try {
      // Track the end of enhanced tracking
      DatadogSdk.instance.rum?.addAction(
        RumActionType.tap,
        'enhanced_tracking_stopped',
      );

      // Clear custom attributes
      DatadogSdk.instance.rum?.removeAttribute('error_session_id');
      DatadogSdk.instance.rum?.removeAttribute('error_type');
      DatadogSdk.instance.rum?.removeAttribute('error_message');
      DatadogSdk.instance.rum?.removeAttribute('error_triggered');
      DatadogSdk.instance.rum?.removeAttribute('tracking_started_at');

      _isTracking = false;
      _trackingTimer?.cancel();
      _trackingTimer = null;
      _currentSessionId = null;

      LoggerService.info(
        'RUM tracking aprimorado parado',
        metadata: LoggerMetadata(
          resource: 'RumSessionTracker',
          userId: userId,
          additionalData: {'action': 'stop_error_tracking'},
          response: {
            'reason': reason,
          },
        ),
      );
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao parar RUM tracking aprimorado',
        error: e,
        metadata: LoggerMetadata(
          resource: 'RumSessionTracker',
          userId: userId,
          additionalData: {'action': 'stop_error_tracking'},
          response: {'error': e.toString()},
        ),
      );
    }
  }

  /// Handle error and potentially start enhanced tracking
  Future<void> handleError({
    required String errorType,
    required String errorMessage,
    required Object error,
    String? userId,
    String? screen,
    Map<String, dynamic>? request,
    Map<String, dynamic>? additionalData,
  }) async {
    // Check if this is a significant error that should trigger enhanced tracking
    final shouldTrack = _shouldTrackForError(errorType, errorMessage);

    if (!shouldTrack) {
      await startErrorTracking(
        errorType: errorType,
        errorMessage: errorMessage,
        userId: userId,
        screen: screen,
        request: request,
        additionalData: {
          'error_object': error.toString(),
          ...?additionalData,
        },
      );
    } else {
      LoggerService.debug(
        'Erro não crítico, não iniciando RUM tracking aprimorado',
        metadata: LoggerMetadata(
          resource: 'RumSessionTracker',
          userId: userId,
          request: {
            'error_type': errorType,
            'error_message': errorMessage,
          },
          response: {
            'reason': 'not_critical_error',
          },
          additionalData: {
            'action': 'handle_error',
          },
        ),
      );
    }
  }

  /// Determine if an error should trigger enhanced RUM tracking
  bool _shouldTrackForError(String errorType, String errorMessage) {
    // Critical error types that should trigger enhanced tracking
    const criticalErrorTypes = [
      'authentication_failure',
      'network_error',
      'api_error',
      'validation_error',
      'storage_error',
      'crash',
      'exception',
      'timeout',
      'connection_error',
    ];

    // Critical error messages that should trigger enhanced tracking
    const criticalErrorMessages = [
      'session expired',
      'unauthorized',
      'forbidden',
      'not found',
      'server error',
      'timeout',
      'connection failed',
      'network error',
      'storage error',
      'validation failed',
    ];

    // Check if error type is critical
    if (criticalErrorTypes
        .any((type) => errorType.toLowerCase().contains(type))) {
      return true;
    }

    // Check if error message contains critical keywords
    if (criticalErrorMessages
        .any((msg) => errorMessage.toLowerCase().contains(msg))) {
      return true;
    }

    // If we already had an error recently, be more aggressive about tracking
    if (_hasErrorOccurred) {
      return true;
    }

    return false;
  }

  /// Track screen changes and handle automatic stopping
  void trackScreenChange({
    required String newScreen,
    String? userId,
  }) {
    final previousScreen = _currentScreen;
    _currentScreen = newScreen;

    // Update RUM session with new screen
    DatadogSdk.instance.rum?.addAttribute('current_screen', newScreen);

    LoggerService.debug(
      'Mudança de tela detectada',
      metadata: LoggerMetadata(
        resource: 'RumSessionTracker',
        userId: userId,
        additionalData: {'action': 'screen_change'},
        response: {
          'previous_screen': previousScreen,
          'new_screen': newScreen,
          'is_tracking': _isTracking,
        },
      ),
    );

    // Check if user navigated away from error-prone screens
    if (_isTracking && _shouldStopForScreenChange(previousScreen, newScreen)) {
      LoggerService.info(
        'Usuário saiu da tela com erro, parando tracking',
        metadata: LoggerMetadata(
          resource: 'RumSessionTracker',
          userId: userId,
          additionalData: {'action': 'auto_stop_screen_change'},
          response: {
            'previous_screen': previousScreen,
            'new_screen': newScreen,
          },
        ),
      );

      stopErrorTracking(
          userId: userId, reason: 'navigated_away_from_error_screen');
    }
  }

  /// Determine if tracking should stop based on screen change
  bool _shouldStopForScreenChange(String? previousScreen, String newScreen) {
    // Define error-prone screens that should continue tracking
    const errorProneScreens = [
      'login_screen',
      'error_screen',
      'loading_screen',
      'retry_screen',
      'debug_screen',
    ];

    // Define safe screens where we can stop tracking
    const safeScreens = [
      'home_screen',
      'dashboard_screen',
      'success_screen',
      'main_menu',
    ];

    // If previous screen was error-prone and new screen is safe, stop tracking
    if (previousScreen != null &&
        errorProneScreens.any((screen) => previousScreen.contains(screen)) &&
        safeScreens.any((screen) => newScreen.contains(screen))) {
      return true;
    }

    // If user navigates to a completely different flow, stop tracking
    if (previousScreen != null &&
        !previousScreen.contains('error') &&
        !previousScreen.contains('login') &&
        newScreen.contains('home')) {
      return true;
    }

    return false;
  }

  /// Add custom event to current session
  void addCustomEvent({
    required String eventName,
    Map<String, dynamic>? attributes,
    String? userId,
  }) {
    if (!_isTracking) return;

    DatadogSdk.instance.rum?.addAction(
      RumActionType.tap,
      eventName,
    );

    LoggerService.debug(
      'Evento customizado adicionado à sessão RUM',
      metadata: LoggerMetadata(
        resource: 'RumSessionTracker',
        userId: userId,
        additionalData: {'action': 'add_custom_event'},
        response: {
          'event_name': eventName,
          'custom_session_id': _currentSessionId,
        },
      ),
    );
  }

  /// Get current tracking status
  Map<String, dynamic> getStatus() {
    return {
      'is_tracking': _isTracking,
      'has_error_occurred': _hasErrorOccurred,
      'custom_session_id': _currentSessionId,
      'tracking_duration_minutes': _trackingDuration.inMinutes,
      'error_cooldown_minutes': _errorCooldown.inMinutes,
    };
  }

  /// Dispose resources
  void dispose() {
    _trackingTimer?.cancel();
    _trackingTimer = null;
    _isTracking = false;
    _hasErrorOccurred = false;
    _currentSessionId = null;
    _currentScreen = null;
    _isAppInBackground = false;
  }
}
