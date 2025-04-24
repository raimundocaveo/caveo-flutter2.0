import 'package:result_dart/result_dart.dart';

import '../data/models/get_opening_steps_response.dart';

abstract interface class OnboardingService {
  AsyncResult<GetOpeningStepsResponse> getCurrentOpeningStep();
}
