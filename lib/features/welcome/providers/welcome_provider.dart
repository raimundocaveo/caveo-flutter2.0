import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../viewmodel/welcome_viewmodel.dart';

class WelcomeProviders {
  List<SingleChildWidget> execute() {
    return [
      ChangeNotifierProvider<WelcomeViewModel>(
        create: (context) => WelcomeViewModel(),
      ),
    ];
  }
}
