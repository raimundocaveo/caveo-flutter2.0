import 'package:result_dart/result_dart.dart';

import '../data/models/get_opening_cities_response.dart';
import '../data/models/get_opening_step_answers_response.dart';
import '../data/models/get_opening_steps_response.dart';

abstract interface class OnboardingService {
  AsyncResult<GetOpeningStepsResponse> getCurrentOpeningStep();
  AsyncResult<GetOpeningStepAnswersResponse> getOpeningStepAnswers();
  AsyncResult<GetOpeningCitiesResponse> getOpeningCities();
}
