import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../shared/services/v2/async_http_client.dart';
import '../data/repositories/digital_certificate_repository.dart';
import '../data/repositories/digital_certificate_repository_impl.dart';
import '../services/digital_certificate_service.dart';
import '../services/digital_certificate_service_impl.dart';
import 'personal_providers.dart';

class DigitalCertificateProviders {
  List<SingleChildWidget> execute() {
    return [
      Provider<AsyncHttpClient>(
        create: (context) => AsyncHttpClient(),
      ),
      Provider<DigitalCertificateService>(
        create: (context) => DigitalCertificateServiceImpl(
          httpClient: context.read<AsyncHttpClient>(),
        ),
      ),
      Provider<DigitalCertificateRepository>(
        create: (context) => DigitalCertificateRepositoryImpl(
          digitalCertificateService: context.read<DigitalCertificateService>(),
        ),
      ),
      ...PersonalProviders().execute(),
    ];
  }
}
