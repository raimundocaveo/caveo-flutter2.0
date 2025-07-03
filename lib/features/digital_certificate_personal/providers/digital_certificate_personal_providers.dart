import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../domain/models/digital_certificate_personal_model.dart';
import '../view_models/digital_certificate_personal_options_viewmodel.dart';
import '../view_models/digital_certificate_personal_viewmodel.dart';

class DigitalCertificatePersonalProviders {
  List<SingleChildWidget> execute() {
    final model = DigitalCertificatePersonalModel(
      scheduleType: DigitalCertificateScheduleType.onlineQueue,
    );

    return [
      ChangeNotifierProvider<DigitalCertificatePersonalViewModel>(
        create: (context) => DigitalCertificatePersonalViewModel(
          digitalCertificatePersonalModel: model,
        ),
      ),
      ChangeNotifierProvider<DigitalCertificatePersonalOptionsViewModel>(
        create: (context) => DigitalCertificatePersonalOptionsViewModel(
          digitalCertificatePersonalModel: model,
        ),
      ),
    ];
  }
}
