import '../../../core/domain/entities/logger_metadata.dart';
import '../../models/nps_survicate_model.dart';
import '../../repositories/nps_survicate_repository.dart';
import '../logger/logger_service.dart';
import 'survicate_service.dart';

/// Service de alto nível para gerenciar pesquisas NPS + Survicate
///
/// USO SIMPLES:
/// ```dart
/// // 1. Verificar e exibir pesquisa automaticamente
/// await NpsSurveyService.instance.checkAndShowSurvey();
///
/// // 2. Verificar se deve exibir sem mostrar
/// final shouldShow = await NpsSurveyService.instance.shouldShowSurvey();
///
/// // 3. Marcar como visualizada
/// await NpsSurveyService.instance.markAsViewed();
/// ```
class NpsSurvicateService {
  final NpsSurveyRepository _repository;

  NpsSurvicateModel? _currentSurvey;
  int? _currentUserId;

  NpsSurvicateService({required NpsSurveyRepository repository})
    : _repository = repository;

  // Singleton para acesso global
  static NpsSurvicateService? _instance;

  static NpsSurvicateService get instance {
    if (_instance == null) {
      throw StateError(
        'NpsSurveyService não foi inicializado. '
        'Chame NpsSurveyService.initialize() primeiro.',
      );
    }
    return _instance!;
  }

  /// Inicializa o service (chamar no main ou app startup)
  static void initialize(NpsSurveyRepository repository) {
    _instance = NpsSurvicateService(repository: repository);
    LoggerService.info(
      'NpsSurveyService inicializado',
      metadata: const LoggerMetadata(
        resource: 'NpsSurveyService',
        additionalData: {'action': 'initialize'},
      ),
    );
  }

  /// Verifica se existe uma pesquisa pendente para o usuário
  ///
  /// Retorna true se:
  /// - A API retornou uma pesquisa válida
  /// - A pesquisa ainda não foi respondida
  /// - A pesquisa ainda não foi visualizada
  ///
  /// Usa Result pattern - retorna false em caso de erro
  Future<bool> shouldShowSurvey({int? userId}) async {
    final uid = userId ?? _currentUserId;

    if (uid == null) {
      LoggerService.warn(
        'UserId não fornecido para verificação de pesquisa NPS',
        metadata: const LoggerMetadata(
          resource: 'NpsSurveyService',
          additionalData: {'action': 'should_show_survey'},
        ),
      );
      return false;
    }

    
    final result = await _repository.getCurrentSurvey(uid);

    return result.fold(
      (survey) {
        _currentSurvey = survey;
        _currentUserId = uid;

        final shouldShow = survey.shouldShowSurvey;

        LoggerService.info(
          'Verificação de pesquisa NPS concluída',
          metadata: LoggerMetadata(
            resource: 'NpsSurveyService',
            userId: uid.toString(),
            additionalData: {
              'action': 'should_show_survey',
              'shouldShow': shouldShow,
              'surveyId': survey.id,
              'event': survey.event,
            },
          ),
        );

        return shouldShow;
      },
      (error) {
        LoggerService.info(
          'Nenhuma pesquisa NPS disponível (erro tratado)',
          metadata: LoggerMetadata(
            resource: 'NpsSurveyService',
            userId: uid.toString(),
            additionalData: {
              'action': 'should_show_survey',
              'error': error.toString(),
            },
          ),
        );

        _currentSurvey = NpsSurvicateModel.empty();
        _currentUserId = uid;

        return false;
      },
    );
  }

