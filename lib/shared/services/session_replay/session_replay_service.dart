import 'dart:async';

import '../logger/logger.dart';
import 'rum_session_tracker.dart';

class SessionReplayService {
  static SessionReplayService? _instance;
  static SessionReplayService get instance =>
      _instance ??= SessionReplayService._();

  SessionReplayService._();

  bool _isRecording = false;
  bool _hasErrorOccurred = false;
  Timer? _recordingTimer;
  final Duration _recordingDuration = const Duration(minutes: 5);
  final Duration _errorCooldown = const Duration(minutes: 2);

  bool get isRecording => _isRecording;

  bool get hasErrorOccurred => _hasErrorOccurred;

  void initialize() {
    // Initialize RUM session tracker
    RumSessionTracker.instance.initialize();

    LoggerService.info(
      'Session Replay Service inicializado',
      metadata: const LoggerMetadata(
        resource: 'SessionReplayService',
        additionalData: {'action': 'initialize'},
      ),
    );
  }

  Future<void> startRecording({
    required String errorType,
    required String errorMessage,
    String? userId,
    Map<String, dynamic>? additionalData,
  }) async {
    if (_isRecording) {
      LoggerService.debug(
        'Session replay já está gravando, ignorando nova solicitação',
        metadata: LoggerMetadata(
          resource: 'SessionReplayService',
          userId: userId,
          additionalData: {'action': 'start_recording'},
        ),
      );
      return;
    }

    try {
      // Start enhanced RUM tracking for error sessions
      await RumSessionTracker.instance.startErrorTracking(
        errorType: errorType,
        errorMessage: errorMessage,
        userId: userId,
        additionalData: additionalData,
      );

      _isRecording = true;
      _hasErrorOccurred = true;

      LoggerService.info(
        'Session replay iniciado devido a erro',
        metadata: LoggerMetadata(
          resource: 'SessionReplayService',
          userId: userId,
          request: {
            'error_type': errorType,
            'error_message': errorMessage,
          },
          additionalData: {
            'action': 'start_recording',
          },
          response: {
            'recording_duration_minutes': _recordingDuration.inMinutes,
          },
        ),
      );

      // Log the error that triggered recording
      LoggerService.error(
        'Erro que iniciou session replay',
        metadata: LoggerMetadata(
          resource: 'SessionReplayService',
          userId: userId,
          additionalData: {
            'action': 'error_triggered_recording',
          },
          request: {
            'error_type': errorType,
            'error_message': errorMessage,
          },
          response: {
            'additional_data': additionalData,
          },
        ),
      );

      // Set up automatic stop after duration
      _recordingTimer?.cancel();
      _recordingTimer = Timer(_recordingDuration, () {
        stopRecording(userId: userId, reason: 'timeout');
      });

      // Set up error cooldown
      Timer(_errorCooldown, () {
        _hasErrorOccurred = false;
      });
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao iniciar session replay',
        error: e,
        metadata: LoggerMetadata(
          resource: 'SessionReplayService',
          userId: userId,
          additionalData: {'action': 'start_recording'},
          response: {'error': e.toString()},
        ),
      );
    }
  }

  Future<void> stopRecording({
    String? userId,
    String reason = 'manual',
  }) async {
    if (!_isRecording) {
      LoggerService.debug(
        'Session replay não está gravando, ignorando solicitação de parada',
        metadata: LoggerMetadata(
          resource: 'SessionReplayService',
          userId: userId,
          additionalData: {'action': 'stop_recording'},
        ),
      );
      return;
    }

    try {
      // Stop enhanced RUM tracking
      await RumSessionTracker.instance.stopErrorTracking(
        userId: userId,
        reason: reason,
      );

      _isRecording = false;
      _recordingTimer?.cancel();
      _recordingTimer = null;

      LoggerService.info(
        'Session replay parado',
        metadata: LoggerMetadata(
          resource: 'SessionReplayService',
          userId: userId,
          additionalData: {'action': 'stop_recording'},
          response: {
            'reason': reason,
          },
        ),
      );
    } on Exception catch (e) {
      LoggerService.error(
        'Erro ao parar session replay',
        error: e,
        metadata: LoggerMetadata(
          resource: 'SessionReplayService',
          userId: userId,
          additionalData: {'action': 'stop_recording'},
          response: {'error': e.toString()},
        ),
      );
    }
  }

  Future<void> handleError({
    required String errorType,
    required String errorMessage,
    required Object error,
    String? userId,
    String? screen,
    Map<String, dynamic>? request,
    Map<String, dynamic>? additionalData,
  }) async {
    // Delegate to RUM session tracker
    await RumSessionTracker.instance.handleError(
      errorType: errorType,
      errorMessage: errorMessage,
      error: error,
      userId: userId,
      screen: screen,
      request: request,
      additionalData: additionalData,
    );
  }

  bool _shouldRecordForError(String errorType, String errorMessage) {
    // Critical error types that should trigger recording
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

    // Critical error messages that should trigger recording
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

    // If we already had an error recently, be more aggressive about recording
    if (_hasErrorOccurred) {
      return true;
    }

    return false;
  }

  Future<void> forceStartRecording({
    String? userId,
    String reason = 'manual_trigger',
  }) async {
    LoggerService.info(
      'Iniciando session replay manualmente',
      metadata: LoggerMetadata(
        resource: 'SessionReplayService',
        userId: userId,
        additionalData: {'action': 'force_start_recording'},
        response: {'reason': reason},
      ),
    );

    await startRecording(
      errorType: 'manual_trigger',
      errorMessage: reason,
      userId: userId,
    );
  }

  void startDatadogRecording() {
    LoggerService.info(
      'Iniciando gravação de sessão (usando RUM aprimorado)',
      metadata: const LoggerMetadata(
        resource: 'SessionReplayService',
        additionalData: {'action': 'start_datadog_recording'},
      ),
    );

    // Start enhanced RUM tracking as a workaround
    RumSessionTracker.instance.startErrorTracking(
      errorType: 'manual_recording_start',
      errorMessage: 'Manual recording started',
      userId: null,
    );
  }

  void stopDatadogRecording() {
    LoggerService.info(
      'Parando gravação de sessão (usando RUM aprimorado)',
      metadata: const LoggerMetadata(
        resource: 'SessionReplayService',
        additionalData: {'action': 'stop_datadog_recording'},
      ),
    );

    // Stop enhanced RUM tracking
    RumSessionTracker.instance.stopErrorTracking();
  }

  Map<String, dynamic> getStatus() {
    return {
      'is_recording': _isRecording,
      'has_error_occurred': _hasErrorOccurred,
      'recording_duration_minutes': _recordingDuration.inMinutes,
      'error_cooldown_minutes': _errorCooldown.inMinutes,
    };
  }

  void dispose() {
    _recordingTimer?.cancel();
    _recordingTimer = null;
    _isRecording = false;
    _hasErrorOccurred = false;
  }
}
