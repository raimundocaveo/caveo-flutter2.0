import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/components/toast.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import 'edit_client_view.dart';

abstract class EditClientProtocol extends EditClientViewModelProtocol {
  void Function()? onSucessUpdate;
  void Function()? onConfirmAction;
  void Function()? onTapPreviousStep;
  void Function(String error)? onFailureUpdate;
}

class EditClientViewController<ViewModel extends EditClientProtocol> extends StatefulWidget {
  final ViewModel viewModel;
  static const String route = '/edit_client';

  const EditClientViewController({super.key, required this.viewModel});

  @override
  State<EditClientViewController> createState() => _EditClientViewControllerState();
}

class _EditClientViewControllerState extends State<EditClientViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return EditClientView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onFailureUpdate = (error) {
      if (mounted) {
        showDefaultBottomSheet(
          context: context,
          title: l10n.alertTryAgainLaterTitle,
          iconPath: Constants.icRedClosePath,
          message: error,
          cancelButtonLabel: l10n.closeLabel,
          onTapCancelButton: context.pop,
        );
      }
    };

    widget.viewModel.onTapPreviousStep = () {
      Navigator.pop<bool>(context, false);
    };

    widget.viewModel.onConfirmAction = () {
      showDefaultBottomSheet(
        context: context,
        title: l10n.areYouSureMessage,
        onTapConfirmButton: _confirmOnConfirmAction,
        onTapCancelButton: _cancelOnConfirmAction,
        message: l10n.yourChangesHaveNotBeenSavedMessage,
      );
    };

    widget.viewModel.onSucessUpdate = () {
      if (mounted) Navigator.pop<bool>(context, true);

      ScaffoldMessenger.of(context).showSnackBar(
        ToastAlerts.successMessage(message: l10n.updatedClientMessage),
      );
    };
  }

  void _cancelOnConfirmAction() {
    context.pop();
  }

  void _confirmOnConfirmAction() {
    Navigator.of(context)
      ..pop()
      ..pop();
  }
}
