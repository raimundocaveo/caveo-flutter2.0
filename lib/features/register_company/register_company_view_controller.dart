import 'package:flutter/material.dart';

import '../../support/components/custom_snack_bar.dart';
import '../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../support/extensions/snack_bar_extension.dart';
import '../../support/utils/constants.dart';
import '../../support/utils/localize.dart';
import 'register_company_view.dart';

abstract class RegisterCompanyProtocol extends RegisterCompanyViewModelProtocol {
  void Function()? onCloseForm;
  void Function()? onFinishForm;
  void Function()? onTapBackButton;
  void Function(String error)? onFailureGetCompanyData;
  void Function(String error)? onFailureSaveClient;

  void loadContent();
}

class RegisterCompanyViewController extends StatefulWidget {
  final RegisterCompanyProtocol viewModel;

  const RegisterCompanyViewController({super.key, required this.viewModel});

  @override
  State<RegisterCompanyViewController> createState() => _RegisterCompanyViewControllerState();
}

class _RegisterCompanyViewControllerState extends State<RegisterCompanyViewController> {
  final l10n = Localize.instance.l10n;
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return RegisterCompanyView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onTapBackButton = () {
      // final predicate = ModalRoute.withName(SelectClientViewController.route);
      // Navigator.popUntil(context, predicate);
      //TODO:Deixar dessa forma até a remoção do fluxo legado por completo, pois no legado não há rotas nomeadas
      Navigator.of(context)
        ..pop()
        ..pop()
        ..pop();
    };

    widget.viewModel.onFinishForm = () {
      Navigator.of(context)
        ..pop()
        ..pop(true);

      showSnackBar(CustomSnackBar(text: l10n.alertRegisterCompanyAlertClientCreatedLabel));
    };

    widget.viewModel.onCloseForm = () {
      showDefaultBottomSheet(
        height: 260,
        title: l10n.registerPersonAlertLeftRegisterLabel,
        message: l10n.registerPersonAlertLeftRegisterWithoutSaveLabel,
        confirmButtonLabel: l10n.confirmInputTitle,
        onTapConfirmButton: widget.viewModel.onTapBackButton,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onFailureSaveClient = (error) {
      showDefaultBottomSheet(
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };

    widget.viewModel.onFailureGetCompanyData = (error) {
      showDefaultBottomSheet(
        title: l10n.alertOpsTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: Navigator.of(context).pop,
      );
    };
  }
}
