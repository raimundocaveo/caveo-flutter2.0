import 'package:flutter/material.dart';

import '../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../support/utils/localize.dart';
import '../client_flow/select_client/select_client_view_controller.dart';
import 'register_company_view.dart';

abstract class RegisterCompanyProtocol extends RegisterCompanyViewModelProtocol {
  void Function()? onCloseForm;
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
  }

  @override
  Widget build(BuildContext context) {
    return RegisterCompanyView(viewModel: widget.viewModel);
  }

  void _bind() {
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
