import 'package:flutter/material.dart';

import '../../../shared/screens/home/main_view.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/utils/localize.dart';
import 'profile_account_view.dart';

abstract class ProfileAccountProtocol extends ProfileAccountViewModelProtocol {
  void getAccount();
  void Function()? errorMessage;
  void Function()? onSuccessSave;

  void Function()? tryPrevious;
  void Function(String error)? onGetFailure;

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

    widget.viewModel.onGetFailure = (error) {
      showDefaultDialog(
        content: error,
        headTitle: Localize.instance.l10n.tryAgainLater,
      );
    };

    widget.viewModel.errorMessage = () {
      showDefaultDialog(
        content: l10n.emptyFieldsMessage,
        headTitle: Localize.instance.l10n.youForgotSomethingMessage,
      );
    };

    widget.viewModel.tryPrevious = () {
      showDefaultDialog(
        content: l10n.triedToGoBackMessage,
        headTitle: Localize.instance.l10n.youForgotSomethingMessage,
      );
    };

    widget.viewModel.onSuccessSave = () {
      showDefaultDialog(
        content: l10n.dataSaveProfileMessage,
        headTitle: Localize.instance.l10n.changeMakeTitle,
      );
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pushAndRemoveUntil(
            context, MaterialPageRoute(builder: (context) => const MainView()), (route) => false);
      });
    };
  }
}
