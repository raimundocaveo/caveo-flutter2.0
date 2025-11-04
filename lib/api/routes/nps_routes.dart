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
  /// PUT /nps/viewed/{surveyId}
  ///
  /// Atualiza o campo hasViewed para true
  static String markSurveyAsViewed(int surveyId) {
    return '/nps/viewed/$surveyId';
  }

  /// Marca a pesquisa como respondida
  ///
  /// PUT /nps/answered/{surveyId}
  ///
  /// Atualiza o campo hasAnswered para true
  static String markSurveyAsAnswered(int surveyId) {
    return '/nps/answered/$surveyId';
  }
}
