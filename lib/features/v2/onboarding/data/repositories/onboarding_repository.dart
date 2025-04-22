import 'package:result_dart/result_dart.dart';

import '../models/get_opening_steps_response.dart';

abstract interface class OnboardingRepository {
  AsyncResult<GetOpeningStepsResponse> getCurrentOpeningStep();
}
