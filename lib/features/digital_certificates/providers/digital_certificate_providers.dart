import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../shared/services/v2/async_http_client.dart';
import '../../geolocation/services/geolocation_service.dart';
import '../../geolocation/services/geolocation_service_impl.dart';
import '../data/repositories/digital_certificate_repository.dart';
import '../data/repositories/digital_certificate_repository_impl.dart';
import '../services/digital_certificate_service.dart';
import '../services/digital_certificate_service_impl_fake.dart';
import 'legal_person_providers.dart';
import 'personal_providers.dart';

class DigitalCertificateProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<AsyncHttpClient>(
        create: (context) => AsyncHttpClient(),
      ),
      Provider<DigitalCertificateService>(
        create: (context) => DigitalCertificateServiceImplFake(),
      ),
      Provider<GeolocationService>(
        create: (context) => GeolocationServiceImpl(),
      ),
      Provider<DigitalCertificateRepository>(
        create: (context) => DigitalCertificateRepositoryImpl(
          digitalCertificateService: context.read<DigitalCertificateService>(),
          geolocationService: context.read<GeolocationService>()
        ),
      ),
      ...PersonalProviders().execute(),
      ...LegalPersonProviders().execute(),
    ];
  }
}
