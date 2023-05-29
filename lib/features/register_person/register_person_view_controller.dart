import 'package:flutter/material.dart';

import '../../support/components/custom_snack_bar.dart';
import '../../support/extensions/dialog_extension.dart';
import '../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../support/extensions/snack_bar_extension.dart';
import '../../support/utils/localize.dart';
import '../client_flow/select_client/select_client_view_controller.dart';
import 'register_person_view.dart';

abstract class RegisterPersonProtocol extends RegisterPersonViewModelProtocol {
  void Function({bool? isFormComplete})? onTapBackButton;
  void Function(String error)? onFailureSaveClient;
  void Function()? onCloseForm;
}

class RegisterPersonViewController extends StatefulWidget {
  final RegisterPersonProtocol viewModel;

  const RegisterPersonViewController({super.key, required this.viewModel});

  @override
  State<RegisterPersonViewController> createState() => _RegisterPersonViewControllerState();
}

class _RegisterPersonViewControllerState extends State<RegisterPersonViewController> {
  final l10n = Localize.instance.l10n;
  @override
  void initState() {
    super.initState();
    _bind();
  }

  @override
  Widget build(BuildContext context) {
    return RegisterPersonView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapBackButton = ({bool? isFormComplete}) {
      if (isFormComplete ?? false) {
        showSnackBar(CustomSnackBar(text: l10n.registerPersonClientCreatedMessage));
      }
      Navigator.pop(context, isFormComplete);
    };

    widget.viewModel.onFailureSaveClient = (error) {
      showDefaultDialog(
        content: error,
        headTitle: l10n.alertTryAgainLaterTitle,
      );
    };

    widget.viewModel.onCloseForm = () {
      showDefaultBottomSheet(
        height: 260,
        title: l10n.registerPersonLeftRegisterLabel,
        message: l10n.registerPersonLeftRegisterWithoutSaveLabel,
        confirmButtonLabel: l10n.confirmInputTitle,
        onTapConfirmButton: _goToBackNavigator,
        onTapCancelButton: _stayOnScreen,
      );
    };
  }

  void _stayOnScreen() {
    Navigator.pop(context);
  }

  void _goToBackNavigator() {
    final predicate = ModalRoute.withName(SelectClientViewController.route);
    Navigator.popUntil(context, predicate);
  }
}
