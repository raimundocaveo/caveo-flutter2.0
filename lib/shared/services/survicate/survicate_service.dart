import 'package:survicate_sdk/survicate_sdk.dart';
import 'package:survicate_sdk/user_trait.dart';

import '../../../core/domain/entities/logger_metadata.dart';
import '../logger/logger_service.dart';

/// Serviço wrapper para o Survicate SDK
///
/// Este serviço encapsula todas as funcionalidades do Survicate SDK,
/// fornecendo uma interface simplificada e segura para coletar feedback
/// dos usuários do app Caveo.
///
/// ## Inicialização
///
/// ```dart
/// // No main.dart ou no primeiro widget da aplicação
/// SurvicateService.initialize();
/// ```
///
/// ## Uso básico
///
/// ```dart
/// // Disparar um evento
/// SurvicateService.invokeEvent('button_clicked');
///
/// // Disparar evento com propriedades
/// SurvicateService.invokeEventWithProperties(
///   'purchase_completed',
///   {'product': 'Premium Plan', 'price': '99.90'}
/// );
///
/// // Definir traits do usuário
/// SurvicateService.setUserTrait(UserTrait.string('email', 'user@example.com'));
///
/// // Rastrear navegação de tela
/// SurvicateService.enterScreen('HomeScreen');
/// SurvicateService.leaveScreen('HomeScreen');
/// ```
class SurvicateService {
  SurvicateService._();

  /// Listener global para eventos do Survicate
  static SurvicateEventListener? _eventListener;

  /// Flag para controlar se o SDK foi inicializado
  static bool _isInitialized = false;

  /// Inicializa o Survicate SDK
  ///
  /// Este método deve ser chamado apenas uma vez, preferencialmente
  /// no início da aplicação (main.dart ou no primeiro widget).
  static void initialize() {
    if (_isInitialized) {
      return;
    }

    _executeSafely(
      operation: () => SurvicateSdk.initializeSdk(),
      onSuccess: () => _isInitialized = true,
      operationName: 'initialize',
    );
  }

  /// Define a workspace key do Survicate programaticamente
  static void setWorkspaceKey(String workspaceKey) {
    if (workspaceKey.isEmpty) return;

    _executeSafely(
      operation: () => SurvicateSdk.setWorkspaceKey(workspaceKey),
      operationName: 'setWorkspaceKey',
    );
  }

  /// Notifica o Survicate que o usuário entrou em uma tela
  static void enterScreen(String screenName) {
    if (screenName.isEmpty) return;

    // 🔍 LOG: Registrar tela atual
    LoggerService.info(
      '📱 [SURVICATE] Registrando tela: $screenName',
      metadata: LoggerMetadata(
        resource: 'SurvicateService',
        additionalData: {'action': 'enter_screen', 'screenName': screenName},
      ),
    );

    _executeSafely(
      operation: () => SurvicateSdk.enterScreen(screenName),
      operationName: 'enterScreen',
    );
  }

  /// Notifica o Survicate que o usuário saiu de uma tela
  static void leaveScreen(String screenName) {
    if (screenName.isEmpty) return;

    _executeSafely(
      operation: () => SurvicateSdk.leaveScreen(screenName),
      operationName: 'leaveScreen',
    );
  }

  /// Dispara um evento personalizado
  static void invokeEvent(String eventName) {
    if (eventName.isEmpty) return;

    _executeSafely(
      operation: () => SurvicateSdk.invokeEvent(eventName),
      operationName: 'invokeEvent',
    );
  }

  /// Dispara um evento personalizado com propriedades adicionais
  static void invokeEventWithProperties(
    String eventName,
    Map<String, String> properties,
  ) {
    if (eventName.isEmpty) return;

    _executeSafely(
      operation: () =>
          SurvicateSdk.invokeEvent(eventName, eventProperties: properties),
      operationName: 'invokeEventWithProperties',
    );
  }

  /// Define uma característica (trait) do usuário
  ///
  /// Exemplo:
  /// ```dart
  /// SurvicateService.setUserTrait(UserTrait.string('email', 'user@example.com'));
  /// SurvicateService.setUserTrait(UserTrait.string('name', 'João Silva'));
  /// SurvicateService.setUserTrait(UserTrait.bool('isPremium', true));
  /// ```
  static void setUserTrait(UserTrait trait) {
    _executeSafely(
      operation: () => SurvicateSdk.setUserTrait(trait),
      operationName: 'setUserTrait',
    );
  }

