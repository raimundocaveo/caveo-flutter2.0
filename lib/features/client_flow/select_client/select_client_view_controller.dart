import 'package:flutter/material.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../shared/screens/clientes/cliente_detail.dart';
import '../../../shared/screens/forms/cliente/cliente_form.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import 'select_client_view.dart';

abstract class SelectClientProtocol extends SelectClientViewModelProtocol {
  void getAllClients();
  void updateTabIndex(int index);
  void Function(bool)? onTapAddClient;
  void Function(Cliente client)? onTapClient;
  void Function(Cliente client)? onClienteSelected;
  void Function(Cliente client)? onPop;

  void Function(String error)? onFailureGetAllClients;
}

class SelectClientViewController<ViewModel extends SelectClientProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  final Function(Cliente)? onSelected;
  static const String route = '/select_client';

  const SelectClientViewController({super.key, required this.viewModel, this.onSelected});

  @override
  State<SelectClientViewController> createState() => _SelectClientViewControllerState();
}

class _SelectClientViewControllerState extends State<SelectClientViewController> with SingleTickerProviderStateMixin {
  final l10n = Localize.instance.l10n;
  late TabController _controller;

  @override
  Widget build(BuildContext context) {
    return SelectClientView(
      viewModel: widget.viewModel,
      tabController: _controller,
    );
  }

  @override
  void initState() {
    _bind();
    _tabController();
    widget.viewModel.getAllClients();
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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

    widget.viewModel.onClienteSelected = (client) {
      widget.onSelected!(client);
    };

    widget.viewModel.onPop = (client) {
      Navigator.pop(context, client);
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
