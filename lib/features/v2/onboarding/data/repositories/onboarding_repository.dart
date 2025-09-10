import 'package:result_dart/result_dart.dart';

import '../../../../../shared/localization/localization_service.dart';
import '../models/get_opening_cities_response.dart';
import '../models/get_opening_step_answers_response.dart';
import '../models/get_opening_steps_response.dart';
import '../models/save_answers_request.dart';

abstract interface class OnboardingRepository {
  AsyncResult<GetOpeningStepsResponse> getCurrentOpeningStep();
  AsyncResult<GetOpeningStepAnswersResponse> getOpeningStepAnswers();
  AsyncResult<List<LocalizationServiceCitiesOutput>> getSupportedCities({
    String? name,
  });
  AsyncResult<GetOpeningCitiesResponse> getOpeningCities({
    String? uf,
    String? name,
  });
  AsyncResult<OpeningCity> getCity({required String name, required String uf});
  AsyncResult<Unit> saveOpeningStepAnswers(SaveAnswersRequest input);
}