  /// Verifica e exibe automaticamente a pesquisa Survicate se necessário
  ///
  /// Este é o método principal que os desenvolvedores devem usar!
  ///
  /// Fluxo:
  /// 1. Verifica se há pesquisa pendente na API
  /// 2. Se sim, dispara o evento do Survicate
  /// 3. Marca como visualizada automaticamente
  ///
  /// Usa Result pattern - erros são tratados gracefully
  ///
  /// Exemplo de uso:
  /// ```dart
  /// @override
  /// void initState() {
  ///   super.initState();
  ///   // Exibe pesquisa ao entrar na tela
  ///   NpsSurveyService.instance.checkAndShowSurvey(userId: user.id);
  /// }
  /// ```
  Future<void> checkAndShowSurvey({int? userId}) async {
    // 🔍 LOG: Início da verificação
    LoggerService.info(
      '🔍 [SURVICATE] Iniciando checkAndShowSurvey',
      metadata: LoggerMetadata(
        resource: 'NpsSurveyService',
        userId: (userId ?? _currentUserId)?.toString(),
        additionalData: {
          'action': 'check_and_show_survey_start',
          'userId': userId ?? _currentUserId,
        },
      ),
    );

    final shouldShow = await shouldShowSurvey(userId: userId);

    // 🔍 LOG: Resposta da verificação
    LoggerService.info(
      '📊 [SURVICATE] Resultado do shouldShowSurvey: $shouldShow',
      metadata: LoggerMetadata(
        resource: 'NpsSurveyService',
        userId: (userId ?? _currentUserId)?.toString(),
        additionalData: {
          'action': 'should_show_result',
          'shouldShow': shouldShow,
          'currentSurvey': _currentSurvey?.toJson(),
        },
      ),
    );

    if (!shouldShow) {
      LoggerService.info(
        '❌ [SURVICATE] Nenhuma pesquisa NPS pendente para exibir',
        metadata: LoggerMetadata(
          resource: 'NpsSurveyService',
          userId: (userId ?? _currentUserId)?.toString(),
          additionalData: {'action': 'check_and_show_survey_no_pending'},
        ),
      );
      return;
    }

    if (_currentSurvey == null || _currentSurvey!.event == null) {
      LoggerService.warn(
        '⚠️ [SURVICATE] Pesquisa NPS sem evento configurado',
        metadata: LoggerMetadata(
          resource: 'NpsSurveyService',
          userId: (userId ?? _currentUserId)?.toString(),
          additionalData: {
            'action': 'check_and_show_survey_no_event',
            'surveyId': _currentSurvey?.id,
            'currentSurvey': _currentSurvey?.toJson(),
          },
        ),
      );
      return;
    }

    // 🔍 LOG: Evento que será disparado
    LoggerService.info(
      '🎯 [SURVICATE] Disparando evento do Survicate',
      metadata: LoggerMetadata(
        resource: 'NpsSurveyService',
        userId: (userId ?? _currentUserId)?.toString(),
        additionalData: {
          'action': 'invoke_survicate_event',
          'surveyId': _currentSurvey!.id,
          'event': _currentSurvey!.event,
          'eventType': _currentSurvey!.event.runtimeType.toString(),
        },
      ),
    );

    // Dispara o evento do Survicate
    SurvicateService.invokeEvent(_currentSurvey!.event!);

    LoggerService.info(
      '✅ [SURVICATE] Evento disparado com sucesso: ${_currentSurvey!.event}',
      metadata: LoggerMetadata(
        resource: 'NpsSurveyService',
        userId: (userId ?? _currentUserId)?.toString(),
        additionalData: {
          'action': 'event_invoked',
          'surveyId': _currentSurvey!.id,
          'event': _currentSurvey!.event,
        },
      ),
    );

    // Marca como visualizada automaticamente
    await markAsViewed();
  }

  /// Marca a pesquisa atual como visualizada
  ///
  /// Usa Result pattern - retorna false em caso de erro
  Future<bool> markAsViewed() async {
    if (_currentSurvey?.id == null) {
      LoggerService.warn(
        'Tentativa de marcar pesquisa como visualizada sem ID',
        metadata: const LoggerMetadata(
          resource: 'NpsSurveyService',
          additionalData: {'action': 'mark_as_viewed'},
        ),
      );
      return false;
    }

    // Usa Result pattern - sem try-catch!
    final result = await _repository.markAsViewed(_currentSurvey!.id!);

    return result.fold(
      (_) {
        // Success - atualiza o estado local
        _currentSurvey = _currentSurvey!.copyWith(hasViewed: true);
        return true;
      },
      (error) {
        // Failure
        LoggerService.error(
          'Falha ao marcar pesquisa como visualizada no service',
          error: error,
          metadata: LoggerMetadata(
            resource: 'NpsSurveyService',
            additionalData: {
              'action': 'mark_as_viewed',
              'surveyId': _currentSurvey?.id,
            },
          ),
        );
        return false;
      },
    );
  }

  /// Marca a pesquisa atual como respondida
  ///
  /// Usa Result pattern - retorna false em caso de erro
  Future<bool> markAsAnswered() async {
    if (_currentSurvey?.id == null) {
      LoggerService.warn(
        'Tentativa de marcar pesquisa como respondida sem ID',
        metadata: const LoggerMetadata(
          resource: 'NpsSurveyService',
          additionalData: {'action': 'mark_as_answered'},
        ),
      );
      return false;
    }

    // Usa Result pattern - sem try-catch!
    final result = await _repository.markAsAnswered(_currentSurvey!.id!);

    return result.fold(
      (_) {
        // Success - atualiza o estado local
        _currentSurvey = _currentSurvey!.copyWith(hasAnswered: true);
        return true;
      },
      (error) {
        // Failure
        LoggerService.error(
          'Falha ao marcar pesquisa como respondida no service',
          error: error,
          metadata: LoggerMetadata(
            resource: 'NpsSurveyService',
            additionalData: {
              'action': 'mark_as_answered',
              'surveyId': _currentSurvey?.id,
            },
          ),
        );
        return false;
      },
    );
  }

  /// Retorna a pesquisa atual em cache (se existir)
  NpsSurvicateModel? get currentSurvey => _currentSurvey;

  /// Limpa o cache da pesquisa atual
  void clearCache() {
    _currentSurvey = null;
    _currentUserId = null;
    LoggerService.info(
      'Cache de pesquisa NPS limpo',
      metadata: const LoggerMetadata(
        resource: 'NpsSurveyService',
        additionalData: {'action': 'clear_cache'},
      ),
    );
  }
}
