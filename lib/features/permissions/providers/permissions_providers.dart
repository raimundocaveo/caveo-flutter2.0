
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../viewmodels/permissions_viewmodel.dart';

class PermissionsProviders {
  List<SingleChildWidget> execute() {
    return [
      ChangeNotifierProvider<PermissionsViewModel>(
        create: (context) => PermissionsViewModel(),
      ),
    ];
  }
}
