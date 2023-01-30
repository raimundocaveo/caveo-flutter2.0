import 'package:flutter/material.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../shared/screens/forms/cliente/cliente_form.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/event_trigger.dart';
import '../../../support/utils/localize.dart';
import '../client_details/client_details_view_controller.dart';
import 'select_client_view.dart';

abstract class SelectClientProtocol extends SelectClientViewModelProtocol {
  void getAllClients();
  void updateTabIndex(int index);
  void Function(bool)? onTapAddClient;
  void Function(Cliente client)? onPopNavigation;
  void Function(Cliente client)? onClientSelected;
  void Function(Cliente client)? onDetailsSelected;

  void Function(String error)? onFailureGetAllClients;
}

class SelectClientViewController<ViewModel extends SelectClientProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  final Function(Cliente) onSelected;
  static const String route = '/select_client';

  const SelectClientViewController({super.key, required this.viewModel, required this.onSelected});

  @override
  State<SelectClientViewController> createState() => _SelectClientViewControllerState();
}

class _SelectClientViewControllerState extends State<SelectClientViewController> with SingleTickerProviderStateMixin {
  late TabController _controller;
  final l10n = Localize.instance.l10n;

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
    EventTrigger.triggerEvent(event: Event.visualizou_clientes);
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
    widget.viewModel.onClientSelected = (client) {
      widget.onSelected(client);
    };

    widget.viewModel.onDetailsSelected = (client) {
      Navigator.pushNamed(
        context,
        ClientDetailsViewController.route,
        arguments: client,
      ).then((value) {
        if (value as bool) {
          widget.viewModel.getAllClients();
        } else {
          if (mounted) setState(() {});
        }
      });
    };

    //TODO (Marcio): Adjust navigation when the entire registration flow is ready.
    widget.viewModel.onPopNavigation = (client) {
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
      Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => ClienteForm(isJuridicalPerson: isLegalPerson),
        ),
      ).then(
        (hasNewData) {
          if (hasNewData ?? false) widget.viewModel.getAllClients();
        },
      );
    };
  }
}
