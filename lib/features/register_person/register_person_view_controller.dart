import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../support/components/custom_snack_bar.dart';
import '../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../support/extensions/snack_bar_extension.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/localize.dart';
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
      context.pop(isFormComplete);
    };

    widget.viewModel.onFailureSaveClient = (error) {
      showDefaultBottomSheet(
        context: context,                        
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: context.pop,
      );
    };

    widget.viewModel.onCloseForm = () {
      showDefaultBottomSheet(
                context: context,                        

        height: 260,
        title: l10n.registerPersonAlertLeftRegisterLabel,
        message: l10n.registerPersonAlertLeftRegisterWithoutSaveLabel,
        confirmButtonLabel: l10n.confirmInputTitle,
        onTapConfirmButton: _goToBackNavigator,
        onTapCancelButton: context.pop,
      );
    };
  }

  void _goToBackNavigator() {
    Navigator.of(context)
      ..pop()
      ..pop();
  }
}