  /// Define múltiplas características (traits) do usuário de uma vez
  ///
  /// Exemplo:
  /// ```dart
  /// SurvicateService.setUserTraits([
  ///   UserTrait.string('email', 'user@example.com'),
  ///   UserTrait.string('name', 'João Silva'),
  ///   UserTrait.num('age', 25),
  ///   UserTrait.bool('isPremium', true),
  /// ]);
  /// ```
  static void setUserTraits(List<UserTrait> traits) {
    if (traits.isEmpty) return;

    _executeSafely(
      operation: () => SurvicateSdk.setUserTraits(traits),
      operationName: 'setUserTraits',
    );
  }

  /// Define o locale do usuário
  ///
  /// Exemplo:
  /// ```dart
  /// SurvicateService.setLocale('pt-BR');
  /// SurvicateService.setLocale('en-US');
  /// ```
  static void setLocale(String locale) {
    if (locale.isEmpty) return;

    _executeSafely(
      operation: () => SurvicateSdk.setLocale(locale),
      operationName: 'setLocale',
    );
  }

  /// Reseta o SDK, removendo todas as informações do usuário
  ///
  /// Exemplo:
  /// ```dart
  /// void logout() {
  ///   SurvicateService.reset();
  ///   // ... resto do código de logout
  /// }
  /// ```
  static void reset() {
    _executeSafely(
      operation: () => SurvicateSdk.reset(),
      onSuccess: () => _isInitialized = false,
      operationName: 'reset',
    );
  }

  /// Adiciona event listeners para eventos do Survicate
  ///
  /// Retorna o listener criado, que deve ser guardado para posterior remoção.
  ///
  /// Exemplo:
  /// ```dart
  /// late SurvicateEventListener _survicateListener;
  ///
  /// @override
  /// void initState() {
  ///   super.initState();
  ///   _survicateListener = SurvicateService.addEventListeners(
  ///     onSurveyDisplayed: (event) {
  ///       debugPrint('Survey exibida: ${event.surveyId}');
  ///     },
  ///     onSurveyCompleted: (event) {
  ///       debugPrint('Survey completada: ${event.surveyId}');
  ///     },
  ///   );
  /// }
  ///
  /// @override
  /// void dispose() {
  ///   SurvicateService.removeEventListener(_survicateListener);
  ///   super.dispose();
  /// }
  /// ```
  static SurvicateEventListener addEventListeners({
    void Function(SurveyDisplayedEvent)? onSurveyDisplayed,
    void Function(QuestionAnsweredEvent)? onQuestionAnswered,
    void Function(SurveyClosedEvent)? onSurveyClosed,
    void Function(SurveyCompletedEvent)? onSurveyCompleted,
  }) {
    final listener = SurvicateEventListener(
      onSurveyDisplayed: onSurveyDisplayed,
      onQuestionAnswered: onQuestionAnswered,
      onSurveyClosed: onSurveyClosed,
      onSurveyCompleted: onSurveyCompleted,
    );

    SurvicateSdk.addSurvicateEventListener(listener);
    _eventListener = listener;

    return listener;
  }

  /// Remove um event listener específico
  static void removeEventListener(SurvicateEventListener listener) {
    _executeSafely(
      operation: () {
        SurvicateSdk.removeSurvicateEventListener(listener);
        if (_eventListener == listener) {
          _eventListener = null;
        }
      },
      operationName: 'removeEventListener',
    );
  }

  /// Remove o event listener global (se existir)
  static void removeDefaultEventListener() {
    if (_eventListener != null) {
      _executeSafely(
        operation: () {
          SurvicateSdk.removeSurvicateEventListener(_eventListener!);
          _eventListener = null;
        },
        operationName: 'removeDefaultEventListener',
      );
    }
  }

  /// Retorna se o SDK foi inicializado
  static bool get isInitialized => _isInitialized;

  /// Executa uma operação de forma segura, capturando exceções
  ///
  /// Aplica o princípio DRY (Don't Repeat Yourself) centralizando
  /// o tratamento de erros em um único lugar.
  ///
  /// [operation] - Função a ser executada
  /// [onSuccess] - Callback opcional para executar em caso de sucesso
  /// [operationName] - Nome da operação para logs
  static void _executeSafely({
    required void Function() operation,
    void Function()? onSuccess,
    required String operationName,
  }) {
    try {
      operation();
      onSuccess?.call();
    } on Exception catch (error) {
      // Loga erro específico usando LoggerService
      LoggerService.error(
        'Erro no Survicate [$operationName]: $error',
        error: error,
      );

      // Em produção, pode enviar para analytics
      // AnalyticsService.logError('survicate_error', error: error);
    } on Error catch (error) {
      // Captura erros não tratados (Error)
      LoggerService.error(
        'Erro crítico no Survicate [$operationName]: $error',
        error: error,
      );
    }
  }
}
