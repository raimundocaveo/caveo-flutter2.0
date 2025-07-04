import 'package:provider/single_child_widget.dart';

import 'personal_providers.dart';

class DigitalCertificateProviders {
  List<SingleChildWidget> execute() {
    return [
      ...PersonalProviders().execute(),
    ];
  }
}
