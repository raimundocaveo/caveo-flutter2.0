import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../view_models/person_resume.viewmodel.dart';

class PersonResumeProviders {
  List<SingleChildWidget> execute() {
    return [
      ChangeNotifierProvider<PersonResumeViewModel>(
        create: (_) => PersonResumeViewModel(),
      ),
    ];
  }
}
