import 'package:flutter/material.dart';

import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import 'letsbank_verification_view.dart';

abstract class LetsbankVerificationProtocol extends LetsbankVerificationViewModelProtocol {
  void Function(String error)? onFailurePatch;
}

class LetsbankVerificationViewController<ViewModel extends LetsbankVerificationProtocol> extends StatefulWidget {
  final ViewModel viewModel;

  const LetsbankVerificationViewController({super.key, required this.viewModel});

  @override
  State<LetsbankVerificationViewController> createState() => _LetsbankVerificationViewControllerState();
}

class _LetsbankVerificationViewControllerState extends State<LetsbankVerificationViewController> {
  final _l10n = Localize.instance.l10n;

  @override
  void initState() {
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LetsbankVerificationView(viewModel: widget.viewModel);
  }

  void _bind() {
    //TODO (Marcio) : Implement onTap Buttons
    widget.viewModel.onFailurePatch = (error) {
      showDefaultBottomSheet(
        message: error,
        iconPath: Constants.icRedClosePath,
        title: _l10n.failureToSendCodeMessage,
        onTapConfirmButton: () {},
        onTapCancelButton: () {},
      );
    };
  }
}
