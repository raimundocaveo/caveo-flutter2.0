import 'package:flutter/material.dart';

import '../../support/utils/localize.dart';
import 'select_bank_view.dart';

abstract class SelectBankProtocol extends SelectBankViewModelProtocol {
  void loadContent();
}

class SelectBankViewController extends StatefulWidget {
  final SelectBankProtocol viewModel;
  const SelectBankViewController({super.key, required this.viewModel});

  @override
  State<SelectBankViewController> createState() => _SelectBankViewControllerState();
}

class _SelectBankViewControllerState extends State<SelectBankViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    widget.viewModel.loadContent();
    _bind();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SelectBankView(
      viewModel: widget.viewModel,
    );
  }

  void _bind() {}
}
