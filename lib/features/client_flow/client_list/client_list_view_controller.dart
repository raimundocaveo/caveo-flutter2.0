import 'package:flutter/material.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../shared/screens/clientes/cliente_detail.dart';
import '../../../shared/screens/forms/cliente/cliente_form.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import 'client_list_view.dart';

abstract class ClientListProtocol extends ClientListViewModelProtocol {
  void getAllClients();
  void updateTabIndex(int index);
  void Function(bool)? onTapAddClient;
  void Function(Cliente client)? onTapClient;
  void Function(String error)? onFailureGetAllClients;
}

class ClientListViewController<ViewModel extends ClientListProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/client_list';

  const ClientListViewController({super.key, required this.viewModel});

  @override
  State<ClientListViewController> createState() => _ClientListViewControllerState();
}

class _ClientListViewControllerState extends State<ClientListViewController> with SingleTickerProviderStateMixin {
  final l10n = Localize.instance.l10n;
  late TabController _controller;

  @override
  void initState() {
    _bind();
    _tabController();
    widget.viewModel.getAllClients();
    EventTrigger.triggerEvent(event: Event.visualizou_clientes);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClientListView(
      viewModel: widget.viewModel,
      tabController: _controller,
    );
  }

  void _tabController() {
    _controller = TabController(
      vsync: this,
      length: widget.viewModel.personTypes.length,
    );
    _controller.addListener(_didChangeTabIndex);
  }

  void _didChangeTabIndex() {
    widget.viewModel.updateTabIndex(_controller.index);
  }

  void _bind() {
    widget.viewModel.onTapClient = (client) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ClienteDetail(cliente: client),
        ),
      );
    };

    widget.viewModel.onFailureGetAllClients = (error) {
      if (mounted) {
        showDefaultDialog(
          content: error,
          headTitle: l10n.tryAgainLater,
        );
      }
    };

    widget.viewModel.onTapAddClient = (isLegalPerson) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => ClienteForm(isJuridicalPerson: isLegalPerson)));
    };
  }
}
