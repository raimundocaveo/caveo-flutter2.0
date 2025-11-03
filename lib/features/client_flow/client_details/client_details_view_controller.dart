import 'package:flutter/material.dart';

import '../../../models/client.dart';
import '../../../shared/components/toast.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../edit_client/edit_client_view_controller.dart';
import 'client_details_view.dart';

abstract class ClientDetailsProtocol extends ClientDetailsViewModelProtocol {
  void Function()? onTapDeleteClient;
  void Function(Client client)? onTapEditClient;
  void Function(String error)? onFailureDeleteClient;
  void Function()? onSuccessDelete;
  void Function()? onTapPreviousStep;

  void didTapDeleteCliente();
}

class ClientDetailsViewController<ViewModel extends ClientDetailsProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/client_details';

  const ClientDetailsViewController({super.key, required this.viewModel});

  @override
  State<ClientDetailsViewController> createState() => _ClientDetailsViewControllerState();
}

class _ClientDetailsViewControllerState extends State<ClientDetailsViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ClientDetailsView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapPreviousStep = () {
      Navigator.pop<bool>(context, false);
    };

    widget.viewModel.onFailureDeleteClient = (error) {
      if (mounted) {
        showDefaultBottomSheet(
          context: context,
          title: l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: Navigator.of(context).pop,
        );
      }
    };

    widget.viewModel.onSuccessDelete = () {
      Navigator.pop<bool>(context, true);

      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.successMessage(message: l10n.clientRemovedMessage),
      );
    };

    widget.viewModel.onTapDeleteClient = () {
      showDefaultBottomSheet(
        context: context,
        hasDeleteButton: true,
        iconPath: Constants.icDeleteCustomerPath,
        title: l10n.clientToRemoveMessage,
        message: l10n.changeBeLostMessage,
        onTapConfirmButton: _confirmDeleteClient,
        onTapCancelButton: _cancelDeleteClient,
      );
    };

    widget.viewModel.onTapEditClient = (client) {
      Navigator.pushNamed(context, EditClientViewController.route, arguments: client).whenComplete(() {
        if (mounted) setState(() {});
      });
    };
  }

  void _cancelDeleteClient() {
    Navigator.pop(context);
  }

  void _confirmDeleteClient() {
    Navigator.pop(context);
    widget.viewModel.didTapDeleteCliente();
  }
}
