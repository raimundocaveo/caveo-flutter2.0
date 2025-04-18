import 'package:provider/single_child_widget.dart';
import '../persona_identification/providers/personal_identification_providers.dart';

class NaturalPersonProviders {
  List<SingleChildWidget> execute() {
    return [...PersoanlIdentificationProviders().execute()];
  }
}
