import 'package:flutter/material.dart';

import '../../support/components/custom_snack_bar.dart';
import '../../support/extensions/dialog_extension.dart';
import '../../support/extensions/snack_bar_extension.dart';
import '../../support/utils/localize.dart';
import 'bank_data_view.dart';

abstract class BankDataProtocol extends BankDataViewModelProtocol {
  void Function(String error)? onFailureSaveBankData;
  void Function()? onSaveBankData;
  void Function()? onTapSelectBank;

  void loadContent();
}

class BankDataViewController extends StatefulWidget {
  final BankDataProtocol viewModel;

  const BankDataViewController({super.key, required this.viewModel});

  @override
  State<BankDataViewController> createState() => _BankDataViewControllerState();
}

class _BankDataViewControllerState extends State<BankDataViewController> {
  final l10n = Localize.instance.l10n;

  @override
  void initState() {
    super.initState();
    _bind();
    widget.viewModel.loadContent();
  }

  @override
  Widget build(BuildContext context) {
    return BankDataView(viewModel: widget.viewModel);
  }

  void _bind() {
    widget.viewModel.onSaveBankData = () {
      showSnackBar(CustomSnackBar(text: l10n.bankDataSavedBankDataMessage));
    };

    widget.viewModel.onFailureSaveBankData = (error) {
      showDefaultDialog(
        content: error,
        headTitle: l10n.alertTryAgainLaterTitle,
      );
    };
    //TODO: Implementar a navegação para a próxima tela na feature posterior
    widget.viewModel.onTapSelectBank = () {};
  }
}
