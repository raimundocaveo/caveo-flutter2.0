import 'package:result_dart/result_dart.dart';

import '../../../../../shared/localization/localization_service.dart';
import '../models/get_opening_cities_response.dart';
import '../models/get_opening_step_answers_response.dart';
import '../models/get_opening_steps_response.dart';

abstract interface class OnboardingRepository {
  AsyncResult<GetOpeningStepsResponse> getCurrentOpeningStep();
  AsyncResult<GetOpeningStepAnswersResponse> getOpeningStepAnswers();
  AsyncResult<List<LocalizationServiceCitiesOutput>> getSupportedCities();
  AsyncResult<GetOpeningCitiesResponse> getOpeningCities();
}
