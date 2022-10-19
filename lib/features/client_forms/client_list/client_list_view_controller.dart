import 'package:flutter/widgets.dart';

import 'client_list_view.dart';

abstract class ClientListProtocol extends ClientListViewModelProtocol {}

class ClientListViewController<ViewModel extends ClientListProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/client_list';

  const ClientListViewController({super.key, required this.viewModel});

  @override
  State<ClientListViewController> createState() => _ClientListViewControllerState();
}

class _ClientListViewControllerState extends State<ClientListViewController> {
  @override
  Widget build(BuildContext context) {
    return const ClientListView();
  }
}
