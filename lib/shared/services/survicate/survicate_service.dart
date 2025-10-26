import 'package:survicate_sdk/survicate_sdk.dart';
import 'package:survicate_sdk/user_trait.dart';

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

    try {
      SurvicateSdk.initializeSdk();
      _isInitialized = true;
    } catch (_) {
      // Ignora erros silenciosamente
    }
  }

  /// Define a workspace key do Survicate programaticamente
  static void setWorkspaceKey(String workspaceKey) {
    if (workspaceKey.isEmpty) return;

    try {
      SurvicateSdk.setWorkspaceKey(workspaceKey);
    } catch (_) {
      // Ignora erros silenciosamente
    }
  }

  /// Notifica o Survicate que o usuário entrou em uma tela
  static void enterScreen(String screenName) {
    if (screenName.isEmpty) return;

    try {
      SurvicateSdk.enterScreen(screenName);
    } catch (_) {
      // Ignora erros silenciosamente
    }
  }

  /// Notifica o Survicate que o usuário saiu de uma tela
  static void leaveScreen(String screenName) {
    if (screenName.isEmpty) return;

    try {
      SurvicateSdk.leaveScreen(screenName);
    } catch (_) {
      // Ignora erros silenciosamente
    }
  }

  /// Dispara um evento personalizado
  static void invokeEvent(String eventName) {
    if (eventName.isEmpty) return;

    try {
      SurvicateSdk.invokeEvent(eventName);
    } catch (_) {
      // Ignora erros silenciosamente
    }
  }

  /// Dispara um evento personalizado com propriedades adicionais
  static void invokeEventWithProperties(
    String eventName,
    Map<String, String> properties,
  ) {
    if (eventName.isEmpty) return;

    try {
      SurvicateSdk.invokeEvent(eventName, eventProperties: properties);
    } catch (_) {
      // Ignora erros silenciosamente
    }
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
    try {
      SurvicateSdk.setUserTrait(trait);
    } catch (_) {
      // Ignora erros silenciosamente
    }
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

    try {
      SurvicateSdk.setUserTraits(traits);
    } catch (_) {
      // Ignora erros silenciosamente
    }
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

    try {
      SurvicateSdk.setLocale(locale);
    } catch (_) {
      // Ignora erros silenciosamente
    }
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
    try {
      SurvicateSdk.reset();
      _isInitialized = false;
    } catch (_) {
      // Ignora erros silenciosamente
    }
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
  ///       print('Survey exibida: ${event.surveyId}');
  ///     },
  ///     onSurveyCompleted: (event) {
  ///       print('Survey completada: ${event.surveyId}');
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
    Function(SurveyDisplayedEvent)? onSurveyDisplayed,
    Function(QuestionAnsweredEvent)? onQuestionAnswered,
    Function(SurveyClosedEvent)? onSurveyClosed,
    Function(SurveyCompletedEvent)? onSurveyCompleted,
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
    try {
      SurvicateSdk.removeSurvicateEventListener(listener);

      if (_eventListener == listener) {
        _eventListener = null;
      }
    } catch (_) {
      // Ignora erros silenciosamente
    }
  }

  /// Remove o event listener global (se existir)
  static void removeDefaultEventListener() {
    if (_eventListener != null) {
      try {
        SurvicateSdk.removeSurvicateEventListener(_eventListener!);
        _eventListener = null;
      } catch (_) {
        // Ignora erros silenciosamente
      }
    }
  }

  /// Retorna se o SDK foi inicializado
  static bool get isInitialized => _isInitialized;
}
