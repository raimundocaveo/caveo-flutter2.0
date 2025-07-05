import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/repositories/digital_certificate_repository.dart';
import '../personal/domain/models/digital_certificate_personal_model.dart';
import '../personal/view_models/personal_viewmodel.dart';
import '../services/digital_certificate_service.dart';

class PersonalProviders {
  List<SingleChildWidget> execute() {
    final model = DigitalCertificatePersonalModel(
      scheduleType: DigitalCertificateScheduleType.onlineQueue,
    );

    return [
      ChangeNotifierProvider<PersonalViewModel>(
        create: (context) => PersonalViewModel(
          personalModel: model,
          digitalCertificateService: context.read<DigitalCertificateService>(),
          digitalCertificateRepository: context.read<DigitalCertificateRepository>(),
        ),
      ),
    ];
  }
}
