import 'package:flutter/material.dart';

import '../../../support/extensions/dialog_extension.dart';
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

      showDefaultDialog(
        content: error,
        headTitle: l10n.alertTryAgainLaterTitle,
      );
    };
  }
}
