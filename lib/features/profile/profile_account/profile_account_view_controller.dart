import 'package:flutter/material.dart';

import '../../../shared/components/toast.dart';
import '../../../support/extensions/dialog_extension.dart';
import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/localize.dart';
import 'profile_account_view.dart';

abstract class ProfileAccountProtocol extends ProfileAccountViewModelProtocol {
  void Function()? onNavigateBack;
  void Function()? onSuccessSaveUserData;
  void Function()? onTapMoreInformations;
  void Function()? onSucessStopBilling;
  void Function(String error)? onFailureStopBilling;
  void Function(String error)? onFailureGetAccount;

  void getAccount();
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
        headTitle: l10n.alertTryAgainLaterTitle,
      );
    };

    widget.viewModel.onTapMoreInformations = () {
      if (mounted) {
        showDefaultDialog(
          content: l10n.disableCompanyLabel,
          headTitle: l10n.alertAttentionTitle,
        );
      }
    };

    widget.viewModel.onNavigateBack = () {
      showDefaultBottomSheet(
        title: l10n.areYouSureMessage,
        onTapCancelButton: _stayOnScreen,
        onTapConfirmButton: _goToBackNavigator,
        message: l10n.yourChangesHaveNotBeenSavedMessage,
      );
    };

    widget.viewModel.onSuccessSaveUserData = () {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          ToastAlerts.successMessage(message: l10n.dataSaveProfileMessage),
        );
      }
      widget.viewModel.getAccount();
    };
  }

  void _stayOnScreen() {
    Navigator.pop(context);
  }

  void _goToBackNavigator() {
    Navigator.of(context)
      ..pop()
      ..pop();
  }
}
