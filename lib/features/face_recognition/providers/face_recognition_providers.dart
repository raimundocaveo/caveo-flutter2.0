import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../shared/localization/localization_service.dart';
import '../../../shared/services/v2/async_http_client.dart';
import '../../v2/onboarding/data/repositories/onboarding_repository.dart';
import '../../v2/onboarding/data/repositories/onboarding_repository_impl.dart';
import '../../v2/onboarding/services/onboarding_service.dart';
import '../services/face_recognition_qitech_service.dart';
import '../services/face_recognition_service.dart';
import '../view_model/face_recognition_view_model.dart';

class FaceRecognitionProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<FaceRecognitionService>(
        create: (context) => FaceRecognitionQiTechService(),
      ),
      Provider<OnboardingRepository>(
        create: (context) => OnboardingRepositoryImpl(
          onboardingService: context.read<OnboardingService>(),
          localizationService: context.read<LocalizationService>(),
        ),
      ),
      Provider<FaceRecognitionViewModel>(
        create: (context) => FaceRecognitionViewModel(
          faceRecognitionService: context.read<FaceRecognitionService>(),
          apiProdClient: context.read<AsyncHttpClient>(),
          onboardingRepository: context.read<OnboardingRepository>(),
        ),
      ),
    ];
  }
}
