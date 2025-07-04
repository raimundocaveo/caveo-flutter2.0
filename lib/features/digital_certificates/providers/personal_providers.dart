import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../personal/domain/models/digital_certificate_personal_model.dart';
import '../personal/view_models/personal_options_viewmodel.dart';
import '../personal/view_models/personal_viewmodel.dart';

class PersonalProviders {
  List<SingleChildWidget> execute() {
    final model = DigitalCertificatePersonalModel(
      scheduleType: DigitalCertificateScheduleType.onlineQueue,
    );

    return [
      ChangeNotifierProvider<PersonalViewModel>(
        create: (context) => PersonalViewModel(
          digitalCertificatePersonalModel: model,
        ),
      ),
      ChangeNotifierProvider<PersonalOptionsViewModel>(
        create: (context) => PersonalOptionsViewModel(
          digitalCertificatePersonalModel: model,
        ),
      ),
    ];
  }
}
