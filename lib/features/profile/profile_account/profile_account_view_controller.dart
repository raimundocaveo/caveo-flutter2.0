import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import 'profile_account_view.dart';

abstract class ProfileAccountProtocol extends ProfileAccountViewModelProtocol {
  void getAccount();

  void Function()? onNavigateBack;
  void Function()? errorMessage;
  void Function()? onSuccessSaveUserData;
  void Function(String error)? onFailureGetAccount;

  void Function(TextEditingController controller)? editField;
}

class ProfileViewController extends StatefulWidget {
  final ProfileAccountProtocol viewModel;

  const ProfileViewController({super.key, required this.viewModel});

  @override
  State<ProfileViewController> createState() => _ProfileViewControllerState();
}

class _ProfileViewControllerState extends State<ProfileViewController> {
  @override
  void initState() {
    _bind();
    widget.viewModel.getAccount();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ProfileAccountView(viewModel: widget.viewModel);
  }

  void _bind() {
    final l10n = Localize.instance.l10n;

    widget.viewModel.onFailureGetAccount = (error) {
      showDefaultDialog(
        content: error,
        headTitle: l10n.tryAgainLater,
      );
    };

    widget.viewModel.errorMessage = () {
      showDefaultDialog(
        content: l10n.emptyFieldsMessage,
        headTitle: l10n.youForgotSomethingMessage,
      );
    };

    widget.viewModel.onNavigateBack = () {
      showDefaultDialog(
        content: l10n.triedToGoBackMessage,
        headTitle: l10n.youForgotSomethingMessage,
      );
    };

    widget.viewModel.onSuccessSaveUserData = () {
      showDefaultDialog(
        headTitle: l10n.changeMakeTitle,
        content: l10n.dataSaveProfileMessage,
      );
      widget.viewModel.getAccount();
    };
  }
}
