import 'package:flutter/widgets.dart';

import 'client_list/client_list_view_controller.dart';
import 'client_list/client_list_view_model.dart';

export './client_list/client_list_view_controller.dart';

class ClientFormsFactory {
  static StatefulWidget clientList() {
    final viewModel = ClientListViewModel();

    return ClientListViewController(viewModel: viewModel);
  }
}
