import 'package:flutter/material.dart';

import '../../../models/client.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../client_details/client_details_view_controller.dart';
import 'select_client_view.dart';

abstract class SelectClientProtocol extends SelectClientViewModelProtocol {
  void getAllClients();
  void updateTabIndex(int index);
  void Function(String route)? onTapAddClient;
  void Function(Client client)? onPopNavigation;
  void Function(Client client)? onClientSelected;
  void Function(Client client)? onDetailsSelected;

  void Function(String error)? onFailureGetAllClients;
}

class SelectClientViewController<ViewModel extends SelectClientProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  final Function(Client client) onSelected;
  static const String route = '/select_client';

  const SelectClientViewController({super.key, required this.viewModel, required this.onSelected});

  @override
  State<SelectClientViewController> createState() => _SelectClientViewControllerState();
}

class _SelectClientViewControllerState extends State<SelectClientViewController> with SingleTickerProviderStateMixin {
  final l10n = Localize.instance.l10n;

  @override
  Widget build(BuildContext context) {
    return SelectClientView(viewModel: widget.viewModel);
  }

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getAllClients();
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
        showDefaultBottomSheet(
          height: 440,
          title: l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: Navigator.of(context).pop,
        );
      }
    };

    widget.viewModel.onTapAddClient = (selectedRoute) {
      Navigator.pushNamed(context, selectedRoute).then((hasNewData) {
        if (hasNewData == null) return;

        if (hasNewData as bool) widget.viewModel.getAllClients();
      });
    };
  }
}
