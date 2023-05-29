import 'package:flutter/material.dart';

import '../../../shared/models/cliente_model.dart';
import '../../../shared/screens/forms/cliente/cliente_form.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import '../../register_person/di/register_person_factory.dart';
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
        showDefaultDialog(
          content: error,
          headTitle: l10n.alertTryAgainLaterTitle,
        );
      }
    };

    widget.viewModel.onTapAddClient = (isLegalPerson) {
      if (isLegalPerson) {
        //TODO: Implementar a nova navegação para pessoa jurídica(usar a antiga até lá)
        Navigator.pushNamed(context, ClienteForm.route, arguments: isLegalPerson).then((hasNewData) {
          if (hasNewData == null) return;

          if (hasNewData as bool) widget.viewModel.getAllClients();
        });
      } else {
        Navigator.pushNamed(context, RegisterPersonFactory.route).then((hasNewData) {
          if (hasNewData == null) return;

          if (hasNewData as bool) widget.viewModel.getAllClients();
        });
      }
    };
  }
}
