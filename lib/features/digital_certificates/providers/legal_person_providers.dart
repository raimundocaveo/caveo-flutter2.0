import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/models/digital_certificate_model.dart';
import '../data/repositories/digital_certificate_repository.dart';
import '../legal_person/view_models/legal_person_viewmodel.dart';
import '../services/digital_certificate_service.dart';

class LegalPersonProviders {
  List<SingleChildWidget> execute() {
    final model = DigitalCertificateModel(
      scheduleType: DigitalCertificateScheduleType.onlineQueue,
    );

    return [
      ChangeNotifierProvider<LegalPersonViewModel>(
        create: (context) => LegalPersonViewModel(
          digitalCertificateModel: model,
          digitalCertificateService: context.read<DigitalCertificateService>(),
          digitalCertificateRepository:
              context.read<DigitalCertificateRepository>(),
        ),
      ),
    ];
  }
}
