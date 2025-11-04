/// Definição das rotas da API relacionadas a pesquisas NPS
class NpsRoutes {
  /// Busca a pesquisa NPS atual do usuário
  ///
  /// GET /nps/current/{userId}
  ///
  /// Retorna:
  /// - NpsSurveyModel com dados quando há pesquisa pendente
  /// - NpsSurveyModel vazio (campos null) quando não há pesquisa
  static String getCurrentNpsSurvey(int userId) {
    return '/nps/current/$userId';
  }

  /// Marca a pesquisa como visualizada
  ///
  /// PATCH /nps/{surveyId}
  ///
  /// Body: { "hasViewed": true }
  /// Atualiza apenas o campo hasViewed para true
  static String markSurveyAsViewed(int surveyId) {
    return '/nps/$surveyId';
  }

  /// Marca a pesquisa como respondida
  ///
  /// PATCH /nps/{surveyId}
  ///
  /// Body: { "hasAnswered": true }
  /// Atualiza apenas o campo hasAnswered para true
  static String markSurveyAsAnswered(int surveyId) {
    return '/nps/$surveyId';
  }
}
