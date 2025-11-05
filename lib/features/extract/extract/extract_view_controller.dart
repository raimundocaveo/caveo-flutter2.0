import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../support/extensions/modal_bottom_sheet_extensions.dart';
import '../../../support/utils/constants.dart';
import '../../../support/utils/localize.dart';
import 'extract_view.dart';

abstract class ExtractProtocol extends ExtractViewModelProtocol {
  void getBankExtract();
  void Function(String error)? onFailureGetExtract;
}

class ExtractViewController extends StatefulWidget {
  final ExtractProtocol viewModel;

  const ExtractViewController({super.key, required this.viewModel});

  @override
  State<ExtractViewController> createState() => _ExtractViewControllerState();
}

class _ExtractViewControllerState extends State<ExtractViewController> {
  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.getBankExtract();
  }

  @override
  Widget build(BuildContext context) {
    return ExtractView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onFailureGetExtract = (error) {
      final l10n = Localize.instance.l10n;

      showDefaultBottomSheet(
        context: context,
        title: l10n.alertTryAgainLaterTitle,
        iconPath: Constants.icRedClosePath,
        message: error,
        cancelButtonLabel: l10n.closeLabel,
        onTapCancelButton: context.pop,
      );
    };
  }
}
