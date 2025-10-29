import 'package:result_dart/result_dart.dart';

import '../models/nps_survicate_model.dart';

/// Interface abstrata para repositório de pesquisas NPS
///
/// Segue o princípio de Inversão de Dependências (SOLID)
/// permitindo fácil substituição e testes com mocks
///
/// Usa Result pattern para tratamento de erros funcional
abstract class NpsSurveyRepository {
  /// Busca a pesquisa NPS atual do usuário
  ///
  /// Retorna:
  /// - Success(NpsSurveyModel) quando há pesquisa pendente
  /// - Success(NpsSurveyModel.empty()) quando não há pesquisa
  /// - Failure(Exception) em caso de erro
  AsyncResult<NpsSurvicateModel> getCurrentSurvey(int userId);

  /// Marca a pesquisa como visualizada
  ///
  /// Atualiza o campo hasViewed para true no backend
  ///
  /// Returns:
  /// - Success(Unit) se atualizado com sucesso
  /// - Failure(Exception) em caso de erro
  AsyncResult<Unit> markAsViewed(int surveyId);

  /// Marca a pesquisa como respondida
  ///
  /// Atualiza o campo hasAnswered para true no backend
  ///
  /// Returns:
  /// - Success(Unit) se atualizado com sucesso
  /// - Failure(Exception) em caso de erro
  AsyncResult<Unit> markAsAnswered(int surveyId);
}
