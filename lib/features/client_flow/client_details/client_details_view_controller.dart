import 'package:flutter/material.dart';

import '../../../shared/components/toast.dart';
import '../../../shared/models/cliente_model.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import '../edit_client/edit_client_view_controller.dart';
import 'client_details_view.dart';

abstract class ClientDetailsProtocol extends ClientDetailsViewModelProtocol {
  void Function()? onTapDeleteClient;
  void Function(Cliente client)? onTapEditClient;
  void Function(String error)? onFailureDeleteClient;
  void Function()? onSuccessDelete;
  void Function()? onTapPreviousStep;

  void didTapDeleteCliente();
}

class ClientDetailsViewController<ViewModel extends ClientDetailsProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = 'client_details';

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
        showDefaultDialog(
          content: error,
          headTitle: l10n.tryAgainLater,
        );
      }
    };

    widget.viewModel.onSuccessDelete = () {
      Navigator.pop<bool>(context, true);

      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.successMessage(message: 'Cliente removido'),
      );
    };
    widget.viewModel.onTapDeleteClient = () {
      Navigator.pop<bool>(context, false);
      showDefaultBottomSheet(
        hasDeleteButton: true,
        iconPath: Constants.icDeleteCustomerPath,
        title: 'Tem certeza que deseja excluir esse cliente?',
        message: 'Essa ação removerá permanentemente esse cliente da sua lista.',
        onTapConfirmButton: _confirmDeleteClient,
        onTapCancelButton: _cancelDeleteClient,
      );
    };

    widget.viewModel.onTapEditClient = (client) {
      Navigator.pop<bool>(context, false);

      Navigator.pushNamed(context, EditClientViewController.route, arguments: client).then((value) {
        if (mounted) {
          setState(() {});
        }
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
